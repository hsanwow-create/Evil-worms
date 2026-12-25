local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(script.Parent.Parent.WeaponKit)
local v_u_4 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local function v_u_5() end
local v6 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_7 = require(v6:WaitForChild("CombatController"))
local v8 = require(v6:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_9 = v2.easing
local v_u_10 = math.rad
local v_u_11 = Random.new()
local v_u_12 = v8.AK
local v_u_13 = v_u_3.NewAnimator()
local v_u_14 = 0
local v_u_15 = false
local v16 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v17 = {}
local v18 = {
    ["Time"] = 2.1,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.035, 0.012) * CFrame.Angles(0.009599310885968814, 0.002617993877991494, -0.006108652381980153)
    },
    ["Easing"] = v_u_9.sineInOut
}
__set_list(v17, 1, {v18, {
    ["Time"] = 4.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_9.sineInOut
}})
v16.Keyframes = v17
local v19 = {}
local v20 = {}
local v21 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.35, -1.7, 0.7) * CFrame.Angles(-0.6632251157578453, -0.20943951023931956, 0.3490658503988659),
        ["LeftHand"] = CFrame.new(-0.2, -0.9, 0.5)
    }
}
local v22 = {
    ["Time"] = 0.3,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.12, 0.05) * CFrame.Angles(0.06981317007977318, 0.017453292519943295, -0.03490658503988659),
        ["LeftHand"] = CFrame.new(0, -0.05, 0.04)
    },
    ["Easing"] = v_u_9.cubicOut
}
local v23 = {
    ["Time"] = 0.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.02, 0.07) * CFrame.Angles(-0.010471975511965976, 0, 0.006981317007977318)
    },
    ["Easing"] = v_u_9.quadOut
}
local v24 = {
    ["Time"] = 0.5,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0, 0.03),
        ["RightHand"] = CFrame.new(0.06, -0.14, 0.08)
    },
    ["Easing"] = v_u_9.sineInOut
}
__set_list(v20, 1, {v21, v22, v23, v24, {
    ["Time"] = 0.7,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_9.sineInOut
}})
v19.Keyframes = v20
local v25 = {}
local v26 = {}
local v27 = {
    ["Time"] = 0.028,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.012, 0.075),
        ["Tool"] = CFrame.new(0.005, 0.03, 0.15) * CFrame.Angles(0.05585053606381855, -0.010471975511965976, -0.024434609527920613)
    },
    ["Easing"] = v_u_9.quadOut
}
local v28 = {
    ["Time"] = 0.07,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.006, 0.02) * CFrame.Angles(-0.008726646259971648, 0.0017453292519943296, 0.006108652381980153)
    },
    ["Easing"] = v_u_9.quadInOut
}
__set_list(v26, 1, {v27, v28, {
    ["Time"] = 0.098,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_9.sineOut
}})
v25.Keyframes = v26
local v_u_29 = CFrame.new(-0.8, 0.7, 0.6) * CFrame.Angles(0.13962634015954636, 0.4188790204786391, -0.4886921905584123)
local v_u_30 = CFrame.new(-0.7, 0.6, 0.55) * CFrame.Angles(0.13962634015954636, 0.3490658503988659, 0.6283185307179586)
local v_u_31 = CFrame.new(0, -0.91, 1.05)
local v_u_32 = CFrame.new(0, -0.78, 0.62)
local v_u_33 = CFrame.new(-0.1, -1.7, 0.75)
local v_u_34 = CFrame.new(-0.55, -2.4, 1.2)
local v_u_35 = CFrame.new(-0.7, -2.73, 1.5)
local v_u_36 = CFrame.new(-0.05, -1.25, 0.8)
local v_u_37 = CFrame.new(0, -0.91, 1.05)
local v_u_38 = CFrame.new(0, -1.05, 1)
local v_u_39 = CFrame.new(0.16, 0.51, 0.41)
local v_u_40 = CFrame.new(0.16, 0.51, 1.2)
local v_u_41 = CFrame.new(0.3, 0.67, 1.25)
local v_u_42 = CFrame.new(0.13, 0.42, 0.05) * CFrame.Angles(0.2792526803190927, 0, 0)
local v_u_43 = CFrame.new(-2.8, 3.4, 0)
local v_u_44 = CFrame.identity
local function v64(p45) -- name: reloadKeyframes
    -- upvalues: (copy) v_u_29, (copy) v_u_9, (copy) v_u_31, (copy) v_u_32, (copy) v_u_33, (copy) v_u_34, (copy) v_u_35, (copy) v_u_36, (copy) v_u_37, (copy) v_u_38, (copy) v_u_30, (copy) v_u_39, (copy) v_u_40, (copy) v_u_41, (copy) v_u_43, (copy) v_u_44, (copy) v_u_12
    local v46 = {}
    local v47 = {
        ["Time"] = 0.2,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29,
            ["LeftHand"] = CFrame.new(-0.05, -0.75, 0.75)
        },
        ["Easing"] = v_u_9.cubicOut
    }
    local v48 = {
        ["Time"] = 0.36,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29,
            ["LeftHand"] = v_u_31
        },
        ["Easing"] = v_u_9.sineOut
    }
    local v49 = {
        ["Time"] = 0.5,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29 * CFrame.new(0, -0.02, -0.02) * CFrame.Angles(-0.026179938779914945, 0, -0.017453292519943295),
            ["LeftHand"] = v_u_32
        },
        ["Easing"] = v_u_9.quadInOut
    }
    local v50 = {
        ["Time"] = 0.62,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29,
            ["LeftHand"] = v_u_33
        },
        ["Easing"] = v_u_9.quadOut
    }
    local v51 = {
        ["Time"] = 0.78,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29 * CFrame.Angles(-0.008726646259971648, 0, 0),
            ["LeftHand"] = v_u_34
        },
        ["Easing"] = v_u_9.sineInOut
    }
    local v52 = {
        ["Time"] = 1,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29 * CFrame.Angles(-0.017453292519943295, 0, 0),
            ["LeftHand"] = v_u_35
        },
        ["Easing"] = v_u_9.sineInOut
    }
    local v53 = {
        ["Time"] = 1.24,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29,
            ["LeftHand"] = v_u_36
        },
        ["Easing"] = v_u_9.cubicOut
    }
    local v54 = {
        ["Time"] = 1.38,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29,
            ["LeftHand"] = v_u_32
        },
        ["Easing"] = v_u_9.sineInOut
    }
    local v55 = {
        ["Time"] = 1.54,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29 * CFrame.new(0, 0.05, 0) * CFrame.Angles(0.05235987755982989, 0, 0.017453292519943295),
            ["LeftHand"] = v_u_37
        },
        ["Easing"] = v_u_9.quadIn
    }
    local v56 = {
        ["Time"] = 1.66,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_29 * CFrame.new(0, -0.025, 0),
            ["LeftHand"] = v_u_38
        },
        ["Easing"] = v_u_9.quadOut
    }
    __set_list(v46, 1, {v47, v48, v49, v50, v51, v52, v53, v54, v55, v56})
    if p45 then
        local v57 = {
            ["Time"] = 1.8,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = v_u_30,
                ["LeftHand"] = v_u_39
            },
            ["Easing"] = v_u_9.cubicInOut
        }
        table.insert(v46, v57)
        local v58 = {
            ["Time"] = 1.98,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = v_u_30 * CFrame.new(0, 0, 0.03),
                ["LeftHand"] = v_u_40
            },
            ["Easing"] = v_u_9.quadIn
        }
        table.insert(v46, v58)
        local v59 = {
            ["Time"] = 2.03,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = v_u_30 * CFrame.new(0, 0.02, -0.05) * CFrame.Angles(0.03490658503988659, 0, 0),
                ["LeftHand"] = v_u_41
            },
            ["Easing"] = v_u_9.quadOut
        }
        table.insert(v46, v59)
    else
        local v60 = {
            ["Time"] = 1.92,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = v_u_29 * CFrame.Angles(-0.03490658503988659, 0, 0.13962634015954636),
                ["LeftHand"] = CFrame.new(0, -0.15, 0.1)
            },
            ["Easing"] = v_u_9.sineInOut
        }
        table.insert(v46, v60)
    end
    for _, v61 in v46 do
        v61.Pose.LeftShoulder = v_u_43
        v61.Pose.RightShoulder = v_u_44
    end
    local v62 = {
        ["Time"] = v_u_12.ReloadTime - 0.14,
        ["Pose"] = {
            ["Root"] = CFrame.new(0, -0.02, 0.04) * CFrame.Angles(-0.013962634015954637, 0, 0)
        },
        ["Easing"] = v_u_9.cubicOut
    }
    table.insert(v46, v62)
    local v63 = {
        ["Time"] = v_u_12.ReloadTime,
        ["Pose"] = {},
        ["Easing"] = v_u_9.sineInOut
    }
    table.insert(v46, v63)
    return v46
