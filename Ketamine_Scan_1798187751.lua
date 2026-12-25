local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v_u_5 = require(v1:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_6 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v7 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_8 = require(v7:WaitForChild("ArsenalController"))
local v_u_9 = require(v7:WaitForChild("CombatController"))
local v10 = require(v7:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_11 = require(v7:WaitForChild("VFX"))
local v_u_12 = v3.easing
local v_u_13 = math.rad
local v_u_14 = v10.ShockHammer
local v_u_15 = v_u_4.NewAnimator()
local v_u_16 = false
local v_u_17 = 0
local v_u_18 = false
local v_u_19 = false
local v_u_20 = nil
local v_u_21 = false
local v_u_22 = nil
local v_u_23 = nil
local v_u_24 = false
local v_u_25 = nil
local v_u_26 = nil
local v27 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v28 = {}
local v29 = {
    ["Time"] = 2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.05, 0) * CFrame.Angles(0.020943951023931952, 0, -0.013962634015954637)
    },
    ["Easing"] = v_u_12.sineInOut
}
__set_list(v28, 1, {v29, {
    ["Time"] = 4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineInOut
}})
v27.Keyframes = v28
local v30 = {}
local v31 = {}
local v32 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.8, -2.8, 0.8) * CFrame.Angles(-0.9599310885968813, 0.3490658503988659, 0.4363323129985824)
    }
}
local v33 = {
    ["Time"] = 0.42,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.12, 0) * CFrame.Angles(0.08726646259971647, 0, 0)
    },
    ["Easing"] = v_u_12.cubicOut
}
__set_list(v31, 1, {v32, v33, {
    ["Time"] = 0.6,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineInOut
}})
v30.Keyframes = v31
local v34 = {}
local v35 = {}
local v36 = {
    ["Time"] = 0.12,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.6, 0.5, 0.7) * CFrame.Angles(0, -0.17453292519943295, -0.06981317007977318),
        ["Tool"] = CFrame.Angles(0, -0.3490658503988659, 0) * CFrame.Angles(0.5235987755982988, 0, -0.13962634015954636)
    },
    ["Easing"] = v_u_12.quadOut
}
local v37 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-1.8, -1.1, -0.8) * CFrame.Angles(0, 0.4188790204786391, 0.2792526803190927),
        ["Tool"] = CFrame.Angles(0, 0.6108652381980153, 0) * CFrame.Angles(-1.2217304763960306, 0, 0.3490658503988659)
    },
    ["Easing"] = v_u_12.quadIn
}
local v38 = {
    ["Time"] = 0.36,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-2.4, -1.8, -0.3) * CFrame.Angles(0, 0.5235987755982988, 0.3490658503988659),
        ["Tool"] = CFrame.Angles(0, 0.7853981633974483, 0) * CFrame.Angles(-1.5707963267948966, 0, 0.4363323129985824)
    },
    ["Easing"] = v_u_12.quadOut
}
__set_list(v35, 1, {v36, v37, v38, {
    ["Time"] = v_u_14.Interval,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineInOut
}})
v34.Keyframes = v35
local v39 = {}
local v40 = {}
local v41 = {
    ["Time"] = 0.12,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-1.4, 0.3, 0.5) * CFrame.Angles(0, 0.24434609527920614, 0.17453292519943295),
        ["Tool"] = CFrame.Angles(0, 0.4363323129985824, 0) * CFrame.Angles(0.4363323129985824, 0, 0.20943951023931956)
    },
    ["Easing"] = v_u_12.quadOut
}
local v42 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(1.2, -1, -0.8) * CFrame.Angles(0, -0.3490658503988659, -0.20943951023931956),
        ["Tool"] = CFrame.Angles(0, -0.6108652381980153, 0) * CFrame.Angles(-1.1344640137963142, 0, -0.2617993877991494)
    },
    ["Easing"] = v_u_12.quadIn
}
local v43 = {
    ["Time"] = 0.36,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(1.6, -1.6, -0.3) * CFrame.Angles(0, -0.4537856055185257, -0.2792526803190927),
        ["Tool"] = CFrame.Angles(0, -0.6981317007977318, 0) * CFrame.Angles(-1.4835298641951802, 0, -0.3490658503988659)
    },
    ["Easing"] = v_u_12.quadOut
}
__set_list(v40, 1, {v41, v42, v43, {
    ["Time"] = v_u_14.Interval,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineInOut
}})
v39.Keyframes = v40
local v44 = {
    ["Root"] = CFrame.new(0.5, 1.4, 1.2) * CFrame.Angles(0.4363323129985824, -0.13962634015954636, -0.10471975511965978),
    ["Tool"] = CFrame.Angles(0, -0.17453292519943295, 0) * CFrame.Angles(0.7853981633974483, 0, -0.08726646259971647)
}
local v45 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.3,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = v44,
            ["Easing"] = v_u_12.quadOut
        },
        {
            ["Time"] = 600,
            ["Pose"] = nil,
            ["Pose"] = v44
        }
    }
}
local v46 = {}
local v47 = {}
local v48 = {
    ["Time"] = 0.14,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -1.8, -1) * CFrame.Angles(-0.6108652381980153, 0, 0),
        ["Tool"] = CFrame.Angles(0, 0, 0) * CFrame.Angles(-1.3962634015954636, 0, 0)
    },
    ["Easing"] = v_u_12.quadIn
}
local v49 = {
    ["Time"] = 0.24,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -1.5, -0.9) * CFrame.Angles(-0.4886921905584123, 0, 0),
        ["Tool"] = CFrame.Angles(0, 0, 0) * CFrame.Angles(-1.1344640137963142, 0, 0)
    },
    ["Easing"] = v_u_12.quadOut
}
__set_list(v47, 1, {{
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = v44
}, v48, v49, {
    ["Time"] = 0.7,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineInOut
}})
v46.Keyframes = v47
local v50 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = v44
        },
        {
            ["Time"] = 0.35,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_12.sineInOut
        }
    }
}
local function v_u_57(p_u_51) -- name: firePiston
    -- upvalues: (copy) v_u_4, (copy) v_u_15, (copy) v_u_12, (copy) v_u_11
    local v_u_52 = v_u_4.CopyScale(p_u_51)
    v_u_15:Play("piston", 0.35, function(p53)
        -- upvalues: (ref) v_u_4, (copy) p_u_51, (copy) v_u_52, (ref) v_u_12
        local v54
        if p53 < 0.15 then
            v54 = p53 / 0.15
        else
            v54 = 1 - (p53 - 0.15) / 0.85
        end
        v_u_4.SetJoint(p_u_51, "Piston", "PistonJoint", CFrame.new(Vector3.new(0, -0.28, 0) * v_u_52 * v_u_12.quadOut((math.max(v54, 0)))))
    end)
    local v55 = p_u_51.GetEffectPart("Handle")
    local v56
    if v55 then
        v56 = v55:FindFirstChild("Exhaust")
    else
        v56 = v55
    end
    if v56 and (v56:IsA("Attachment") and v_u_11.Has("HammerExhaust")) then
        v_u_11.Play("HammerExhaust", v56.WorldCFrame, {
            ["Scale"] = v_u_4.EffectScale(p_u_51),
            ["Parent"] = v55
        })
    end
