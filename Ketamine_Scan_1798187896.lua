local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v_u_5 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v6 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_7 = require(v6:WaitForChild("CombatController"))
local v_u_8 = require(v6:WaitForChild("GrenadeController"))
local v9 = require(v6:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local function v_u_10() end
local v_u_11 = v2.easing
local v_u_12 = math.rad
local v_u_13 = Random.new()
local v14 = v9.GrenadeLauncher
local v_u_15 = v14.ReloadTime
local v16 = Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, -1.5707963267948966):VectorToWorldSpace(Vector3.new(0, -0.35999995, 0.20000002))
local v17 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v18 = {}
local v19 = {
    ["Time"] = 2.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.045, 0.02) * CFrame.Angles(0.012217304763960306, 0.002617993877991494, -0.007853981633974483)
    },
    ["Easing"] = v_u_11.sineInOut
}
__set_list(v18, 1, {v19, {
    ["Time"] = 4.8,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineInOut
}})
v17.Keyframes = v18
local v20 = {}
local v21 = {}
local v22 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.45, -2, 0.8) * CFrame.Angles(-0.6981317007977318, -0.24434609527920614, 0.3839724354387525),
        ["LeftHand"] = CFrame.new(-0.1, -1, 0.6)
    }
}
local v23 = {
    ["Time"] = 0.38,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.14, 0.06) * CFrame.Angles(0.06981317007977318, 0.017453292519943295, -0.03490658503988659),
        ["LeftHand"] = CFrame.new(0, -0.05, 0.05)
    },
    ["Easing"] = v_u_11.cubicOut
}
local v24 = {
    ["Time"] = 0.5,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.03, 0.09) * CFrame.Angles(-0.013962634015954637, 0, 0.008726646259971648)
    },
    ["Easing"] = v_u_11.quadOut
}
local v25 = {
    ["Time"] = 0.58,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0, 0.03),
        ["RightHand"] = CFrame.new(-0.05, 0.12, 0.04)
    },
    ["Easing"] = v_u_11.sineInOut
}
__set_list(v21, 1, {v22, v23, v24, v25, {
    ["Time"] = 0.68,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineInOut
}})
v20.Keyframes = v21
local v26 = {}
local v27 = {}
local v28 = {
    ["Time"] = 0.04,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.015, 0.16) * CFrame.Angles(0.013962634015954637, 0, 0),
        ["Tool"] = CFrame.new(0, 0.035, 0.2) * CFrame.Angles(0.059341194567807204, -0.005235987755982988, -0.019198621771937627)
    },
    ["Easing"] = v_u_11.quadOut
}
local v29 = {
    ["Time"] = 0.13,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.005, 0.07),
        ["Tool"] = CFrame.new(0, 0.012, 0.07) * CFrame.Angles(0.022689280275926284, 0, -0.006981317007977318)
    },
    ["Easing"] = v_u_11.sineOut
}
local v30 = {
    ["Time"] = 0.24,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.004, -0.01),
        ["Tool"] = CFrame.new(0, -0.006, -0.015) * CFrame.Angles(-0.007853981633974483, 0, 0.003490658503988659)
    },
    ["Easing"] = v_u_11.sineInOut
}
__set_list(v27, 1, {v28, v29, v30, {
    ["Time"] = 0.42,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineInOut
}})
v26.Keyframes = v27
local v_u_31 = {
    4,
    3,
    5,
    2,
    6,
    1
}
local function v_u_34(p32) -- name: hingeAt
    -- upvalues: (copy) v_u_11
    if p32 <= 0.32 then
        return 0
    end
    if p32 <= 0.56 then
        return 90 * v_u_11.quadIn((p32 - 0.32) / 0.24000000000000005)
    end
    if p32 > 0.68 then
        return p32 <= 3.11 and 90 or (p32 > 3.23 and 0 or 90 * (1 - v_u_11.quadIn((p32 - 3.11) / 0.1200000000000001)))
    end
    local v33 = 3.141592653589793 * (p32 - 0.56) / 0.12
    return 90 - math.sin(v33) * 6
