local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v2:WaitForChild("Services"):WaitForChild("CombatService")
local v5 = require(v4:WaitForChild("CombatController"))
local v_u_6 = require(v4:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_7 = require(v4:WaitForChild("VFX"))
local v_u_8 = math.rad
local v_u_9 = {
    { 0, 0.16 },
    { 180, 0.05 },
    { 270, 0.12 },
    { 90, 0.015 }
}
local v_u_10 = (Vector3.new(-0.195, 0.342, 0.919)).Unit
local v_u_11 = Color3.fromRGB(255, 104, 24)
local v_u_12 = Color3.fromRGB(74, 34, 20)
local v_u_13 = {
    0.12,
    0.32,
    0.52,
    0.7,
    0.84
}
local v_u_14 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 8, 2)),
    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(226, 38, 6)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 118, 22)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 206, 120))
})
local v_u_15 = {}
local v_u_16 = {}
local v_u_17 = {}
local v_u_18 = nil
local function v_u_23(p19, p20, p21) -- name: jointOf
    local v22 = p19:FindFirstChild(p20)
    if v22 then
        v22 = v22:FindFirstChild(p21)
    end
    if v22 == nil or not v22:IsA("Weld") then
        return nil
    end
    if v22:GetAttribute("RestC0") == nil then
        v22:SetAttribute("RestC0", v22.C0)
    end
    return v22
end
local function v_u_41(p_u_24) -- name: rigFor
    -- upvalues: (copy) v_u_16, (copy) v_u_23, (copy) v_u_17
    local v25 = v_u_16[p_u_24]
    if v25 then
        return v25
    end
    local v26 = p_u_24:FindFirstChild("Handle")
    if v26 == nil then
        return nil
    end
    local v27 = {}
    local v28 = v_u_23(p_u_24, "Piston" .. 1, "PistonJoint")
    if v28 then
        v27["P" .. 1] = v28
    end
    local v29 = v_u_23(p_u_24, "Piston" .. 2, "PistonJoint")
    if v29 then
        v27["P" .. 2] = v29
    end
    local v30 = v_u_23(p_u_24, "Piston" .. 3, "PistonJoint")
    if v30 then
        v27["P" .. 3] = v30
    end
    local v31 = v_u_23(p_u_24, "Piston" .. 4, "PistonJoint")
    if v31 then
        v27["P" .. 4] = v31
    end
    local v32 = v_u_23(p_u_24, "Needle", "NeedleJoint")
    if v32 then
        v27.Needle = v32
    end
    local v_u_33 = {
        ["Root"] = nil,
        ["Scale"] = nil,
        ["Joints"] = nil,
        ["Crank"] = 0,
        ["CrankTo"] = 0,
        ["Revs"] = 0,
        ["RevsTo"] = 0,
        ["ShotAt"] = 0,
        ["Lit"] = 0,
        ["Exhaust"] = nil,
        ["Puffing"] = false,
        ["Heat"] = 0,
        ["Glow"] = nil,
        ["Smoke"] = nil,
        ["Smoking"] = false,
        ["Root"] = p_u_24,
        ["Scale"] = v26.Size.X / 0.2,
        ["Joints"] = v27
    }
    local v34 = p_u_24:FindFirstChild("Barrel")
    if v34 and v34:IsA("BasePart") then
        local v35 = p_u_24:FindFirstChild("BarrelGlow")
        if v35 then
            v35:Destroy()
        end
        local v36 = v34:Clone()
        v36:ClearAllChildren()
        v36.Name = "BarrelGlow"
        for v37 in v36:GetAttributes() do
            v36:SetAttribute(v37, nil)
        end
        local v38 = Enum.Material.Neon
        local v39 = Color3.fromRGB(110, 8, 2)
        v36.Material = v38
        v36.Color = v39
        v36.Transparency = 1
        v36.Size = v34.Size + Vector3.new(0.012, 0.012, 0.012) * v_u_33.Scale
        v36.CanCollide = false
        v36.CanTouch = false
        v36.CanQuery = false
        v36.CastShadow = false
        v36.Massless = true
        v36.Anchored = false
        local v40 = Instance.new("Weld")
        v40.Part0 = v34
        v40.Part1 = v36
        v40.Parent = v36
        v36.CFrame = v34.CFrame
        v36.Parent = p_u_24
        v_u_33.Glow = v36
    end
    v_u_16[p_u_24] = v_u_33
    p_u_24.Destroying:Once(function()
        -- upvalues: (ref) v_u_17, (copy) v_u_33, (ref) v_u_16, (copy) p_u_24
        v_u_17[v_u_33] = nil
        v_u_16[p_u_24] = nil
    end)
    return v_u_33