end
local function v_u_72(p65, p66, p67, p68) -- name: setMagazine
    -- upvalues: (copy) v_u_3, (copy) v_u_10
    local v69 = p65.GetPart(p66)
    local v70
    if v69 then
        v70 = v69:FindFirstChild("MagazineJoint")
    else
        v70 = v69
    end
    if v69 ~= nil and (v70 ~= nil and v70:IsA("Weld")) then
        local v71 = Vector3.new(0, 0.203, -0.97) * v_u_3.CopyScale(p65)
        v_u_3.SetJoint(p65, p66, "MagazineJoint", CFrame.new(0, -p68, 0) * v_u_3.About(v71, CFrame.Angles(v_u_10(p67), 0, 0)))
    end
end
local function v_u_79(p73, p74, p75) -- name: magPose
    -- upvalues: (copy) v_u_3, (copy) v_u_10
    local v76 = p73.GetPart(p74)
    local v77
    if v76 then
        v77 = v76:FindFirstChild("MagazineJoint")
    else
        v77 = v76
    end
    if v76 == nil or (v77 == nil or not v77:IsA("Weld")) then
        return CFrame.identity
    end
    local v78 = Vector3.new(0, 0.203, -0.97) * v_u_3.CopyScale(p73)
    return v_u_3.About(v78, CFrame.Angles(v_u_10(p75), 0, 0))
