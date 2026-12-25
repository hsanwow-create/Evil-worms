local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("Players")
local v4 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
local v5 = v1:WaitForChild("Services")
require(script.Parent.Parent.ToolTypes)
local v_u_6 = require(script.Parent.Parent.WeaponKit)
local v_u_7 = require(script.Parent.Parent:WaitForChild("BowRig"))
local v_u_8 = require(v5:WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_9 = require(v5:WaitForChild("ViewmodelService"):WaitForChild("BodyPose"))
local v_u_10 = require(v5:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v11 = v5:WaitForChild("CombatService")
local v_u_12 = require(v11:WaitForChild("ArsenalController"))
local v_u_13 = require(v11:WaitForChild("BowFx"))
local v_u_14 = require(v11:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v15 = v4.easing
local v_u_16 = math.rad
local v_u_17 = v_u_14.PowerBow
local v18 = v_u_17.ReloadTime
local v_u_19 = Random.new()
local v_u_20 = false
local v_u_21 = false
local v_u_22 = false
local v_u_23 = false
local v_u_24 = 0
local v_u_25 = 0
local v_u_26 = false
local v_u_27 = 0
local v_u_28 = 0
local v_u_29 = 0
local v_u_30 = 0
local v_u_31 = 0
local v_u_32 = 0
local v_u_33 = 0
local v_u_34 = nil
local v_u_35 = nil
local function v_u_36() end
local function v_u_41(p37, p38, p39, p40) -- name: holdAt
    -- upvalues: (copy) v_u_16
    return CFrame.new(p37) * CFrame.Angles(0, v_u_16(p38), 0) * CFrame.Angles(v_u_16(p39), 0, 0) * CFrame.Angles(0, 0, (v_u_16(-p40))) * CFrame.new(0, -0.5890000000000001, 0)
end
local v_u_42 = {
    Vector3.new(0.95, -0.58, -6.3),
    32,
    -6,
    42
}
local v_u_43 = {
    Vector3.new(0.8, -0.75, -6.6),
    0.858299541286648,
    0.8046630963424927,
    5
}
local function v_u_48(p44) -- name: holdFor
    -- upvalues: (copy) v_u_42, (copy) v_u_43, (copy) v_u_41
    local v45 = p44 * p44 * (3 - p44 * 2)
    local v46 = v_u_42
    local v47 = v_u_43
    return v_u_41(v46[1]:Lerp(v47[1], v45), v46[2] + (v47[2] - v46[2]) * v45, v46[3] + (v47[3] - v46[3]) * v45, v46[4] + (v47[4] - v46[4]) * v45)
end
local v49 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v50 = {}
local v51 = {
    ["Time"] = 2.1,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.04, 0.02) * CFrame.Angles(0.008726646259971648, 0, 0.008726646259971648)
    },
    ["Easing"] = v15.sineInOut
}
__set_list(v50, 1, {v51, {
    ["Time"] = 4.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v15.sineInOut
}})
v49.Keyframes = v50
local v52 = {}
local v53 = {}
local v54 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.6, -3.4, 0.6) * CFrame.Angles(-0.3490658503988659, 0.3141592653589793, 0.4188790204786391)
    }
}
local v55 = {
    ["Time"] = 0.36,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.1, 0) * CFrame.Angles(0.04363323129985824, -0.03490658503988659, -0.03490658503988659)
    },
    ["Easing"] = v15.cubicOut
}
__set_list(v53, 1, {v54, v55, {
    ["Time"] = 0.55,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v15.sineInOut
}})
v52.Keyframes = v53
local v56 = CFrame.new(Vector3.new(2.3249998, -4.0299997, 2.48))
local v_u_57 = v_u_17.Interval - 0.05
local v58 = {}
local v59 = {}
local v60 = {
    ["Time"] = 0.04,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.03, -0.16) * CFrame.Angles(-0.026179938779914945, 0, 0),
        ["RightHand"] = CFrame.new(Vector3.new(0.18599999, 0.030999998, 0.54249996))
    },
    ["Easing"] = v15.quadOut
}
local v61 = {
    ["Time"] = 0.14,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.05, 0.03) * CFrame.Angles(-0.05235987755982989, 0, 0),
        ["RightHand"] = CFrame.new(Vector3.new(1.0849999, -1.55, 1.3949999))
    },
    ["Easing"] = v15.quadOut
}
local v62 = {
    ["Time"] = 0.24,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["RightHand"] = v56
    },
    ["Easing"] = v15.sineInOut
}
local v63 = {
    ["Time"] = v_u_57,
    ["Pose"] = {
        ["RightHand"] = CFrame.identity
    },
    ["Easing"] = v15.cubicOut
}
__set_list(v59, 1, {v60, v61, v62, v63, {
    ["Time"] = v_u_57 + 0.12,
    ["Pose"] = {},
    ["Easing"] = v15.sineOut
}})
v58.Keyframes = v59
local v64 = v18 - 0.55
local v_u_65 = v18 - 0.3
local v66 = CFrame.new(-0.25, -0.5, 0.25) * CFrame.Angles(-0.12217304763960307, 0.17453292519943295, 0.15707963267948966)
local v67 = {}
local v68 = {}
local v69 = {
    ["Time"] = 0.25,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v66,
        ["RightHand"] = CFrame.new(Vector3.new(0.93, -1.3949999, 1.0849999))
    },
    ["Easing"] = v15.sineInOut
}
local v70 = {
    ["Time"] = 0.45,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v66,
        ["RightHand"] = v56
    },
    ["Easing"] = v15.sineInOut
}
local v71 = {
    ["Time"] = 0.67,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v66 * CFrame.new(0, -0.05, 0),
        ["RightHand"] = v56 * CFrame.new(0.1, -0.35, 0)
    },
    ["Easing"] = v15.sineInOut
}
local v72 = {
    ["Time"] = 1.15,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v66,
        ["RightHand"] = v56 * CFrame.new(0, 0.1, 0)
    },
    ["Easing"] = v15.sineInOut
}
local v73 = {
    ["Time"] = v64,
    ["Pose"] = {
        ["Root"] = v66,
        ["RightHand"] = CFrame.new(Vector3.new(0.54249996, -0.775, 0.93))
    },
    ["Easing"] = v15.sineInOut
}
local v74 = {
    ["Time"] = v_u_65,
    ["Pose"] = {
        ["Root"] = v66 * CFrame.new(0, 0.03, -0.05)
    },
    ["Easing"] = v15.quadIn
}
__set_list(v68, 1, {v69, v70, v71, v72, v73, v74, {
    ["Time"] = v18,
    ["Pose"] = {},
    ["Easing"] = v15.sineInOut
}})
v67.Keyframes = v68
local function v_u_80(p75, p76) -- name: carryArrow
    -- upvalues: (copy) v_u_7
    for v77, v78 in v_u_7.ArrowInHand() do
        if p76 then
            p75.HoldPart(v77, "Right", CFrame.new(v78 * 1.55))
        else
            p75.ReleasePart(v77)
        end
    end
    local v79 = p75.GetPart("Handle")
    if v79 then
        v79 = v79.Parent
    end
    if v79 then
        if not p76 then
            v_u_7.Home(v79)
        end
        v_u_7.Arrow(v79, true)
    end
    if not p76 then
        v_u_7.Arrow(p75.Tool, true)
    end