end
local function v_u_61(p58) -- name: chargeFxOn
    -- upvalues: (ref) v_u_24, (ref) v_u_22, (ref) v_u_23, (copy) v_u_11, (copy) v_u_4
    v_u_24 = false
    if v_u_22 then
        v_u_22:SetEnabled(false)
        v_u_22 = nil
    end
    if v_u_23 then
        v_u_23:SetEnabled(false)
        v_u_23 = nil
    end
    local v59 = p58.GetEffectPart("Head")
    if v59 ~= nil and v_u_11.Has("HammerCharge") then
        local v60 = v_u_4.EffectScale(p58)
        v_u_22 = v_u_11.AttachOnce("HammerCharge", v59, CFrame.identity, v60)
        v_u_23 = v_u_11.AttachOnce("HammerReady", v59, CFrame.identity, v60)
        if v_u_22 then
            v_u_22:SetEnabled(true)
        end
    end
end
local function v_u_64(p62) -- name: readyUp
    -- upvalues: (ref) v_u_24, (ref) v_u_22, (ref) v_u_23, (copy) v_u_11, (copy) v_u_4, (copy) v_u_6, (ref) v_u_26, (copy) v_u_5
    v_u_24 = true
    if v_u_22 then
        v_u_22:SetEnabled(false)
    end
    if v_u_23 then
        v_u_23:SetEnabled(true)
    end
    local v63 = p62.GetEffectPart("Head")
    if v63 and v_u_11.Has("HammerReadyPop") then
        v_u_11.Play("HammerReadyPop", v63.CFrame, {
            ["Scale"] = v_u_4.EffectScale(p62),
            ["Parent"] = v63
        })
    end
    if v_u_6.Has("Void.Ready") then
        v_u_26 = v_u_6.Play("Void.Ready", nil, 0.8, 1.15)
    elseif v_u_6.Has("Pylon.Zap") then
        v_u_26 = v_u_6.Play("Pylon.Zap")
    end
    v_u_5.Impulse(0.15, 0.1, 18)
    p62.Kick(Vector3.new(0.4, 0, 0))