end
local function v_u_83(p80, p81) -- name: setSelector
    -- upvalues: (copy) v_u_3, (copy) v_u_10
    local v82 = Vector3.new(0.073, 0.278, -0.1) * v_u_3.CopyScale(p80)
    v_u_3.SetJoint(p80, "Selector", "Weld", v_u_3.About(v82, CFrame.Angles(v_u_10(p81 * -13), 0, 0)))
end
local function v_u_112(p_u_84) -- name: startReload
    -- upvalues: (copy) v_u_7, (ref) v_u_14, (ref) v_u_5, (copy) v_u_4, (ref) v_u_15, (copy) v_u_13, (copy) v_u_72, (copy) v_u_9, (copy) v_u_3, (copy) v_u_42, (copy) v_u_79, (copy) v_u_12
    if v_u_7.Reload("AK") then
        v_u_14 = v_u_14 + 1
        local v_u_85 = v_u_14
        v_u_5()
        local v86 = {
            { "AK.MagKnock", 0.5 },
            { "AK.MagIn", 1.54 },
            v_u_15 and { "AK.Charge", 2.03 } or nil
        }
        v_u_5 = v_u_4.Timeline(v86)
        local v87 = v_u_15
        p_u_84.PlayClip(v87 and "ReloadEmpty" or "Reload")
        task.delay(0.36, function()
            -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_13, (ref) v_u_72, (ref) v_u_9
            local v88
            if v_u_14 == v_u_85 then
                v88 = p_u_84.GetPart("Magazine") ~= nil
            else
                v88 = false
            end
            if v88 then
                v_u_13:Play("mag", 0.14, function(p89)
                    -- upvalues: (ref) v_u_72, (ref) p_u_84, (ref) v_u_9
                    v_u_72(p_u_84, "Magazine", 16 * v_u_9.quadIn(p89), 0)
                end)
            end
        end)
        task.delay(0.5, function()
            -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_3, (ref) v_u_42, (ref) v_u_13, (ref) v_u_72
            local v90
            if v_u_14 == v_u_85 then
                v90 = p_u_84.GetPart("Magazine") ~= nil
            else
                v90 = false
            end
            if v90 then
                local v91 = p_u_84.GetPart("Magazine")
                if v91 then
                    v_u_3.Spare(p_u_84, "Magazine", "MagazineJoint", "MagazineOld")
                    p_u_84.HoldPart("MagazineOld", "Left", v_u_42)
                    v_u_13:Stop("mag")
                    v_u_72(p_u_84, "Magazine", 0, 0)
                    v91.Transparency = 1
                end
            else
                return
            end
        end)
        task.delay(0.78, function()
            -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_3
            local v92
            if v_u_14 == v_u_85 then
                v92 = p_u_84.GetPart("Magazine") ~= nil
            else
                v92 = false
            end
            if v92 then
                p_u_84.ReleasePart("MagazineOld")
                local v93 = p_u_84.GetPart("MagazineOld")
                if v93 then
                    v_u_3.DropCopy(v93, v93.CFrame.UpVector * -6 + v93.CFrame.RightVector * -2, v93.CFrame.RightVector * 4)
                    v93:Destroy()
                end
            end
        end)
        task.delay(0.96, function()
            -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_3, (ref) v_u_42
            local v94
            if v_u_14 == v_u_85 then
                v94 = p_u_84.GetPart("Magazine") ~= nil
            else
                v94 = false
            end
            if v94 then
                v_u_3.Spare(p_u_84, "Magazine", "MagazineJoint", "MagazineNew")
                p_u_84.HoldPart("MagazineNew", "Left", v_u_42)
            end
        end)
        task.delay(1.2799999999999998, function()
            -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_3, (ref) v_u_13, (ref) v_u_79, (ref) v_u_9
            local v95
            if v_u_14 == v_u_85 then
                v95 = p_u_84.GetPart("Magazine") ~= nil
            else
                v95 = false
            end
            if v95 then
                p_u_84.ReleasePart("MagazineNew")
                v_u_3.BlendJoint(v_u_13, "new", p_u_84, "MagazineNew", "MagazineJoint", v_u_79(p_u_84, "MagazineNew", 16), 0.1, v_u_9.sineOut)
            end
        end)
        task.delay(1.38, function()
            -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_13, (ref) v_u_72, (ref) v_u_9
            local v96
            if v_u_14 == v_u_85 then
                v96 = p_u_84.GetPart("Magazine") ~= nil
            else
                v96 = false
            end
            if v96 then
                v_u_13:Play("new", 0.16000000000000014, function(p97)
                    -- upvalues: (ref) v_u_72, (ref) p_u_84, (ref) v_u_9
                    v_u_72(p_u_84, "MagazineNew", 16 * (1 - v_u_9.quadIn(p97)), 0)
                end)
                task.delay(0.16000000000000014, function()
                    -- upvalues: (ref) v_u_14, (ref) v_u_85, (ref) p_u_84, (ref) v_u_13, (ref) v_u_72
                    local v98
                    if v_u_14 == v_u_85 then
                        v98 = p_u_84.GetPart("Magazine") ~= nil
                    else
                        v98 = false
                    end
                    if v98 then
                        local v99 = p_u_84.GetPart("Magazine")
                        if v99 then
                            v_u_13:Stop("mag")
                            v_u_72(p_u_84, "Magazine", 0, 0)
                            v99.Transparency = 0
                        end
                        v_u_13:Stop("new")
                        local v100 = p_u_84.GetPart("MagazineNew")
                        if v100 then
                            v100:Destroy()
                        end
                        p_u_84.Kick(Vector3.new(0.5, 0, 0.02))
                    end
                end)
            end
        end)
        if v87 then
            task.delay(1.8, function()
                -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_13, (ref) v_u_9, (ref) v_u_3
                local v101
                if v_u_14 == v_u_85 then
                    v101 = p_u_84.GetPart("Magazine") ~= nil
                else
                    v101 = false
                end
                if v101 then
                    v_u_13:Play("charge", 0.17999999999999994, function(p102)
                        -- upvalues: (ref) p_u_84, (ref) v_u_9, (ref) v_u_3
                        local v103 = p_u_84
                        local v104 = v_u_9.quadIn(p102)
                        v_u_3.SetJoint(v103, "ChargingHandle", "ChargeJoint", CFrame.new(0, 0, 0.46 * v_u_3.CopyScale(v103) * v104))
                    end)
                end
            end)
            task.delay(1.99, function()
                -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_15, (ref) v_u_13, (ref) v_u_9, (ref) v_u_3
                local v105
                if v_u_14 == v_u_85 then
                    v105 = p_u_84.GetPart("Magazine") ~= nil
                else
                    v105 = false
                end
                if v105 then
                    v_u_15 = false
                    v_u_13:Play("charge", 0.045, function(p106)
                        -- upvalues: (ref) p_u_84, (ref) v_u_9, (ref) v_u_3
                        local v107 = p_u_84
                        local v108 = 1 - v_u_9.quadIn(p106)
                        v_u_3.SetJoint(v107, "ChargingHandle", "ChargeJoint", CFrame.new(0, 0, 0.46 * v_u_3.CopyScale(v107) * v108))
                    end)
                    p_u_84.Kick(Vector3.new(0.9, -0.2, 0.06))
                end
            end)
        end
        task.delay(v_u_12.ReloadTime, function()
            -- upvalues: (ref) v_u_14, (copy) v_u_85, (copy) p_u_84, (ref) v_u_13, (ref) v_u_72
            if v_u_14 == v_u_85 then
                for _, v109 in { "MagazineNew", "MagazineOld" } do
                    p_u_84.ReleasePart(v109)
                    local v110 = p_u_84.GetPart(v109)
                    if not v110 then
                        continue
                    end
                    v110:Destroy()
                end
                local v111 = p_u_84.GetPart("Magazine")
                if v111 then
                    v_u_13:Stop("mag")
                    v_u_72(p_u_84, "Magazine", 0, 0)
                    v111.Transparency = 0
                end
            end
        end)
    end