end
function v_u_9.AimHooks.PowerBow(p81, p82)
    -- upvalues: (copy) v_u_7
    v_u_7.Set(p81, p82)
end
local v_u_83 = nil
local function v_u_93(p_u_84) -- name: startReload
    -- upvalues: (ref) v_u_20, (copy) v_u_12, (ref) v_u_33, (ref) v_u_22, (ref) v_u_23, (ref) v_u_26, (ref) v_u_28, (ref) v_u_29, (ref) v_u_30, (ref) v_u_25, (ref) v_u_35, (copy) v_u_10, (copy) v_u_9, (ref) v_u_36, (copy) v_u_65, (copy) v_u_7, (copy) v_u_80
    if v_u_20 and v_u_12.Reload("PowerBow") then
        v_u_33 = v_u_33 + 1
        local v_u_85 = v_u_33
        v_u_22 = false
        if v_u_23 then
            v_u_23 = false
            v_u_26 = false
            local v86 = v_u_25
            local v87 = os.clock()
            v_u_28 = v86
            v_u_29 = v87
            v_u_30 = 0.18
            if v_u_35 then
                v_u_10.Stop(v_u_35, 0.08)
                v_u_35 = nil
            end
            v_u_9.SetDraw(nil)
        end
        p_u_84.PlayClip("Reload")
        v_u_36()
        local v88 = {
            { "PowerBow.Quiver", 0.45 },
            { "PowerBow.Quiver", 0.95 },
            { "PowerBow.Nock", v_u_65 }
        }
        v_u_36 = v_u_10.Timeline(v88)
        local v89 = p_u_84.GetPart("Handle")
        if v89 then
            v89 = v89.Parent
        end
        if v89 then
            v_u_7.Arrow(v89, false)
        end
        v_u_7.Arrow(p_u_84.Tool, false)
        task.delay(1.15, function()
            -- upvalues: (ref) v_u_33, (copy) v_u_85, (ref) v_u_20, (ref) v_u_80, (copy) p_u_84
            if v_u_33 == v_u_85 and v_u_20 then
                v_u_80(p_u_84, true)
            end
        end)
        task.delay(v_u_65, function()
            -- upvalues: (ref) v_u_33, (copy) v_u_85, (ref) v_u_20, (copy) p_u_84, (ref) v_u_7
            if v_u_33 == v_u_85 and v_u_20 then
                local v90 = p_u_84
                for v91, _ in v_u_7.ArrowInHand() do
                    v90.ReleasePart(v91)
                end
                local v92 = v90.GetPart("Handle")
                if v92 then
                    v92 = v92.Parent
                end
                if v92 then
                    v_u_7.Home(v92)
                    v_u_7.Arrow(v92, true)
                end
                v_u_7.Arrow(v90.Tool, true)
            end
        end)
    end