end
local function v_u_70(p_u_65) -- name: swing
    -- upvalues: (ref) v_u_16, (copy) v_u_6, (ref) v_u_21, (copy) v_u_8, (copy) v_u_9, (copy) v_u_14, (copy) v_u_5
    p_u_65.PlayClip(v_u_16 and "Backhand" or "Forehand")
    v_u_16 = not v_u_16
    if v_u_6.Has("Hammer.Swing") then
        v_u_6.Play("Hammer.Swing")
    else
        v_u_6.Play("Machete.Swing", nil, 1, 0.75)
    end
    task.delay(0.18, function()
        -- upvalues: (ref) v_u_21, (copy) p_u_65, (ref) v_u_8, (ref) v_u_9, (ref) v_u_14, (ref) v_u_5
        if v_u_21 then
            local v66 = p_u_65.GetAimRay()
            local v67 = v66.Origin
            local v68 = v66.Direction.Unit
            v_u_8.Use("ShockHammer", v67, v68, 0)
            local _, v69 = v_u_9.RaycastWorms(v67, v68, v_u_14.Reach, 3)
            if v69 then
                v_u_9.HitEffect(v69, v68)
                p_u_65.Kick(Vector3.new(-1.2, 0, -0.1))
                v_u_5.Impulse(0.25, 0.12, 14)
            end
        end
    end)
end
local function v_u_73(p_u_71) -- name: slam
    -- upvalues: (copy) v_u_6, (ref) v_u_21, (copy) v_u_8, (copy) v_u_57, (copy) v_u_5
    p_u_71.PlayClip("Slam")
    if v_u_6.Has("Hammer.Swing") then
        v_u_6.Play("Hammer.Swing", nil, 1.15)
    else
        v_u_6.Play("Machete.Swing", nil, 1.2, 0.6)
    end
    task.delay(0.14, function()
        -- upvalues: (ref) v_u_21, (copy) p_u_71, (ref) v_u_8, (ref) v_u_57, (ref) v_u_5
        if v_u_21 then
            local v72 = p_u_71.GetAimRay()
            v_u_8.Use("ShockHammer", v72.Origin, v72.Direction.Unit, 1)
            v_u_57(p_u_71)
            v_u_5.Impulse(1.2, 0.3, 14)
            p_u_71.Kick(Vector3.new(-2.5, 0, -0.2))
        end
    end)