end
local v113 = {
    ["Id"] = "AK",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.7,
    ["RightShoulder"] = Vector3.new(2.4, -3.6, 1.4),
    ["LeftShoulder"] = Vector3.new(-0.6, -6.2, -1.2),
    ["HandInset"] = 0.12,
    ["AimOffset"] = nil,
    ["AimFov"] = 50,
    ["Cooldown"] = nil,
    ["Automatic"] = true,
    ["BobScale"] = 1.1,
    ["SwayScale"] = 1.15,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.3, -1.65, -3.2) * CFrame.Angles(0, 0.022863813201125717, 0) * CFrame.Angles(0.020594885173533087, 0, -0.06981317007977318),
    ["AimOffset"] = CFrame.new(0, -1.03, -1.5),
    ["Cooldown"] = v_u_12.FireInterval
}
local v114 = {
    ["Idle"] = v16,
    ["Equip"] = v19,
    ["Use"] = v25,
    ["Reload"] = {
        ["Keyframes"] = v64(false)
    },
    ["ReloadEmpty"] = {
        ["Keyframes"] = v64(true)
    }
}
v113.Clips = v114
function v113.OnEquip(p_u_115) -- name: OnEquip
    -- upvalues: (ref) v_u_14, (copy) v_u_3, (ref) v_u_5, (copy) v_u_4, (copy) v_u_7, (ref) v_u_15, (copy) v_u_72, (copy) v_u_13, (copy) v_u_83, (copy) v_u_9
    local v_u_116 = v_u_14
    v_u_3.AfterDraw(p_u_115, 0, function()
        -- upvalues: (ref) v_u_14, (copy) v_u_116
        return v_u_14 == v_u_116
    end, function()
        -- upvalues: (ref) v_u_5, (ref) v_u_4
        v_u_5 = v_u_4.Timeline({
            { "AK.Equip", 0 },
            { "AK.Safety", 0.51 }
        })
    end)
    local v117, v118 = v_u_7.GetAmmo("AK")
    local v119
    if v117 == 0 then
        v119 = not v118
    else
        v119 = false
    end
    v_u_15 = v119
    task.defer(function()
        -- upvalues: (ref) v_u_72, (copy) p_u_115, (ref) v_u_3
        v_u_72(p_u_115, "Magazine", 0, 0)
        local v120 = p_u_115
        v_u_3.SetJoint(v120, "ChargingHandle", "ChargeJoint", CFrame.new(0, 0, 0.46 * v_u_3.CopyScale(v120) * 0))
        local v121 = p_u_115
        local v122 = Vector3.new(0.073, 0.278, -0.1) * v_u_3.CopyScale(v121)
        v_u_3.SetJoint(v121, "Selector", "Weld", v_u_3.About(v122, CFrame.Angles(-0, 0, 0)))
    end)
    local v_u_123 = v_u_14
    v_u_3.AfterDraw(p_u_115, 0.43, function()
        -- upvalues: (ref) v_u_14, (copy) v_u_123
        return v_u_14 == v_u_123
    end, function()
        -- upvalues: (ref) v_u_13, (ref) v_u_83, (copy) p_u_115, (ref) v_u_9
        v_u_13:Play("selector", 0.08, function(p124)
            -- upvalues: (ref) v_u_83, (ref) p_u_115, (ref) v_u_9
            v_u_83(p_u_115, v_u_9.quadOut(p124))
        end)
    end)