end
local function v_u_115(p_u_94) -- name: loose
    -- upvalues: (ref) v_u_26, (ref) v_u_25, (copy) v_u_12, (ref) v_u_23, (ref) v_u_28, (ref) v_u_29, (ref) v_u_30, (ref) v_u_35, (copy) v_u_10, (copy) v_u_9, (copy) v_u_13, (ref) v_u_31, (copy) v_u_7, (copy) v_u_19, (copy) v_u_8, (ref) v_u_32, (copy) v_u_17, (copy) v_u_14, (copy) v_u_3, (ref) v_u_33, (ref) v_u_20, (copy) v_u_80, (copy) v_u_57, (copy) v_u_93
    local v95 = v_u_26 and 1 or v_u_25
    local v96 = p_u_94.GetAimRay()
    local v97 = v96.Direction.Unit
    local v98 = v_u_12.Use("PowerBow", v96.Origin, v97, v95)
    if v98 == nil then
        v_u_23 = false
        v_u_26 = false
        local v99 = v_u_25
        local v100 = os.clock()
        v_u_28 = v99
        v_u_29 = v100
        v_u_30 = 0.18
        if v_u_35 then
            v_u_10.Stop(v_u_35, 0.08)
            v_u_35 = nil
        end
        v_u_9.SetDraw(nil)
        return
    else
        local v101 = p_u_94.GetAttachment("Muzzle")
        local v102 = v_u_13.Launch
        local v103
        if v101 then
            v103 = v101.Position
        else
            v103 = v96.Origin
        end
        v102(v98, v103, v97, v95)
        if v_u_10.Has("PowerBow.Fire") then
            v_u_10.Play("PowerBow.Fire", nil, v95 * 0.35 + 0.65, 1.2 - v95 * 0.25)
        end
        v_u_23 = false
        v_u_26 = false
        local v104 = v_u_25
        local v105 = os.clock()
        v_u_28 = v104
        v_u_29 = v105
        v_u_30 = 0.05
        if v_u_35 then
            v_u_10.Stop(v_u_35, 0.08)
            v_u_35 = nil
        end
        v_u_9.SetDraw(nil)
        v_u_31 = 1
        local v106 = p_u_94.GetPart("Handle")
        if v106 then
            v106 = v106.Parent
        end
        if v106 then
            v_u_7.Arrow(v106, false)
        end
        v_u_7.Arrow(p_u_94.Tool, false)
        p_u_94.PlayClip("Loose")
        local v107 = p_u_94.Kick
        local v108 = v95 * 1.6 + 0.6
        local v109 = v_u_19:NextNumber(-0.3, 0.3)
        local v110 = -0.05 - v95 * 0.08
        v107((Vector3.new(v108, v109, v110)))
        v_u_8.Impulse(v95 * 0.17 + 0.08, 0.1, 18)
        v_u_32 = os.clock() + v_u_17.Interval * v_u_14.RateScale(v_u_3.LocalPlayer)
        v_u_33 = v_u_33 + 1
        local v_u_111 = v_u_33
        if v_u_12.Get("PowerBow") >= 1 then
            task.delay(0.24, function()
                -- upvalues: (ref) v_u_33, (copy) v_u_111, (ref) v_u_20, (ref) v_u_80, (copy) p_u_94
                if v_u_33 == v_u_111 and v_u_20 then
                    v_u_80(p_u_94, true)
                end
            end)
            task.delay(v_u_57, function()
                -- upvalues: (ref) v_u_33, (copy) v_u_111, (ref) v_u_20, (copy) p_u_94, (ref) v_u_7, (ref) v_u_10
                if v_u_33 == v_u_111 and v_u_20 then
                    local v112 = p_u_94
                    for v113, _ in v_u_7.ArrowInHand() do
                        v112.ReleasePart(v113)
                    end
                    local v114 = v112.GetPart("Handle")
                    if v114 then
                        v114 = v114.Parent
                    end
                    if v114 then
                        v_u_7.Home(v114)
                        v_u_7.Arrow(v114, true)
                    end
                    v_u_7.Arrow(v112.Tool, true)
                    if v_u_10.Has("PowerBow.Nock") then
                        v_u_10.Play("PowerBow.Nock", nil, 0.6)
                    end
                end
            end)
        else
            task.delay(0.35, function()
                -- upvalues: (ref) v_u_33, (copy) v_u_111, (ref) v_u_93, (copy) p_u_94
                if v_u_33 == v_u_111 then
                    v_u_93(p_u_94)
                end
            end)
        end
    end