end
local function v_u_44(p35) -- name: cylAt
    -- upvalues: (copy) v_u_11
    if p35 <= 1 then
        return 0
    end
    if p35 <= 1.28 then
        local v36 = v_u_11.quadInOut((p35 - 1) / 0.28) * 6
        local v37 = math.floor(v36)
        local v38 = (v36 - v37) / 0.55
        local v39 = math.clamp(v38, 0, 1)
        return (v37 + 1 - (1 - v39) * (1 - v39)) / 6 * 180
    end
    if p35 <= 1.36 then
        return 180
    end
    if p35 > 1.6400000000000001 then
        return 0
    end
    local v40 = v_u_11.quadInOut((p35 - 1.36) / 0.28) * 6
    local v41 = math.floor(v40)
    local v42 = (v40 - v41) / 0.55
    local v43 = math.clamp(v42, 0, 1)
    return (v41 + 1 - (1 - v43) * (1 - v43)) / 6 * 180 + 180
end
local v_u_45 = CFrame.new(-0.9, 0.55, 0.9) * CFrame.Angles(0.3141592653589793, 0.24434609527920614, -0.17453292519943295)
local v_u_46 = CFrame.new(-0.3, 0.15, 0.3) * CFrame.Angles(0.08726646259971647, 0.06981317007977318, -0.05235987755982989)
local v_u_47 = CFrame.new(-0.035, -0.01, 0) * CFrame.Angles(0, 0.010471975511965976, 0.038397243543875255)
local v_u_48 = CFrame.new(0, 0, 0.02) * CFrame.Angles(-0.010471975511965976, 0, 0)
local v_u_49 = CFrame.new(0, 0, -0.022) * CFrame.Angles(0.008726646259971648, 0, 0.006981317007977318)
local v_u_50 = CFrame.new(0.03, 0.015, 0) * CFrame.Angles(0.013962634015954637, -0.008726646259971648, -0.03490658503988659)
local v_u_51 = CFrame.new(0, -0.02, 0.05) * CFrame.Angles(-0.013962634015954637, 0, 0)
local v_u_52 = CFrame.new(-0.05, 0.12, 0.04)
local v_u_53 = CFrame.new(-2.2, 2.6, 0)
local v_u_54 = v16 + Vector3.new(0, 0, 0.08)
local v_u_55 = v16 + Vector3.new(-0.45, -0.95, 0.45)
local v56 = Vector3.new(0, 0.156, -0.716) + CFrame.Angles(0, 0, 3.6651914291880923):VectorToWorldSpace(Vector3.new(0, 0.184, 0.28800002))
local v_u_57 = Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, -1.5707963267948966):VectorToWorldSpace(v56 - Vector3.new(0, 0.516, -0.628)) + Vector3.new(0, 0, 0.17)
local v_u_58 = {}
local v_u_59 = Vector3.new(0, -0.09, -1.228)
local function v_u_102(p_u_60, p_u_61, p_u_62) -- name: buildReload
    -- upvalues: (copy) v_u_46, (copy) v_u_11, (copy) v_u_52, (copy) v_u_45, (copy) v_u_47, (copy) v_u_34, (copy) v_u_12, (copy) v_u_54, (copy) v_u_53, (copy) v_u_48, (copy) v_u_57, (copy) v_u_55, (copy) v_u_31, (copy) v_u_49, (copy) v_u_50, (copy) v_u_51, (copy) v_u_15, (ref) v_u_58, (ref) v_u_59
    local v_u_63 = {}
    local v_u_64 = {}
    local function v_u_75(p65, p66, p67, p68, p69, p70, p71) -- name: key
        -- upvalues: (copy) p_u_61, (copy) p_u_60, (copy) p_u_62, (copy) v_u_63, (copy) v_u_64
        local v72 = {
            ["Root"] = p71 or CFrame.identity,
            ["Tool"] = p66,
            ["RightHand"] = p69 or CFrame.identity,
            ["LeftHand"] = CFrame.new(p_u_61:VectorToObjectSpace((p67 - p_u_60) * p_u_62)),
            ["LeftShoulder"] = p70 or CFrame.identity
        }
        local v73 = v_u_63
        table.insert(v73, {
            ["Time"] = p65,
            ["Pose"] = v72,
            ["Easing"] = p68
        })
        local v74 = v_u_64
        table.insert(v74, {
            ["Time"] = p65,
            ["Pos"] = p67,
            ["Easing"] = p68
        })
    end
    v_u_75(0.12, v_u_46, p_u_60, v_u_11.sineIn, v_u_52)
    v_u_75(0.24, v_u_45, p_u_60, v_u_11.cubicOut)
    v_u_75(0.27, v_u_45, p_u_60 + Vector3.new(0, 0.03, 0.06), v_u_11.sineOut)
    v_u_75(0.32, v_u_45, p_u_60, v_u_11.quadIn)
    for v76 = 1, 6 do
        local v77 = v76 * 0.24000000000000005 / 6 + 0.32
        local v78
        if v76 == 6 then
            v78 = v_u_45 * v_u_47
        else
            v78 = v_u_45
        end
        local v79 = -v_u_34(v77)
        v_u_75(v77, v78, Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, (v_u_12(v79))):VectorToWorldSpace(p_u_60 - Vector3.new(0, 0.516, -0.628)), v_u_11.linear)
    end
    v_u_75(0.68, v_u_45, v_u_54, v_u_11.sineInOut, nil, v_u_53)
    v_u_75(0.8, v_u_45 * v_u_48, v_u_54 + Vector3.new(0, 0, 0.45), v_u_11.quadOut, nil, v_u_53)
    v_u_75(0.9, v_u_45, v_u_54 + Vector3.new(-0.5, -0.8, 0.6), v_u_11.sineIn, nil, v_u_53)
    local function v87(p80) -- name: stroke
        -- upvalues: (copy) v_u_75, (ref) v_u_45, (ref) v_u_11, (ref) v_u_12, (ref) v_u_53
        for v81 = 1, 8 do
            local v82 = v_u_75
            local v83 = p80 + v81 * 0.28 / 8
            local v84 = v_u_45
            local v85 = 180 * v_u_11.quadInOut(v81 / 8) + 120
            local v86 = Vector3.new(0, 0.156, -0.716) + CFrame.Angles(0, 0, (v_u_12(v85))):VectorToWorldSpace(Vector3.new(0, 0.184, 0.28800002))
            v82(v83, v84, Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, -1.5707963267948966):VectorToWorldSpace(v86 - Vector3.new(0, 0.516, -0.628)) + Vector3.new(0, 0, 0.07), v_u_11.linear, nil, v_u_53)
        end
    end
    local v88 = v_u_45
    local v89 = Vector3.new(0, 0.156, -0.716) + CFrame.Angles(0, 0, 2.0943951023931953):VectorToWorldSpace(Vector3.new(0, 0.184, 0.28800002))
    v_u_75(1, v88, Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, -1.5707963267948966):VectorToWorldSpace(v89 - Vector3.new(0, 0.516, -0.628)) + Vector3.new(0, 0, 0.07), v_u_11.sineOut, nil, v_u_53)
    v87(1)
    v_u_75(1.32, v_u_45, v_u_57, v_u_11.sineOut, nil, v_u_53)
    local v90 = v_u_45
    local v91 = Vector3.new(0, 0.156, -0.716) + CFrame.Angles(0, 0, 2.0943951023931953):VectorToWorldSpace(Vector3.new(0, 0.184, 0.28800002))
    v_u_75(1.36, v90, Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, -1.5707963267948966):VectorToWorldSpace(v91 - Vector3.new(0, 0.516, -0.628)) + Vector3.new(0, 0, 0.07), v_u_11.sineIn, nil, v_u_53)
    v87(1.36)
    v_u_75(1.72, v_u_45, v_u_55, v_u_11.sineInOut, nil, v_u_53)
    for v92, v93 in v_u_31 do
        local v94 = (v92 - 1) * 0.23 + 1.72
        if v92 > 1 then
            v_u_75(v94, v_u_45, v_u_55, v_u_11.sineInOut, nil, v_u_53)
        end
        local v95 = (v93 - 1) * 60 + 0
        local v96 = Vector3.new(0, 0.156, -0.716) + CFrame.Angles(0, 0, (v_u_12(v95))):VectorToWorldSpace(Vector3.new(0, 0.184, 0.28800002))
        local v97 = Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, -1.5707963267948966):VectorToWorldSpace(v96 - Vector3.new(0, 0.516, -0.628))
        v_u_75(v94 + 0.085, v_u_45, v97 + Vector3.new(0, 0, 0.426) + Vector3.new(0, -0.05, 0.06), v_u_11.sineOut, nil, v_u_53)
        v_u_75(v94 + 0.15, v_u_45 * v_u_49, v97 + Vector3.new(0, -0.05, 0.06), v_u_11.quadIn, nil, v_u_53)
    end
    v_u_75(3.11, v_u_45, Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, -1.5707963267948966):VectorToWorldSpace(p_u_60 - Vector3.new(0, 0.516, -0.628)), v_u_11.sineInOut, nil, v_u_53)
    for v98 = 1, 5 do
        local v99 = v98 * 0.1200000000000001 / 5 + 3.11
        local v100
        if v98 == 5 then
            v100 = v_u_45 * v_u_50
        else
            v100 = v_u_45
        end
        local v101 = -v_u_34(v99)
        v_u_75(v99, v100, Vector3.new(0, 0.516, -0.628) + CFrame.Angles(0, 0, (v_u_12(v101))):VectorToWorldSpace(p_u_60 - Vector3.new(0, 0.516, -0.628)), v_u_11.linear, nil, v_u_53:Lerp(CFrame.identity, v98 / 5))
    end
    v_u_75(3.28, v_u_45, p_u_60, v_u_11.quadOut)
    v_u_75(3.48, CFrame.identity, p_u_60, v_u_11.cubicInOut, v_u_52, nil, v_u_51)
    v_u_75(v_u_15, CFrame.identity, p_u_60, v_u_11.sineInOut)
    v_u_58 = v_u_64
    v_u_59 = p_u_60
    return {
        ["Keyframes"] = v_u_63
    }