end
local function v_u_48(p42, p43) -- name: setLit
    -- upvalues: (copy) v_u_11, (copy) v_u_12
    if p42.Lit ~= p43 then
        p42.Lit = p43
        for v44 = 1, 5 do
            local v45 = p42.Root:FindFirstChild("Heat" .. v44)
            if not (v45 and v45:IsA("BasePart")) then
                continue
            end
            local v46
            if v44 <= p43 then
                v46 = v_u_11
            else
                v46 = v_u_12
            end
            v45.Color = v46
            local v47
            if v44 <= p43 then
                v47 = Enum.Material.Neon
            else
                v47 = Enum.Material.SmoothPlastic
            end
            v45.Material = v47
        end
    end
end
local function v_u_53(p49, p50) -- name: setPuffing
    -- upvalues: (copy) v_u_7
    if p49.Puffing ~= p50 then
        p49.Puffing = p50
        local v51 = p49.Root:FindFirstChild("Handle")
        if p50 and v51 then
            local v52 = v51:FindFirstChild("Exhaust")
            if v52 and v52:IsA("Attachment") then
                p49.Exhaust = v_u_7.AttachOnce("RedlineExhaust", v51, CFrame.new(v52.Position), p49.Scale)
            end
        end
        if p49.Exhaust then
            p49.Exhaust:SetEnabled(p50)
        end
    end
end
local function v_u_58(p54, p55) -- name: setSmoking
    -- upvalues: (copy) v_u_7
    if p54.Smoking ~= p55 then
        p54.Smoking = p55
        local v56 = p54.Root:FindFirstChild("Handle")
        if p55 and v56 then
            local v57 = v56:FindFirstChild("Muzzle")
            if v57 and v57:IsA("Attachment") then
                p54.Smoke = v_u_7.AttachOnce("RedlineHot", v56, CFrame.new(v57.Position), p54.Scale)
            end
        end
        if p54.Smoke then
            p54.Smoke:SetEnabled(p55)
        end
    end