end
local function v_u_134(p116, p117) -- name: step
    -- upvalues: (copy) v_u_12, (ref) v_u_23, (ref) v_u_21, (ref) v_u_22, (ref) v_u_32, (ref) v_u_26, (ref) v_u_24, (ref) v_u_25, (ref) v_u_35, (copy) v_u_10, (copy) v_u_17, (copy) v_u_14, (copy) v_u_3, (ref) v_u_27, (copy) v_u_9, (copy) v_u_115, (ref) v_u_28, (ref) v_u_29, (ref) v_u_30, (ref) v_u_31, (copy) v_u_48, (copy) v_u_7, (ref) v_u_83
    local v118 = os.clock()
    local v119, v120 = v_u_12.Get("PowerBow")
    if not v_u_23 and (v_u_21 or v_u_22) and (not v120 and (v119 >= 1 and v_u_32 <= v118)) then
        v_u_23 = true
        v_u_26 = false
        v_u_24 = v118
        v_u_25 = 0
        local v121
        if v_u_22 or not v_u_10.Has("PowerBow.Draw") then
            v121 = nil
        else
            v121 = v_u_10.Play("PowerBow.Draw", nil, 0.7, 0.8)
        end
        v_u_35 = v121
    end
    if v_u_23 then
        local v122 = (v118 - v_u_24) / (v_u_17.ChargeTime * v_u_14.RateScale(v_u_3.LocalPlayer))
        v_u_25 = math.clamp(v122, 0, 1)
        if v_u_25 >= 1 and not v_u_26 then
            v_u_26 = true
            v_u_27 = v118
            if v_u_35 then
                v_u_10.Stop(v_u_35, 0.1)
                v_u_35 = nil
            end
            if v_u_10.Has("PowerBow.Full") then
                v_u_10.Play("PowerBow.Full", nil, 0.7, 1.25)
            end
            p116.Kick(Vector3.new(0.25, 0, 0.02))
        end
        v_u_9.SetDraw(v_u_25)
        if v_u_22 then
            v_u_22 = false
            if not v_u_21 then
                v_u_115(p116)
            end
        end
    elseif v_u_25 > 0 then
        local v123 = v_u_28
        local v124 = 1 - (v118 - v_u_29) / v_u_30
        v_u_25 = v123 * math.max(0, v124)
    end
    local v125
    if v_u_23 then
        v125 = 0
    else
        local v126 = v_u_31 - p117 / 0.35
        v125 = math.max(0, v126)
    end
    v_u_31 = v125
    local v127 = p116.GetPart("Handle")
    if v127 then
        v127 = v127.Parent
    end
    local v128 = v_u_48(v_u_25)
    local v129
    if v_u_23 then
        local v130
        v130, v129 = v_u_9.Tremor(v_u_25, not v_u_26 and 0 or v118 - v_u_27, v118)
        v128 = v128 * CFrame.new(0, 0.5890000000000001, 0) * v130 * CFrame.new(0, -0.5890000000000001, 0)
    else
        v129 = 0
    end
    if v127 then
        local v131 = v_u_7.Set
        local v132 = v_u_25 - v129 * 0.012
        local v133 = v_u_31 * 2
        v131(v127, v132, (math.min(1, v133)))
        v_u_7.StepTip(v127)
    end
    v_u_7.StepTip(p116.Tool)
    v_u_83.HoldOffset = v128