end
local v112 = {
    ["Id"] = "ShockHammer",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.5,
    ["RightShoulder"] = Vector3.new(2.4, -4, 1.4),
    ["LeftShoulder"] = Vector3.new(-1.4, -4.6, 1.2),
    ["HandInset"] = 0.18,
    ["Cooldown"] = nil,
    ["Channeled"] = true,
    ["BobScale"] = 1.25,
    ["SwayScale"] = 1.3,
    ["Clips"] = nil,
    ["Hints"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnRelease"] = nil,
    ["OnCancel"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.3, -1.9, -2.6) * CFrame.Angles(0, -0.3490658503988659, 0) * CFrame.Angles(0, 0, 0.3839724354387525) * CFrame.Angles(0.9075712110370514, 0, 0),
    ["Cooldown"] = v_u_14.Interval,
    ["Clips"] = {
        ["Idle"] = v27,
        ["Equip"] = v30,
        ["Forehand"] = v34,
        ["Backhand"] = v39,
        ["Charge"] = v45,
        ["Slam"] = v46,
        ["Lower"] = v50
    },
    ["Hints"] = {
        {
            ["Keys"] = nil,
            ["Text"] = "Swing",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "LMB",
                ["Gamepad"] = "R2"
            }
        },
        {
            ["Keys"] = nil,
            ["Text"] = "Hold 1 s, let go: ground slam",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "LMB",
                ["Gamepad"] = "R2"
            }
        }
    },
    ["OnEquip"] = function(p_u_74) -- name: OnEquip
        -- upvalues: (ref) v_u_21, (ref) v_u_16, (copy) v_u_4, (copy) v_u_6
        v_u_21 = true
        v_u_16 = false
        task.defer(function()
            -- upvalues: (copy) p_u_74, (ref) v_u_21, (ref) v_u_4
            local v75 = p_u_74.Tool
            if v_u_21 and (v75 and v75.Name == "ShockHammer") then
                local v76 = p_u_74
                local v77 = v_u_4.CopyScale(v76)
                v_u_4.SetJoint(v76, "GaugeNeedle", "NeedleJoint", v_u_4.About(Vector3.new(0, 0.228, -2.241) * v77, CFrame.Angles(0, 0, -0)))
                v_u_4.SetJoint(p_u_74, "Piston", "PistonJoint", CFrame.new())
            end
        end)
        if v_u_6.Has("Hammer.Equip") then
            v_u_6.Play("Hammer.Equip")
        else
            v_u_6.Play("Machete.Equip", nil, 1, 0.7)
        end
    end,
    ["OnUse"] = function(p_u_78) -- name: OnUse
        -- upvalues: (ref) v_u_17, (ref) v_u_18, (ref) v_u_19, (ref) v_u_20, (copy) v_u_2, (copy) v_u_14, (copy) v_u_4, (copy) v_u_13, (ref) v_u_24, (copy) v_u_64, (ref) v_u_25, (copy) v_u_6, (copy) v_u_61
        v_u_17 = os.clock()
        v_u_18 = true
        v_u_19 = false
        if v_u_20 then
            v_u_20:Disconnect()
        end
        v_u_20 = v_u_2.RenderStepped:Connect(function()
            -- upvalues: (ref) v_u_18, (ref) v_u_17, (ref) v_u_19, (ref) v_u_14, (copy) p_u_78, (ref) v_u_4, (ref) v_u_13, (ref) v_u_24, (ref) v_u_64, (ref) v_u_25, (ref) v_u_6, (ref) v_u_61
            if v_u_18 then
                local v79 = os.clock() - v_u_17
                if v_u_19 then
                    local v80 = v79 - 0.22
                    local v81 = v_u_14.ChargeTime - 0.22
                    local v82 = v80 / math.max(v81, 0.1)
                    local v83 = math.clamp(v82, 0, 1)
                    local v84 = p_u_78
                    local v85
                    if v83 >= 1 then
                        local v86 = os.clock() * 40
                        v85 = math.sin(v86) * 0.015 + 1
                    else
                        v85 = v83
                    end
                    local v87 = v_u_4.CopyScale(v84)
                    v_u_4.SetJoint(v84, "GaugeNeedle", "NeedleJoint", v_u_4.About(Vector3.new(0, 0.228, -2.241) * v87, CFrame.Angles(0, 0, (v_u_13(v85 * -260)))))
                    if v83 >= 1 and not v_u_24 then
                        v_u_64(p_u_78)
                    end
                end
                if not v_u_19 and v79 >= 0.22 then
                    v_u_19 = true
                    p_u_78.PlayClip("Charge")
                    v_u_25 = v_u_6.Play(v_u_6.Has("Hammer.Charge") and "Hammer.Charge" or "Railgun.SlugIn")
                    v_u_61(p_u_78)
                end
            end
        end)
    end,
    ["OnRelease"] = function(p_u_88) -- name: OnRelease
        -- upvalues: (ref) v_u_18, (ref) v_u_17, (ref) v_u_19, (ref) v_u_20, (ref) v_u_24, (ref) v_u_22, (ref) v_u_23, (copy) v_u_6, (ref) v_u_25, (ref) v_u_26, (copy) v_u_14, (ref) v_u_21, (copy) v_u_15, (copy) v_u_12, (copy) v_u_4, (copy) v_u_13, (copy) v_u_73, (copy) v_u_70
        if v_u_18 then
            local v89 = os.clock() - v_u_17
            local v90 = v_u_19
            v_u_18 = false
            if v_u_20 then
                v_u_20:Disconnect()
                v_u_20 = nil
            end
            v_u_24 = false
            if v_u_22 then
                v_u_22:SetEnabled(false)
                v_u_22 = nil
            end
            if v_u_23 then
                v_u_23:SetEnabled(false)
                v_u_23 = nil
            end
            v_u_6.Stop(v_u_25, 0.1)
            v_u_6.Stop(v_u_26, 0.1)
            v_u_25 = nil
            v_u_26 = nil
            if v90 then
                local v91 = v89 - 0.22
                local v92 = v_u_14.ChargeTime - 0.22
                local v93 = v91 / math.max(v92, 0.1)
                local v_u_94 = math.clamp(v93, 0, 1)
                task.delay(v_u_14.ChargeTime <= v89 and 0.16 or 0, function()
                    -- upvalues: (ref) v_u_21, (copy) p_u_88, (copy) v_u_94, (ref) v_u_15, (ref) v_u_12, (ref) v_u_4, (ref) v_u_13
                    if v_u_21 then
                        local v_u_95 = p_u_88
                        local v_u_96 = v_u_94
                        v_u_15:Play("needle", 0.4, function(p97)
                            -- upvalues: (copy) v_u_95, (copy) v_u_96, (ref) v_u_12, (ref) v_u_4, (ref) v_u_13
                            local v98 = v_u_95
                            local v99 = v_u_96 * (1 - v_u_12.quadOut(p97))
                            local v100 = v_u_4.CopyScale(v98)
                            v_u_4.SetJoint(v98, "GaugeNeedle", "NeedleJoint", v_u_4.About(Vector3.new(0, 0.228, -2.241) * v100, CFrame.Angles(0, 0, (v_u_13(v99 * -260)))))
                        end)
                    end
                end)
            end
            if v_u_14.ChargeTime <= v89 then
                v_u_73(p_u_88)
                return
            elseif v90 then
                p_u_88.PlayClip("Lower")
            else
                v_u_70(p_u_88)
            end
        else
            return
        end
    end,
    ["OnCancel"] = function(p_u_101) -- name: OnCancel
        -- upvalues: (ref) v_u_18, (ref) v_u_17, (ref) v_u_19, (ref) v_u_20, (ref) v_u_24, (ref) v_u_22, (ref) v_u_23, (copy) v_u_6, (ref) v_u_25, (ref) v_u_26, (ref) v_u_21, (copy) v_u_14, (copy) v_u_15, (copy) v_u_12, (copy) v_u_4, (copy) v_u_13
        if v_u_18 then
            local v102 = os.clock() - v_u_17
            local v103 = v_u_19
            v_u_18 = false
            if v_u_20 then
                v_u_20:Disconnect()
                v_u_20 = nil
            end
            v_u_24 = false
            if v_u_22 then
                v_u_22:SetEnabled(false)
                v_u_22 = nil
            end
            if v_u_23 then
                v_u_23:SetEnabled(false)
                v_u_23 = nil
            end
            v_u_6.Stop(v_u_25, 0.1)
            v_u_6.Stop(v_u_26, 0.1)
            v_u_25 = nil
            v_u_26 = nil
            if v103 and v_u_21 then
                local v104 = v102 - 0.22
                local v105 = v_u_14.ChargeTime - 0.22
                local v106 = v104 / math.max(v105, 0.1)
                local v_u_107 = math.clamp(v106, 0, 1)
                p_u_101.PlayClip("Lower")
                v_u_15:Play("needle", 0.4, function(p108)
                    -- upvalues: (copy) p_u_101, (copy) v_u_107, (ref) v_u_12, (ref) v_u_4, (ref) v_u_13
                    local v109 = p_u_101
                    local v110 = v_u_107 * (1 - v_u_12.quadOut(p108))
                    local v111 = v_u_4.CopyScale(v109)
                    v_u_4.SetJoint(v109, "GaugeNeedle", "NeedleJoint", v_u_4.About(Vector3.new(0, 0.228, -2.241) * v111, CFrame.Angles(0, 0, (v_u_13(v110 * -260)))))
                end)
            end
        end
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_21, (ref) v_u_18, (ref) v_u_20, (ref) v_u_24, (ref) v_u_22, (ref) v_u_23, (copy) v_u_6, (ref) v_u_25, (ref) v_u_26, (copy) v_u_15
        v_u_21 = false
        v_u_18 = false
        if v_u_20 then
            v_u_20:Disconnect()
            v_u_20 = nil
        end
        v_u_24 = false
        if v_u_22 then
            v_u_22:SetEnabled(false)
            v_u_22 = nil
        end
        if v_u_23 then
            v_u_23:SetEnabled(false)
            v_u_23 = nil
        end
        v_u_6.Stop(v_u_25, 0.1)
        v_u_6.Stop(v_u_26, 0.1)
        v_u_25 = nil
        v_u_26 = nil
        v_u_15:Stop()
    end
}
return v112