end
function v113.OnUse(p_u_125) -- name: OnUse
    -- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_112, (copy) v_u_3, (copy) v_u_11, (copy) v_u_13, (ref) v_u_15
    local v126, v127 = v_u_7.GetAmmo("AK")
    if v127 then
        return
    elseif v126 <= 0 then
        v_u_4.Play("AK.Dry")
        v_u_112(p_u_125)
        return
    elseif v_u_3.FireBullet(p_u_125, "AK", 1) then
        p_u_125.PlayClip("Use")
        local v128 = p_u_125.Kick
        local v129 = v_u_11:NextNumber(-1, 0.45)
        v128((Vector3.new(1.9, v129, 0.09)))
        v_u_13:Play("charge", 0.07, function(p130)
            -- upvalues: (copy) p_u_125, (ref) v_u_3
            local v131 = p_u_125
            local v132
            if p130 < 0.4 then
                v132 = p130 / 0.4 * 0.9
            else
                v132 = 0.9 * (1 - (p130 - 0.4) / 0.6)
            end
            v_u_3.SetJoint(v131, "ChargingHandle", "ChargeJoint", CFrame.new(0, 0, 0.46 * v_u_3.CopyScale(v131) * v132))
        end)
        if v_u_7.GetAmmo("AK") == 0 then
            v_u_15 = true
        end
    end
end
v113.OnReload = v_u_112
function v113.OnUnequip() -- name: OnUnequip
    -- upvalues: (ref) v_u_5, (ref) v_u_14, (copy) v_u_13, (copy) v_u_7
    v_u_5()
    v_u_14 = v_u_14 + 1
    v_u_13:Stop()
    v_u_7.CancelReload("AK")
end
return v113