end
local function v_u_111(p103) -- name: sampleHand
    -- upvalues: (ref) v_u_58, (ref) v_u_59
    local v104 = v_u_58[#v_u_58]
    if v104 == nil then
        return v_u_59
    end
    local v105 = v_u_59
    local v106 = 0
    for _, v107 in v_u_58 do
        if p103 <= v107.Time then
            v104 = v107
            break
        end
        v106 = v107.Time
        v105 = v107.Pos
        v104 = v107
    end
    local v108 = v104.Time - v106
    local v109
    if v108 > 1e-6 then
        local v110 = (p103 - v106) / v108
        v109 = math.clamp(v110, 0, 1)
    else
        v109 = 1
    end
    return v105:Lerp(v104.Pos, v104.Easing(v109))
end
local v_u_112 = v_u_4.NewAnimator()
local v_u_113 = 0
local v_u_114 = table.create(6, true)
local v_u_115 = false
local v_u_116 = false
local v_u_117 = false
local function v_u_129(p118, p119) -- name: setCylinder
    -- upvalues: (copy) v_u_4, (copy) v_u_12
    local v120 = p118.GetPart("Cylinder")
    local v121
    if v120 then
        v121 = v120:FindFirstChild("CylinderJoint")
    else
        v121 = v120
    end
    if v120 ~= nil and (v121 ~= nil and v121:IsA("Weld")) then
        local v122 = v_u_4.CopyScale(p118)
        local v123 = CFrame.identity
        local v124 = p118.GetPart("Barrel")
        if v124 and v121.Part0 == v124 then
            local v125 = v124:FindFirstChild("HingeJoint")
            if v125 and v125:IsA("Weld") then
                v123 = (v125:GetAttribute("RestC0") or v125.C0) * v125.C1:Inverse()
            else
                local v126 = p118.GetPart("Handle")
                if v126 then
                    v123 = v126.CFrame:ToObjectSpace(v124.CFrame)
                end
            end
        end
        local v127 = v123:PointToObjectSpace(Vector3.new(0, 0.156, -0.716) * v122)
        local v128 = v123:VectorToObjectSpace(Vector3.new(0, 0, 1))
        v_u_4.SetJoint(p118, "Cylinder", "CylinderJoint", CFrame.new(v127) * CFrame.fromAxisAngle(v128, (v_u_12(p119))) * CFrame.new(-v127))
    end
end
local v_u_130 = { "Shell", "ShellHead", "ShellNose" }
local v_u_131 = false
local function v_u_136(p132, p133) -- name: setShellVisible
    -- upvalues: (ref) v_u_131, (copy) v_u_130
    v_u_131 = p133
    for _, v134 in v_u_130 do
        local v135 = p132.GetPart(v134)
        if not v135 then
            continue
        end
        v135.Transparency = p133 and 0 or 1
    end
end
local function v_u_142(p137, p138, p139) -- name: setShell
    -- upvalues: (copy) v_u_4, (copy) v_u_12
    local v140 = v_u_4.CopyScale(p137)
    local v141
    if p138 then
        v141 = CFrame.new(p138 * v140) * CFrame.Angles(v_u_12(p139), 0, 0) * CFrame.new(Vector3.new(-0, -0.34, 0.428) * v140)
    else
        v141 = CFrame.identity
    end
    v_u_4.SetJoint(p137, "Shell", "ShellJoint", v141)
end
local function v_u_146(p143) -- name: applyRounds
    -- upvalues: (copy) v_u_114
    for v144 = 1, 6 do
        local v145 = p143.GetPart("Round" .. v144)
        if not v145 then
            continue
        end
        v145.Transparency = v_u_114[v144] and 0 or 1
    end
end
local function v_u_149(p147) -- name: finishTurn
    -- upvalues: (ref) v_u_117, (copy) v_u_112, (copy) v_u_114, (copy) v_u_129, (copy) v_u_146
    if v_u_117 then
        v_u_117 = false
        v_u_112:Stop("turn")
        local v148 = v_u_114[1]
        v_u_114[1] = v_u_114[2]
        v_u_114[2] = v_u_114[3]
        v_u_114[3] = v_u_114[4]
        v_u_114[4] = v_u_114[5]
        v_u_114[5] = v_u_114[6]
        v_u_114[6] = v148
        v_u_129(p147, 0)
        v_u_146(p147)
    end
end
local v_u_150 = {}
local v_u_151 = {}
local v_u_152 = {}
local function v_u_168(p153) -- name: makeCases
    -- upvalues: (copy) v_u_150, (copy) v_u_151, (copy) v_u_152, (copy) v_u_114
    for _, v154 in v_u_150 do
        v154:Destroy()
    end
    local v155 = v_u_150
    table.clear(v155)
    local v156 = v_u_151
    table.clear(v156)
    local v157 = v_u_152
    table.clear(v157)
    local v158 = p153.GetPart("Handle")
    if v158 ~= nil then
        for v159 = 1, 6 do
            local v160 = p153.GetPart("Round" .. v159)
            if v160 and v_u_114[v159] then
                local v161 = v160:Clone()
                for _, v162 in v161:GetDescendants() do
                    if not (v162:IsA("JointInstance") or (v162:IsA("WeldConstraint") or (v162:IsA("Constraint") or v162:IsA("Attachment")))) then
                        continue
                    end
                    v162:Destroy()
                end
                v161.Name = "GLCase" .. v159
                v161.Transparency = 0
                v161.Anchored = false
                local v163 = Instance.new("Weld")
                v163.Name = "CaseJoint"
                v163.Part0 = v158
                v163.Part1 = v161
                v163.C0 = v158.CFrame:ToObjectSpace(v160.CFrame)
                v163.Parent = v161
                v161.Parent = v158.Parent
                local v164 = v_u_150
                table.insert(v164, v161)
                local v165 = v_u_151
                table.insert(v165, v163)
                local v166 = v_u_152
                local v167 = v163.C0
                table.insert(v166, v167)
                v160.Transparency = 1
            end
            v_u_114[v159] = false
        end
    end
end
local function v_u_185(p169) -- name: dropCases
    -- upvalues: (copy) v_u_150, (copy) v_u_13, (copy) v_u_4, (copy) v_u_151, (copy) v_u_152
    local v170 = p169.GetPart("Handle")
    if v170 and p169.IsFirstPerson() then
        for _, v171 in v_u_150 do
            local v172 = v170.CFrame
            local v173 = v_u_13:NextNumber(-4, -2)
            local v174 = v_u_13:NextNumber(-9, -6)
            local v175 = v_u_13
            local v176 = v172:VectorToWorldSpace((Vector3.new(v173, v174, v175:NextNumber(1, 3))))
            local v177 = v_u_4.DropCopy
            local v178 = v_u_13:NextNumber(-8, 8)
            local v179 = v_u_13:NextNumber(-8, 8)
            local v180 = v_u_13
            v177(v171, v176, (Vector3.new(v178, v179, v180:NextNumber(-8, 8))))
        end
    end
    for _, v181 in v_u_150 do
        v181:Destroy()
    end
    local v182 = v_u_150
    table.clear(v182)
    local v183 = v_u_151
    table.clear(v183)
    local v184 = v_u_152
    table.clear(v184)
end
local function v_u_194(p186) -- name: finishReload
    -- upvalues: (copy) v_u_150, (copy) v_u_151, (copy) v_u_152, (copy) v_u_4, (copy) v_u_129, (copy) v_u_142, (ref) v_u_131, (copy) v_u_130, (copy) v_u_114, (copy) v_u_146, (ref) v_u_115
    for _, v187 in v_u_150 do
        v187:Destroy()
    end
    local v188 = v_u_150
    table.clear(v188)
    local v189 = v_u_151
    table.clear(v189)
    local v190 = v_u_152
    table.clear(v190)
    local v191 = v_u_4.CopyScale(p186)
    v_u_4.SetJoint(p186, "Barrel", "HingeJoint", v_u_4.About(Vector3.new(0, 0.516, -0.628) * v191, CFrame.Angles(0, 0, -0)))
    v_u_129(p186, 0)
    v_u_142(p186, nil, 0)
    v_u_131 = false
    for _, v192 in v_u_130 do
        local v193 = p186.GetPart(v192)
        if not v193 then
            continue
        end
        v193.Transparency = 1
    end
    v_u_114[1] = true
    v_u_114[2] = true
    v_u_114[3] = true
    v_u_114[4] = true
    v_u_114[5] = true
    v_u_114[6] = true
    v_u_146(p186)
    v_u_115 = false
end
local function v_u_212(p195, p196, p197) -- name: reloadStep
    -- upvalues: (copy) v_u_15, (copy) v_u_194, (copy) v_u_34, (copy) v_u_4, (copy) v_u_12, (copy) v_u_129, (copy) v_u_44, (ref) v_u_115, (copy) v_u_168, (copy) v_u_150, (copy) v_u_111, (copy) v_u_151, (copy) v_u_152, (copy) v_u_185, (copy) v_u_31, (copy) v_u_114, (copy) v_u_142, (ref) v_u_131, (copy) v_u_136
    if p197.Done then
        return
    elseif v_u_15 <= p196 then
        p197.Done = true
        v_u_194(p195)
    else
        local v198 = v_u_34(p196)
        local v199 = v_u_4.CopyScale(p195)
        v_u_4.SetJoint(p195, "Barrel", "HingeJoint", v_u_4.About(Vector3.new(0, 0.516, -0.628) * v199, CFrame.Angles(0, 0, (v_u_12(-v198)))))
        v_u_129(p195, (v_u_44(p196)))
        if p196 >= 0.56 and not p197.OpenKick then
            p197.OpenKick = true
            p195.Kick(Vector3.new(0.2, 0.6, 0.01))
        end
        if p196 >= 0.68 and not p197.Raked then
            p197.Raked = true
            v_u_115 = true
            v_u_168(p195)
        end
        if #v_u_150 > 0 then
            if p196 < 0.9 then
                local v200 = (v_u_111(p196) - v_u_111(0.68)) * v_u_4.CopyScale(p195)
                for v201, v202 in v_u_151 do
                    v202.C0 = CFrame.new(v200) * v_u_152[v201]
                end
            else
                v_u_185(p195)
            end
        end
        if p196 >= 1.72 then
            local v203 = false
            for v204, v205 in v_u_31 do
                local v206 = (v204 - 1) * 0.23 + 1.72
                if v206 + 0.15 <= p196 then
                    if p197.Seated[v204] then
                        continue
                    end
                    p197.Seated[v204] = true
                    v_u_114[v205] = true
                    local v207 = p195.GetPart("Round" .. v205)
                    if v207 then
                        v207.Transparency = 0
                    end
                    p195.Kick(Vector3.new(0.25, 0, 0.01))
                else
                    if v206 > p196 then
                        continue
                    end
                    local v208 = p196 - v206
                    local v209 = v_u_142
                    local v210 = v_u_111(p196) - Vector3.new(0, -0.05, 0.06)
                    local v211 = v208 / 0.085
                    v209(p195, v210, (1 - math.clamp(v211, 0, 1)) * -25)
                    v203 = true
                end
            end
            if v203 ~= v_u_131 then
                v_u_136(p195, v203)
            end
        end
        if p196 >= 3.23 and not p197.CloseKick then
            p197.CloseKick = true
            p195.Kick(Vector3.new(0.5, -0.4, 0.03))
        end
    end
end
local function v_u_220(p_u_213) -- name: startReload
    -- upvalues: (copy) v_u_149, (copy) v_u_7, (ref) v_u_113, (ref) v_u_10, (copy) v_u_31, (copy) v_u_5, (copy) v_u_112, (copy) v_u_15, (copy) v_u_212
    v_u_149(p_u_213)
    if v_u_7.ReloadGrenades() then
        v_u_113 = v_u_113 + 1
        local v_u_214 = v_u_113
        v_u_10()
        local v215 = {
            { "GL.Open", 0.56 },
            { "GL.Wind", 1 }
        }
        for v216 = 1, #v_u_31 do
            local v217 = { "GL.ShellIn", (v216 - 1) * 0.23 + 1.72 + 0.15 }
            table.insert(v215, v217)
        end
        table.insert(v215, { "GL.Close", 3.23 })
        v_u_10 = v_u_5.Timeline(v215)
        p_u_213.PlayClip("Reload")
        local v_u_218 = {
            ["Raked"] = false,
            ["Seated"] = nil,
            ["OpenKick"] = false,
            ["CloseKick"] = false,
            ["Done"] = false,
            ["Seated"] = {}
        }
        v_u_112:Play("reload", v_u_15, function(p219)
            -- upvalues: (ref) v_u_113, (copy) v_u_214, (ref) v_u_212, (copy) p_u_213, (ref) v_u_15, (copy) v_u_218
            if v_u_113 == v_u_214 then
                v_u_212(p_u_213, p219 * v_u_15, v_u_218)
            end
        end)
    end
end
local function v_u_225(p221) -- name: rebuildReloadClip
    -- upvalues: (copy) v_u_4, (copy) v_u_102
    local v222 = p221.GetPart("Handle")
    if v222 then
        v222 = v222:FindFirstChild("LeftGrip")
    end
    local v223 = CFrame.identity
    local v224
    if v222 and v222:IsA("Attachment") then
        v224 = v222.Position / v_u_4.CopyScale(p221)
        v223 = v222.CFrame.Rotation
    else
        v224 = Vector3.new(0, -0.09, -1.228)
    end
    p221.Definition.Clips.Reload = v_u_102(v224, v223, p221.Definition.ViewmodelScale)
end
local v254 = {
    ["Id"] = "GrenadeLauncher",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.7,
    ["RightShoulder"] = Vector3.new(2.5, -3.7, 1.4),
    ["LeftShoulder"] = Vector3.new(-0.7, -6.4, -1.3),
    ["HandInset"] = 0.12,
    ["AimOffset"] = nil,
    ["AimFov"] = 50,
    ["Cooldown"] = nil,
    ["BobScale"] = 1.2,
    ["SwayScale"] = 1.25,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.35, -1.8, -3.3) * CFrame.Angles(0, 0.023736477827122883, 0) * CFrame.Angles(0.021467549799530253, 0, -0.06981317007977318),
    ["AimOffset"] = CFrame.new(0, -1.25, -2.3),
    ["Cooldown"] = v14.FireInterval,
    ["Clips"] = {
        ["Idle"] = v17,
        ["Equip"] = v20,
        ["Use"] = v26,
        ["Reload"] = v_u_102(Vector3.new(0, -0.09, -1.228), CFrame.identity, 1.7)
    },
    ["OnEquip"] = function(p226) -- name: OnEquip
        -- upvalues: (ref) v_u_113, (copy) v_u_4, (ref) v_u_10, (copy) v_u_5, (copy) v_u_7, (copy) v_u_114, (ref) v_u_116, (ref) v_u_117, (ref) v_u_115, (ref) v_u_131, (copy) v_u_225, (copy) v_u_129, (copy) v_u_142, (copy) v_u_130, (copy) v_u_146
        local v_u_227 = v_u_113
        v_u_4.AfterDraw(p226, 0, function()
            -- upvalues: (ref) v_u_113, (copy) v_u_227
            return v_u_113 == v_u_227
        end, function()
            -- upvalues: (ref) v_u_10, (ref) v_u_5
            v_u_10 = v_u_5.Timeline({
                { "AK.Equip", 0 },
                { "AK.Safety", 0.56 }
            })
        end)
        local v228 = v_u_7.GetGrenades()
        local v229 = 0
        for _, v230 in v_u_114 do
            if not v230 then
                continue
            end
            v229 = v229 + 1
        end
        if v228 >= 6 then
            v_u_114[1] = true
            v_u_114[2] = true
            v_u_114[3] = true
            v_u_114[4] = true
            v_u_114[5] = true
            v_u_114[6] = true
        elseif v_u_116 or v229 < v228 then
            v_u_114[1] = v228 >= 1
            v_u_114[2] = v228 >= 2
            v_u_114[3] = v228 >= 3
            v_u_114[4] = v228 >= 4
            v_u_114[5] = v228 >= 5
            v_u_114[6] = v228 >= 6
        end
        v_u_116 = false
        v_u_117 = false
        v_u_115 = false
        v_u_131 = false
        v_u_225(p226)
        local v231 = v_u_4.CopyScale(p226)
        v_u_4.SetJoint(p226, "Barrel", "HingeJoint", v_u_4.About(Vector3.new(0, 0.516, -0.628) * v231, CFrame.Angles(0, 0, -0)))
        v_u_129(p226, 0)
        v_u_142(p226, nil, 0)
        v_u_131 = false
        for _, v232 in v_u_130 do
            local v233 = p226.GetPart(v232)
            if not v233 then
                continue
            end
            v233.Transparency = 1
        end
        v_u_146(p226)
    end,
    ["OnUse"] = function(p_u_234) -- name: OnUse
        -- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_220, (copy) v_u_8, (copy) v_u_4, (copy) v_u_13, (copy) v_u_3, (copy) v_u_149, (ref) v_u_117, (copy) v_u_112, (copy) v_u_129, (copy) v_u_11
        local v235, v236 = v_u_7.GetGrenades()
        if v236 then
            return
        elseif v235 <= 0 then
            v_u_5.Play("GL.Dry")
            v_u_220(p_u_234)
            return
        else
            local v237 = p_u_234.GetAimRay()
            local v238 = v237.Origin
            local v239 = v237.Direction.Unit
            local v240 = v_u_7.TryFireGrenade(v238, v239)
            if v240 ~= nil then
                local v241 = p_u_234.GetAttachment("Muzzle")
                local v242 = v_u_8.FireLocal
                local v243
                if v241 then
                    v243 = v241.Position
                else
                    v243 = v238
                end
                v242(v240, v238, v239, v243)
                v_u_4.MuzzleFlash(p_u_234, 1.1)
                p_u_234.PlayClip("Use")
                local v244 = p_u_234.Kick
                local v245 = v_u_13:NextNumber(-0.5, 0.5)
                v244((Vector3.new(2.6, v245, 0.3)))
                v_u_3.Impulse(0.35, 0.17, 16)
                v_u_149(p_u_234)
                v_u_117 = true
                v_u_112:Play("turn", 0.15, function(p246)
                    -- upvalues: (ref) v_u_129, (copy) p_u_234, (ref) v_u_11, (ref) v_u_149
                    local v247 = (p246 * 0.15 - 0.03) / 0.12
                    local v248 = math.clamp(v247, 0, 1)
                    v_u_129(p_u_234, -60 * v_u_11.quadOut(v248))
                    if p246 >= 1 then
                        v_u_149(p_u_234)
                    end
                end)
            end
        end
    end,
    ["OnReload"] = v_u_220,
    ["OnUnequip"] = function(p249) -- name: OnUnequip
        -- upvalues: (copy) v_u_149, (ref) v_u_10, (ref) v_u_113, (copy) v_u_112, (ref) v_u_115, (ref) v_u_116, (copy) v_u_150, (copy) v_u_151, (copy) v_u_152, (copy) v_u_7
        v_u_149(p249)
        v_u_10()
        v_u_113 = v_u_113 + 1
        v_u_112:Stop()
        if v_u_115 then
            v_u_116 = true
        end
        v_u_115 = false
        for _, v250 in v_u_150 do
            v250:Destroy()
        end
        local v251 = v_u_150
        table.clear(v251)
        local v252 = v_u_151
        table.clear(v252)
        local v253 = v_u_152
        table.clear(v253)
        v_u_7.CancelGrenadeReload()
    end
}
return v254