end
local v158 = {
    ["Id"] = "PowerBow",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.55,
    ["RightShoulder"] = Vector3.new(4.4, -3.6, 0.6),
    ["LeftShoulder"] = Vector3.new(0.8, -5.4, -0.8),
    ["HandInset"] = 0.12,
    ["Cooldown"] = 0.05,
    ["Channeled"] = true,
    ["BobScale"] = 1.1,
    ["SwayScale"] = 1.2,
    ["Clips"] = nil,
    ["Hints"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnRelease"] = nil,
    ["OnCancel"] = nil,
    ["OnAltUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = v_u_41(v_u_42[1]:Lerp(v_u_43[1], 0), v_u_42[2] + (v_u_43[2] - v_u_42[2]) * 0, v_u_42[3] + (v_u_43[3] - v_u_42[3]) * 0, v_u_42[4] + (v_u_43[4] - v_u_42[4]) * 0),
    ["Clips"] = {
        ["Idle"] = v49,
        ["Equip"] = v52,
        ["Loose"] = v58,
        ["Reload"] = v67
    },
    ["Hints"] = {
        {
            ["Keys"] = nil,
            ["Text"] = "Hold to draw, let go to shoot",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "LMB",
                ["Gamepad"] = "R2"
            }
        },
        {
            ["Keys"] = nil,
            ["Text"] = "Let the string down",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "RMB",
                ["Gamepad"] = "L2"
            }
        }
    },
    ["OnEquip"] = function(p_u_135) -- name: OnEquip
        -- upvalues: (ref) v_u_20, (ref) v_u_33, (ref) v_u_21, (ref) v_u_22, (ref) v_u_23, (ref) v_u_26, (ref) v_u_25, (ref) v_u_31, (ref) v_u_32, (ref) v_u_83, (copy) v_u_42, (copy) v_u_43, (copy) v_u_41, (copy) v_u_6, (copy) v_u_10, (copy) v_u_12, (copy) v_u_7, (copy) v_u_13, (ref) v_u_34, (copy) v_u_2, (copy) v_u_134, (copy) v_u_93
        v_u_20 = true
        v_u_33 = v_u_33 + 1
        local v_u_136 = v_u_33
        v_u_21 = false
        v_u_22 = false
        v_u_23 = false
        v_u_26 = false
        v_u_25 = 0
        v_u_31 = 0
        v_u_32 = os.clock() + 0.3
        local v137 = v_u_42
        local v138 = v_u_43
        v_u_83.HoldOffset = v_u_41(v137[1]:Lerp(v138[1], 0), v137[2] + (v138[2] - v137[2]) * 0, v137[3] + (v138[3] - v137[3]) * 0, v137[4] + (v138[4] - v137[4]) * 0)
        v_u_6.AfterDraw(p_u_135, 0, function()
            -- upvalues: (ref) v_u_33, (copy) v_u_136
            return v_u_33 == v_u_136
        end, function()
            -- upvalues: (ref) v_u_10
            if v_u_10.Has("PowerBow.Equip") then
                v_u_10.Play("PowerBow.Equip")
            end
        end)
        local v_u_139, v_u_140 = v_u_12.Get("PowerBow")
        task.defer(function()
            -- upvalues: (ref) v_u_33, (copy) v_u_136, (ref) v_u_7, (copy) p_u_135, (copy) v_u_139, (copy) v_u_140
            if v_u_33 == v_u_136 then
                v_u_7.Set(p_u_135.Tool, 0)
                local v141 = p_u_135.GetPart("Handle")
                if v141 then
                    v141 = v141.Parent
                end
                if v141 then
                    v_u_7.Home(v141)
                end
                local v142 = p_u_135
                local v143
                if v_u_139 >= 1 then
                    v143 = not v_u_140
                else
                    v143 = false
                end
                local v144 = v142.GetPart("Handle")
                if v144 then
                    v144 = v144.Parent
                end
                if v144 then
                    v_u_7.Arrow(v144, v143)
                end
                v_u_7.Arrow(v142.Tool, v143)
            end
        end)
        function v_u_13.LocalHand()
            -- upvalues: (ref) v_u_20, (copy) p_u_135, (ref) v_u_6
            if v_u_20 and p_u_135.IsFirstPerson() then
                local v145 = p_u_135.GetPart("Handle")
                local v146 = v_u_6.CopyScale(p_u_135)
                if v145 then
                    return (v145.CFrame * CFrame.new(0, 0.38 * v146, -0.3 * v146)).Position
                else
                    return nil
                end
            else
                return nil
            end
        end
        if v_u_34 then
            v_u_34:Disconnect()
        end
        v_u_34 = v_u_2.RenderStepped:Connect(function(p147)
            -- upvalues: (ref) v_u_20, (ref) v_u_134, (copy) p_u_135
            if v_u_20 then
                v_u_134(p_u_135, p147)
            end
        end)
        if v_u_139 < 1 and not v_u_140 then
            task.delay(0.5, function()
                -- upvalues: (ref) v_u_33, (copy) v_u_136, (ref) v_u_93, (copy) p_u_135
                if v_u_33 == v_u_136 then
                    v_u_93(p_u_135)
                end
            end)
        end
    end,
    ["OnUse"] = function(p148) -- name: OnUse
        -- upvalues: (ref) v_u_21, (copy) v_u_12, (copy) v_u_93
        v_u_21 = true
        local v149, v150 = v_u_12.Get("PowerBow")
        if v149 < 1 and not v150 then
            v_u_93(p148)
        end
    end,
    ["OnRelease"] = function(p151) -- name: OnRelease
        -- upvalues: (ref) v_u_21, (ref) v_u_23, (copy) v_u_115, (copy) v_u_12, (ref) v_u_22
        if v_u_21 then
            v_u_21 = false
            if v_u_23 then
                v_u_115(p151)
            elseif not select(2, v_u_12.Get("PowerBow")) then
                v_u_22 = true
            end
        else
            return
        end
    end,
    ["OnCancel"] = function() -- name: OnCancel
        -- upvalues: (ref) v_u_21, (ref) v_u_22, (ref) v_u_23, (ref) v_u_26, (ref) v_u_28, (ref) v_u_29, (ref) v_u_30, (ref) v_u_25, (ref) v_u_35, (copy) v_u_10, (copy) v_u_9
        v_u_21 = false
        v_u_22 = false
        if v_u_23 then
            v_u_23 = false
            v_u_26 = false
            local v152 = v_u_25
            local v153 = os.clock()
            v_u_28 = v152
            v_u_29 = v153
            v_u_30 = 0.18
            if v_u_35 then
                v_u_10.Stop(v_u_35, 0.08)
                v_u_35 = nil
            end
            v_u_9.SetDraw(nil)
        end
    end,
    ["OnAltUse"] = function() -- name: OnAltUse
        -- upvalues: (ref) v_u_21, (ref) v_u_22, (ref) v_u_23, (ref) v_u_26, (ref) v_u_28, (ref) v_u_29, (ref) v_u_30, (ref) v_u_25, (ref) v_u_35, (copy) v_u_10, (copy) v_u_9
        v_u_21 = false
        v_u_22 = false
        if v_u_23 then
            v_u_23 = false
            v_u_26 = false
            local v154 = v_u_25
            local v155 = os.clock()
            v_u_28 = v154
            v_u_29 = v155
            v_u_30 = 0.18
            if v_u_35 then
                v_u_10.Stop(v_u_35, 0.08)
                v_u_35 = nil
            end
            v_u_9.SetDraw(nil)
        end
    end,
    ["OnReload"] = function(p156) -- name: OnReload
        -- upvalues: (copy) v_u_93
        v_u_93(p156)
    end,
    ["OnUnequip"] = function(p157) -- name: OnUnequip
        -- upvalues: (ref) v_u_20, (ref) v_u_33, (ref) v_u_21, (ref) v_u_22, (ref) v_u_23, (ref) v_u_26, (ref) v_u_25, (ref) v_u_34, (ref) v_u_35, (copy) v_u_10, (ref) v_u_36, (copy) v_u_9, (copy) v_u_13, (copy) v_u_7, (copy) v_u_12
        v_u_20 = false
        v_u_33 = v_u_33 + 1
        v_u_21 = false
        v_u_22 = false
        v_u_23 = false
        v_u_26 = false
        v_u_25 = 0
        if v_u_34 then
            v_u_34:Disconnect()
            v_u_34 = nil
        end
        if v_u_35 then
            v_u_10.Stop(v_u_35, 0.05)
            v_u_35 = nil
        end
        v_u_36()
        v_u_9.SetDraw(nil)
        v_u_13.LocalHand = nil
        v_u_7.Set(p157.Tool, 0)
        v_u_7.Arrow(p157.Tool, true)
        v_u_12.CancelReload("PowerBow")
    end
}
v_u_83 = v158
return v_u_83