end
local function v_u_64(p59) -- name: sample
    -- upvalues: (copy) v_u_14
    local v60 = v_u_14.Keypoints
    for v61 = 2, #v60 do
        local v62 = v60[v61 - 1]
        local v63 = v60[v61]
        if p59 > v63.Time then
            continue
        end
        return v62.Value:Lerp(v63.Value, (p59 - v62.Time) / (v63.Time - v62.Time))
    end
    return v60[#v60].Value
end
local function v_u_81(p65) -- name: draw
    -- upvalues: (copy) v_u_9, (copy) v_u_8, (copy) v_u_10, (copy) v_u_13, (copy) v_u_48
    for v66, v67 in v_u_9 do
        local v68 = p65.Joints["P" .. v66]
        if not v68 then
            continue
        end
        local v69 = p65.Crank + v_u_8(v67[1])
        local v70 = (math.cos(v69) + 1) * 0.08 - v67[2]
        v68.C0 = CFrame.new(Vector3.new(-0.292, 0.844, 0.449) * v70 * p65.Scale) * v68:GetAttribute("RestC0")
    end
    local v71 = p65.Joints.Needle
    if v71 then
        local v72 = (p65.Revs <= 0.8 or os.clock() - p65.ShotAt >= 0.3) and 0 or math.noise(os.clock() * 30) * 0.03
        local v73 = Vector3.new(0.03, 0.705, 0.1) * p65.Scale
        local v74 = CFrame.new(v73)
        local v75 = CFrame.fromAxisAngle
        local v76 = v_u_10
        local v77 = p65.Revs + v72
        v71.C0 = v74 * v75(v76, (v_u_8(math.clamp(v77, 0, 1) * -250))) * CFrame.new(-v73) * v71:GetAttribute("RestC0")
    end
    local v78 = 0
    for v79, v80 in v_u_13 do
        if v80 > p65.Revs then
            continue
        end
        v78 = v79
    end
    v_u_48(p65, v78)
end
local function v_u_106(p82) -- name: step
    -- upvalues: (copy) v_u_17, (copy) v_u_53, (copy) v_u_58, (copy) v_u_64, (copy) v_u_81, (ref) v_u_18
    local v83 = os.clock()
    for v84 in v_u_17 do
        local v85 = v83 - v84.ShotAt < 0.3
        local v86 = v84.Crank
        local v87 = v84.CrankTo - v84.Crank
        local v88 = p82 * -28
        v84.Crank = v86 + v87 * (1 - math.exp(v88))
        local v89 = v84.Revs
        local v90 = v84.RevsTo - v84.Revs
        local v91 = -(v84.RevsTo > v84.Revs and 18 or 6) * p82
        v84.Revs = v89 + v90 * (1 - math.exp(v91))
        local v92 = v_u_53
        local v93
        if v85 then
            v93 = v84.Revs >= 0.72
        else
            v93 = v85
        end
        v92(v84, v93)
        local v94 = not v85 and 0 or v84.Revs
        local v95 = (v84.Heat < v94 and 2.6 or 0.55) * p82
        local v96 = v84.Heat
        local v97 = v94 - v84.Heat
        local v98 = -v95
        v84.Heat = v96 + math.clamp(v97, v98, v95)
        local v99 = v_u_58
        local v100 = not v85
        if v100 then
            v100 = v84.Heat > 0.55
        end
        v99(v84, v100)
        if v84.Heat > 0 or v84.Glow and v84.Glow.Transparency < 1 then
            local v101 = v84.Glow
            if v101 ~= nil then
                local v102 = (v84.Heat - 0.12) / 0.88
                local v103 = math.clamp(v102, 0, 1)
                v101.Transparency = 1 - v103 ^ 0.7 * 0.9
                v101.Color = v_u_64(v103)
            end
        end
        if not v85 and v84.Heat <= 0 then
            local v104 = v84.RevsTo - v84.Revs
            if math.abs(v104) < 0.002 then
                local v105 = v84.CrankTo - v84.Crank
                if math.abs(v105) < 0.01 then
                    v84.Revs = v84.RevsTo
                    v84.Crank = v84.CrankTo % 6.283185307179586
                    v84.CrankTo = v84.Crank
                    v_u_17[v84] = nil
                end
            end
        end
        v_u_81(v84)
    end
    if next(v_u_17) == nil and v_u_18 then
        v_u_18:Disconnect()
        v_u_18 = nil
    end
end
function v_u_15.Shot(p107, p108) -- name: Shot
    -- upvalues: (copy) v_u_41, (copy) v_u_17, (ref) v_u_18, (copy) v_u_3, (copy) v_u_106
    local v109 = v_u_41(p107)
    if v109 ~= nil then
        v109.CrankTo = v109.CrankTo + 3.141592653589793
        v109.RevsTo = p108
        v109.ShotAt = os.clock()
        v_u_17[v109] = true
        if v_u_18 == nil then
            v_u_18 = v_u_3.RenderStepped:Connect(v_u_106)
        end
    end
end
function v_u_15.Set(p110, p111, p112) -- name: Set
    -- upvalues: (copy) v_u_41, (copy) v_u_81, (copy) v_u_17, (ref) v_u_18, (copy) v_u_3, (copy) v_u_106
    local v113 = v_u_41(p110)
    if v113 == nil then
        return
    else
        v113.RevsTo = p111
        if p112 then
            v113.Revs = p111
            v_u_81(v113)
        else
            v_u_17[v113] = true
            if v_u_18 == nil then
                v_u_18 = v_u_3.RenderStepped:Connect(v_u_106)
            end
        end
    end
end
function v_u_15.Drop(p114) -- name: Drop
    -- upvalues: (copy) v_u_16, (copy) v_u_17, (copy) v_u_64, (copy) v_u_81
    local v115 = v_u_16[p114]
    if v115 ~= nil then
        v_u_17[v115] = nil
        if v115.Puffing ~= false then
            v115.Puffing = false
            v115.Root:FindFirstChild("Handle")
            if v115.Exhaust then
                v115.Exhaust:SetEnabled(false)
            end
        end
        if v115.Smoking ~= false then
            v115.Smoking = false
            v115.Root:FindFirstChild("Handle")
            if v115.Smoke then
                v115.Smoke:SetEnabled(false)
            end
        end
        v115.Smoke = nil
        v115.Heat = 0
        local v116 = v115.Glow
        if v116 ~= nil then
            local v117 = (v115.Heat - 0.12) / 0.88
            local v118 = math.clamp(v117, 0, 1)
            v116.Transparency = 1 - v118 ^ 0.7 * 0.9
            v116.Color = v_u_64(v118)
        end
        v115.Exhaust = nil
        v115.RevsTo = 0
        v115.Revs = 0
        v115.CrankTo = 0
        v115.Crank = 0
        v_u_81(v115)
    end
end
local v_u_119 = {}
v1.PlayerRemoving:Connect(function(p120)
    -- upvalues: (copy) v_u_119
    v_u_119[p120] = nil
end)
v5.OtherFired:Connect(function(p_u_121, p122)
    -- upvalues: (copy) v_u_119, (copy) v_u_15, (copy) v_u_6
    if p122 == "Redline" then
        local v_u_123 = p_u_121.Character
        local v124
        if v_u_123 then
            v124 = v_u_123:FindFirstChild("Redline")
        else
            v124 = v_u_123
        end
        if v124 ~= nil then
            if v_u_119[p_u_121] == nil then
                v_u_119[p_u_121] = 0
                v_u_123:GetAttributeChangedSignal("BodyReload"):Connect(function()
                    -- upvalues: (copy) p_u_121, (copy) v_u_123, (ref) v_u_119, (ref) v_u_15
                    local v125 = p_u_121
                    local v126 = v_u_123:FindFirstChild("Redline")
                    v_u_119[v125] = 0
                    if v126 then
                        v_u_15.Set(v126, 0)
                    end
                end)
                p_u_121.CharacterAdded:Connect(function(p_u_127)
                    -- upvalues: (ref) v_u_119, (copy) p_u_121, (ref) v_u_15
                    v_u_119[p_u_121] = 0
                    p_u_127:GetAttributeChangedSignal("BodyReload"):Connect(function()
                        -- upvalues: (ref) p_u_121, (copy) p_u_127, (ref) v_u_119, (ref) v_u_15
                        local v128 = p_u_121
                        local v129 = p_u_127:FindFirstChild("Redline")
                        v_u_119[v128] = 0
                        if v129 then
                            v_u_15.Set(v129, 0)
                        end
                    end)
                end)
            end
            local v130 = v_u_119
            v130[p_u_121] = v130[p_u_121] + 1
            local v131 = v_u_15.Shot
            local v132 = v_u_119[p_u_121]
            local v133 = v_u_6.MagSize(p_u_121, "Redline")
            local v134 = v132 / math.max(v133, 1)
            v131(v124, (math.min(v134, 1)))
        end
    else
        return
    end
end)
return v_u_15
