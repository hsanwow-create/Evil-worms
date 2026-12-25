local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v_u_2:WaitForChild("Services")
local v5 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("Config"))
local v_u_6 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_7 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("SpineMesh"))
local v_u_8 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("CreatureLod"))
local v_u_9 = require(script.Parent:WaitForChild("BurrowerPackets"))
local v_u_10 = require(v4:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_11 = require(v4:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_12 = require(v4:WaitForChild("UIService"):WaitForChild("BossBar"))
local v_u_13 = v5.Burrower
local v_u_14 = CFrame.new(0, -5000, 0)
local v15 = {}
local v_u_16 = v_u_1.LocalPlayer
local _ = workspace.CurrentCamera
local v_u_17 = nil
local v_u_18 = nil
local v_u_19 = 0
local v_u_20 = {}
local v_u_21 = {}
local function v_u_61(p22, p23, p24, p25, p26, p27, p28) -- name: pose
    -- upvalues: (copy) v_u_13, (copy) v_u_7
    local v29 = p23:Cross(Vector3.new(0, 1, 0))
    local v30 = p24 / v_u_13.RiseHeight
    local v31 = math.clamp(v30, 0, 1)
    local v32 = p25 * 61
    local v33 = math.sin(v32)
    local v34 = p25 * 47
    local v35 = math.cos(v34) * 0.5
    local v36 = p25 * 53 + 1
    local v37 = math.sin(v36)
    local v38 = Vector3.new(v33, v35, v37) * p28 * 0.9
    local v39 = p25 * 2.2
    local v40 = Vector3.new(0, 1, 0) * math.sin(v39) * 0.6 * p27 * v31
    local v41 = p22 + Vector3.new(0, 1, 0) * (p24 - p28 * 1.6 - p26 * 2.2) + p23 * (v31 * 3 + p26 * 4.5 - p28 * 1.5)
    local v42 = p25 * 3.1 - 0
    local v43 = v29 * math.sin(v42)
    local v44 = p25 * 2.3 - 0
    local v45 = v41 + (v43 + p23 * math.sin(v44) * 0.5) * 1.3 * p27 * v31 + v40 + v38
    local v46 = {}
    local v47 = p22 + Vector3.new(0, 1, 0) * (p24 - 6 - p26) + p23 * (v31 * 1.8 + p26 * 2)
    local v48 = p25 * 3.1 - 1.25
    local v49 = v29 * math.sin(v48)
    local v50 = p25 * 2.3 - 1.1
    local v51 = v47 + (v49 + p23 * math.sin(v50) * 0.5) * 1.2 * p27 * v31 + v40 * 0.5
    local v52 = p22 + Vector3.new(0, 1, 0) * (p24 - 13)
    local v53 = p25 * 3.1 - 2.5
    local v54 = v29 * math.sin(v53)
    local v55 = p25 * 2.3 - 2.2
    local v56 = v52 + (v54 + p23 * math.sin(v55) * 0.5) * 0.9 * p27 * v31
    local v57 = p22 + Vector3.new(0, 1, 0) * (p24 - 22) - p23 * 2
    local v58 = p25 * 3.1 - 3.75
    local v59 = v29 * math.sin(v58)
    local v60 = p25 * 2.3 - 3.3000000000000003
    __set_list(v46, 1, {v45, v51, v56, v57 + (v59 + p23 * math.sin(v60) * 0.5) * 0.5 * p27 * v31, p22 + Vector3.new(0, 1, 0) * (p24 - 32) - p23 * 4})
    return v_u_7.Resample(v46, 2, 16)
end
local function v_u_71(p62) -- name: nearestDir
    -- upvalues: (copy) v_u_1
    local v63 = 60
    local v64 = nil
    for _, v65 in v_u_1:GetPlayers() do
        local v66 = v65.Character
        local v67
        if v66 then
            v67 = v66:FindFirstChild("HumanoidRootPart")
        else
            v67 = v66
        end
        if v66 then
            v66 = v66:FindFirstChildOfClass("Humanoid")
        end
        if not v67 or (not v66 or (v66.Health <= 0 or v65:GetAttribute("Ghost"))) then
            continue
        end
        local v68 = v67.Position.X - p62.X
        local v69 = v67.Position.Z - p62.Z
        local v70 = Vector3.new(v68, 0, v69)
        if v70.Magnitude >= v63 or v70.Magnitude <= 0.5 then
            continue
        end
        v64 = v70.Unit
        v63 = v70.Magnitude
    end
    return v64
end
local function v_u_74() -- name: newVisual
    -- upvalues: (copy) v_u_14, (ref) v_u_17, (copy) v_u_7, (ref) v_u_18, (copy) v_u_10
    local v72 = Instance.new("Part")
    v72.Name = "BurrowerRipple"
    v72.Anchored = true
    v72.CanCollide = false
    v72.CanQuery = false
    v72.CanTouch = false
    v72.CastShadow = false
    v72.Transparency = 1
    v72.Size = Vector3.new(0.2, 0.2, 0.2)
    v72.CFrame = v_u_14
    v72.Parent = v_u_17
    local v73 = Instance.new("Part")
    v73.Name = "BurrowerWarn"
    v73.Anchored = true
    v73.CanCollide = false
    v73.CanQuery = false
    v73.CanTouch = false
    v73.CastShadow = false
    v73.Transparency = 1
    v73.Size = Vector3.new(0.2, 0.2, 0.2)
    v73.CFrame = v_u_14
    v73.Parent = v_u_17
    return {
        ["mesh"] = nil,
        ["rippleAnchor"] = nil,
        ["ripple"] = nil,
        ["warnAnchor"] = nil,
        ["warn"] = nil,
        ["rumble"] = nil,
        ["bar"] = nil,
        ["lastGround"] = nil,
        ["diedAt"] = (-1 / 0),
        ["roaredFor"] = nil,
        ["lastState"] = nil,
        ["look"] = Vector3.new(0, 0, 1),
        ["flinch"] = 0,
        ["lastHealth"] = nil,
        ["biteAt"] = (-1 / 0),
        ["curl"] = 0,
        ["mesh"] = v_u_7.new(v_u_18, v_u_17, {
            ["Spheres"] = 16,
            ["Radius"] = 2.4,
            ["Writhe"] = "^T(%d+)_(%d+)$"
        }),
        ["rippleAnchor"] = v72,
        ["ripple"] = v_u_10.Attach("BurrowRipple", v72, CFrame.Angles(0, 0, 0)),
        ["warnAnchor"] = v73,
        ["warn"] = v_u_10.Attach("BurrowWarn", v73)
    }
end
local function v_u_77(p75) -- name: hide
    -- upvalues: (copy) v_u_12, (copy) v_u_8
    p75.mesh:SetShown(false)
    p75.ripple:SetEnabled(false)
    p75.warn:SetEnabled(false)
    local v76 = p75.rumble
    if v76 then
        v76:Stop(0.4)
        p75.rumble = nil
    end
    p75.lastGround = nil
    if p75.bar then
        v_u_12.Release(p75.bar)
        p75.bar = nil
    end
    p75.lastState = nil
    p75.lastHealth = nil
    p75.roaredFor = nil
    p75.LodState = nil
    v_u_8.Reset(p75)
    p75.diedAt = (-1 / 0)
    p75.biteAt = (-1 / 0)
    p75.flinch = 0
    p75.curl = 0
end
local function v_u_134(p78, p79, p80) -- name: stepOne
    -- upvalues: (copy) v_u_11, (ref) v_u_19, (copy) v_u_16, (copy) v_u_13, (copy) v_u_71, (copy) v_u_8, (copy) v_u_61, (copy) v_u_12
    local v81 = workspace:GetServerTimeNow()
    local v82 = os.clock()
    local v83 = p79:GetAttribute("State")
    if v83 == "Dead" and p78.lastState ~= "Dead" then
        p78.diedAt = v82
    end
    p78.lastState = v83
    local v84 = v81 - (p79:GetAttribute("Since") or v81)
    if v83 == "Rising" and p78.roaredFor ~= p79:GetAttribute("Since") then
        p78.roaredFor = p79:GetAttribute("Since")
        v_u_11.Play("Burrower.Roar", p79:GetAttribute("StrikePos") or p79.Position)
    end
    local v85 = p79:GetAttribute("StrikePos") or p79.Position
    local v86 = p79:GetAttribute("Lean") or Vector3.new(0, 0, 1)
    local v87 = v83 == "Tunneling" and true or v83 == "Leaving"
    if v87 then
        local v88 = p79.Position + Vector3.new(0, 1, 0) * (p79.Size.Y / 2 + 1)
        p78.rippleAnchor.CFrame = CFrame.new(v88)
        p78.ripple:SetEnabled(true)
        if p78.lastGround then
            p78.ripple:Travel((v88 - p78.lastGround).Magnitude)
        end
        p78.lastGround = v88
        if p78.rumble == nil and v_u_11.Has("Ball.Roll") then
            p78.rumble = v_u_11.Loop("Ball.Roll", p78.rippleAnchor)
            p78.rumble:SetPitch(0.45)
        end
        local v89 = p78.rumble
        if v89 then
            v89:SetVolume(0.9)
        end
        local v90 = v_u_19
        local v91 = v_u_16.Character
        if v91 then
            v91 = v91:FindFirstChild("HumanoidRootPart")
        end
        local v92
        if v91 == nil then
            v92 = 0
        else
            local v93 = 1 - (v91.Position - v88).Magnitude / 40
            v92 = math.clamp(v93, 0, 1)
        end
        local v94 = v92 * 0.25
        v_u_19 = math.max(v90, v94)
    else
        p78.ripple:SetEnabled(false)
        p78.lastGround = nil
    end
    if v83 == "Warning" then
        p78.warnAnchor.CFrame = CFrame.new(v85)
        p78.warn:SetEnabled(true)
        p78.rippleAnchor.CFrame = CFrame.new(v85)
        if p78.rumble == nil and v_u_11.Has("Ball.Roll") then
            p78.rumble = v_u_11.Loop("Ball.Roll", p78.rippleAnchor)
            p78.rumble:SetPitch(0.45)
        end
        local v95 = p78.rumble
        if v95 then
            v95:SetVolume(1.4)
        end
        local v96 = v_u_19
        local v97 = v84 / v_u_13.WarnTime
        local v98 = math.clamp(v97, 0, 1) * 0.4 + 0.35
        local v99 = v_u_16.Character
        if v99 then
            v99 = v99:FindFirstChild("HumanoidRootPart")
        end
        local v100
        if v99 == nil then
            v100 = 0
        else
            local v101 = 1 - (v99.Position - v85).Magnitude / 45
            v100 = math.clamp(v101, 0, 1)
        end
        local v102 = v98 * v100
        v_u_19 = math.max(v96, v102)
    else
        p78.warn:SetEnabled(false)
        local v103 = not v87 and p78.rumble
        if v103 then
            v103:Stop(0.4)
            p78.rumble = nil
        end
    end
    local v104 = nil
    if v83 == "Rising" then
        local v105 = v_u_13.RiseHeight
        local v106 = v84 / v_u_13.RiseTime
        local v107 = math.clamp(v106, 0, 1)
        v104 = v105 * ((v107 - 1) ^ 3 * 2.70158 + 1 + (v107 - 1) ^ 2 * 1.70158)
    elseif v83 == "Exposed" then
        v104 = v_u_13.RiseHeight
    elseif v83 == "Sinking" then
        local v108 = v84 / v_u_13.SinkTime
        local v109 = math.clamp(v108, 0, 1)
        v104 = v_u_13.RiseHeight * (1 - v109 * v109) - v109 * 2
    elseif v83 == "Dead" and (not p79:GetAttribute("Left") and v82 - p78.diedAt < 0.8) then
        local v110 = v_u_13.RiseHeight
        local v111 = (v82 - p78.diedAt) / 0.8
        v104 = v110 * (1 - math.clamp(v111, 0, 1))
    end
    if v104 then
        local v112 = math.min(p80, 0.1)
        local v113 = p79:GetAttribute("Health")
        if typeof(v113) == "number" then
            if p78.lastHealth and v113 < p78.lastHealth then
                p78.flinch = 1
            end
            p78.lastHealth = v113
        end
        local v114 = p78.flinch - v112 * 3.5
        p78.flinch = math.max(0, v114)
        local v115 = v_u_71(v85) or v86
        local v116 = p78.look
        local v117 = v115 - p78.look
        local v118 = v112 * 3
        p78.look = (v116 + v117 * math.min(1, v118)).Unit
        local v119 = v83 == "Exposed" and 1 or (v83 == "Rising" and 0.5 or 0.3)
        local v120 = 0
        local v121
        if v83 == "Rising" then
            if v82 - p78.biteAt < 0.25 then
                v121 = 1
            else
                v121 = -1
            end
        elseif v83 == "Exposed" then
            local v122 = v84 % 1.1 / 1.1
            v121 = v122 >= 0.7 and 1 or 1 - 1.8 * (v122 / 0.7)
            local v123 = v84 / 1.1
            if math.floor(v123) % 2 == 1 then
                local v124 = v122 * 3.141592653589793
                local v125 = math.sin(v124)
                v120 = math.max(0, v125) * 0.9
            end
        elseif v83 == "Dead" then
            v121 = -1
        else
            v121 = 0.7
        end
        local v126 = p78.flinch > 0.3 and 1 or v121
        local v127 = p78.curl < v126 and 30 or 6
        local v128 = p78.curl
        local v129 = v126 - p78.curl
        local v130 = v112 * v127
        p78.curl = v128 + v129 * math.min(1, v130)
        p78.mesh.Curl = p78.curl
        p78.mesh.WritheAmp = v83 == "Exposed" and 2.2 or 1.4
        p78.mesh.WritheSpeed = v83 == "Exposed" and 1.7 or 1.2
        if v_u_8.Due(p78, v85, 10, v112, v83 ~= p78.LodState) then
            p78.LodState = v83
            p78.mesh:Place(v_u_61(v85, p78.look, v104, v82, v120, v119, p78.flinch))
        end
        p78.mesh:SetShown(true)
    else
        p78.mesh:SetShown(false)
        p78.lastHealth = nil
        p78.look = v86
    end
    if (v83 == "Rising" or v83 == "Exposed") and true or v83 == "Sinking" then
        if p78.bar == nil then
            p78.bar = v_u_12.Acquire("Burrower", true)
        end
        local v131 = p78.bar
        v131:SetShown(true)
        v131:SetPosition(v85 + Vector3.new(0, 1, 0) * (v_u_13.RiseHeight + 7))
        local v132 = p79:GetAttribute("Health")
        local v133 = p79:GetAttribute("MaxHealth")
        if typeof(v132) == "number" and (typeof(v133) == "number" and v133 > 0) then
            v131:Set(v132 / v133, ("%d / %d"):format(math.ceil(v132), v133), "")
            return
        end
    elseif p78.bar then
        p78.bar:SetShown(false)
    end
end
local v_u_135 = nil
local v_u_136 = {}
local v_u_137 = {}
local v_u_138 = {}
local function v_u_155(p139) -- name: watchLive
    -- upvalues: (ref) v_u_135, (copy) v_u_136, (copy) v_u_137
    if p139 == v_u_135 then
        return
    else
        for _, v140 in v_u_136 do
            v140:Disconnect()
        end
        local v141 = v_u_136
        table.clear(v141)
        local v142 = v_u_137
        table.clear(v142)
        v_u_135 = p139
        if p139 ~= nil then
            local v143 = v_u_136
            local v144 = p139.ChildAdded
            local function v147(p145)
                -- upvalues: (ref) v_u_137
                if not table.find(v_u_137, p145) then
                    local v146 = v_u_137
                    table.insert(v146, p145)
                end
            end
            table.insert(v143, v144:Connect(v147))
            local v148 = v_u_136
            local v149 = p139.ChildRemoved
            local function v152(p150)
                -- upvalues: (ref) v_u_137
                local v151 = table.find(v_u_137, p150)
                if v151 then
                    table.remove(v_u_137, v151)
                end
            end
            table.insert(v148, v149:Connect(v152))
            for _, v153 in p139:GetChildren() do
                local v154 = v_u_137
                table.insert(v154, v153)
            end
        end
    end
end
local function v_u_164(p156) -- name: step
    -- upvalues: (ref) v_u_19, (copy) v_u_8, (ref) v_u_135, (copy) v_u_138, (copy) v_u_137, (copy) v_u_20, (copy) v_u_21, (copy) v_u_74, (copy) v_u_134, (copy) v_u_77
    v_u_19 = 0
    v_u_8.BeginFrame()
    local v157 = v_u_135
    local v158 = v_u_138
    table.clear(v158)
    if v157 then
        for _, v159 in v_u_137 do
            if v159.Parent ~= v157 or (v159.Name ~= "Burrower" or not v159:IsA("BasePart")) then
                continue
            end
            v_u_138[v159] = true
            local v160 = v_u_20[v159]
            if v160 == nil then
                v160 = table.remove(v_u_21) or v_u_74()
                v_u_20[v159] = v160
            end
            v_u_134(v160, v159, p156)
        end
    end
    for v161, v162 in v_u_20 do
        if v_u_138[v161] then
            continue
        end
        v_u_77(v162)
        v_u_20[v161] = nil
        local v163 = v_u_21
        table.insert(v163, v162)
    end
end
local function v_u_171(p165) -- name: nearestVisual
    -- upvalues: (copy) v_u_20
    local v166 = (1 / 0)
    local v167 = nil
    for v168, v169 in v_u_20 do
        local v170 = ((v168:GetAttribute("StrikePos") or v168.Position) - p165).Magnitude
        if v170 >= v166 then
            continue
        end
        v167 = v169
        v166 = v170
    end
    return v167
end
function v15.Init() -- name: Init
    -- upvalues: (ref) v_u_17, (copy) v_u_2, (ref) v_u_18, (copy) v_u_74, (copy) v_u_77, (copy) v_u_21, (copy) v_u_9, (copy) v_u_171, (copy) v_u_10, (copy) v_u_11, (copy) v_u_16, (copy) v_u_155, (ref) v_u_135, (copy) v_u_3, (copy) v_u_164, (ref) v_u_19, (copy) v_u_6
    v_u_17 = Instance.new("Folder")
    v_u_17.Name = "Burrower_Local"
    v_u_17.Parent = workspace
    local v172 = v_u_2:WaitForChild("Assets"):FindFirstChild("Burrower")
    if v172 then
        if not v172:IsA("MeshPart") then
            v172 = v172:FindFirstChildWhichIsA("MeshPart", true)
        end
    else
        v172 = nil
    end
    v_u_18 = v172
    local v173 = v_u_74()
    v_u_77(v173)
    local v174 = v_u_21
    table.insert(v174, v173)
    v_u_9.Bite.OnClientEvent:Connect(function(p175)
        -- upvalues: (ref) v_u_171, (ref) v_u_10, (ref) v_u_11
        local v176 = v_u_171(p175)
        if v176 then
            v176.biteAt = os.clock()
        end
        v_u_10.Play("BurrowBurst", CFrame.new(p175), {
            ["Scale"] = 1
        })
        v_u_11.Play("Grenade.Explode", p175, 0.8, 0.6)
        v_u_11.Play("Ball.Crash", p175, 1, 0.7)
    end)
    v_u_9.Knock.OnClientEvent:Connect(function(p177)
        -- upvalues: (ref) v_u_16
        local v178 = v_u_16.Character
        local v179
        if v178 then
            v179 = v178:FindFirstChild("HumanoidRootPart")
        else
            v179 = v178
        end
        if v178 then
            v178 = v178:FindFirstChildOfClass("Humanoid")
        end
        if v179 and v178 then
            v178:ChangeState(Enum.HumanoidStateType.Freefall)
            v179.AssemblyLinearVelocity = p177
        end
    end)
    v_u_9.Died.OnClientEvent:Connect(function(p180)
        -- upvalues: (ref) v_u_10, (ref) v_u_11
        v_u_10.Play("BurrowDeath", CFrame.new(p180 + Vector3.new(0, 4, 0)), {
            ["Scale"] = 1
        })
        v_u_11.Play("Ball.Burst", p180, 1, 0.7)
        v_u_11.Play("Worm.Death", p180, 1, 0.6)
    end)
    v_u_155(workspace:FindFirstChild("Burrowers"))
    workspace.ChildAdded:Connect(function(p181)
        -- upvalues: (ref) v_u_135, (ref) v_u_155
        if v_u_135 == nil and p181.Name == "Burrowers" then
            v_u_155(p181)
        end
    end)
    workspace.ChildRemoved:Connect(function(p182)
        -- upvalues: (ref) v_u_135, (ref) v_u_155
        if p182 == v_u_135 then
            v_u_155(workspace:FindFirstChild("Burrowers"))
        end
    end)
    v_u_3.RenderStepped:Connect(v_u_164)
    v_u_3.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_19, (ref) v_u_6
        if v_u_19 > 0.01 then
            v_u_6.Rumble("Burrower", v_u_19 * 0.6, 8)
        end
    end)
end
return v15
