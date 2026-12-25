local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = require(v2:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_4 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_5 = require(script.Parent.Parent.WeaponKit)
local v_u_6 = require(script.Parent.Parent.MoveSpeed)
local v_u_7 = require(v2:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v8 = v2:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_9 = require(v8:WaitForChild("ArsenalController"))
local v10 = require(v8:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_11 = require(v2:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("M2Mount"))
local v_u_12 = v3.easing
local _ = math.rad
local v_u_13 = v10.M2Browning
local v_u_14 = v_u_13.TakedownTime
local v_u_15 = v_u_5.NewAnimator()
local v_u_16 = 0
local v_u_17 = false
local v_u_18 = false
local v_u_19 = nil
local v_u_20 = 1
local v_u_21 = nil
local v_u_22 = Random.new()
local v23 = v2:WaitForChild("Weapons"):WaitForChild("M2Browning", 5)
if v23 then
    v23 = v23:FindFirstChild("Handle")
end
local v24
if v23 then
    v24 = v23:FindFirstChild("CoverHinge")
else
    v24 = v23
end
local v_u_25 = not v24 and Vector3.new(-0.286, 0.37, -2.49) or v24.Position
local v26
if v23 then
    v26 = v23:FindFirstChild("LeftSpade")
else
    v26 = v23
end
local v27
if v23 then
    v27 = v23:FindFirstChild("LeftGrip")
else
    v27 = v23
end
local v_u_28
if v26 then
    v_u_28 = v26.CFrame
else
    v_u_28 = CFrame.new(-0.57, 0.05, 0)
end
local v_u_29
if v27 then
    v_u_29 = v27.CFrame
else
    v_u_29 = CFrame.new(-0.29, -0.33, -3.65)
end
if v23 then
    v23 = v23:FindFirstChild("Pintle")
end
local v_u_30
if v23 then
    v_u_30 = v23.CFrame
else
    v_u_30 = CFrame.new(-0.286, -0.034, -2.575)
end
local v_u_31 = nil
local v_u_32 = nil
local v_u_33 = 0
local v_u_34 = 0
local v_u_35 = 0
local v_u_36 = 1
local v_u_37 = nil
local function v_u_42() -- name: planted
    -- upvalues: (ref) v_u_19, (copy) v_u_11, (copy) v_u_14, (ref) v_u_20, (ref) v_u_35, (ref) v_u_36, (ref) v_u_33, (ref) v_u_34, (copy) v_u_12
    if v_u_19 then
        local v38 = v_u_11.Takedown((os.clock() - v_u_19) / v_u_14)
        local v39 = v_u_20
        return math.min(v38, v39)
    else
        local v40 = (os.clock() - v_u_35) / v_u_36
        local v41 = math.clamp(v40, 0, 1)
        return v_u_33 + (v_u_34 - v_u_33) * v_u_12.quadInOut(v41)
    end
end
local v_u_43 = nil
local v44 = {
    ["Looped"] = true,
    ["Keyframes"] = nil,
    ["Keyframes"] = {
        {
            ["Time"] = 2.6,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.06, 0.02) * CFrame.Angles(0.013962634015954637, 0.005235987755982988, -0.008726646259971648)
            },
            ["Easing"] = v_u_12.sineInOut
        },
        {
            ["Time"] = 5.2,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_12.sineInOut
        }
    }
}
local v45 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0.3, -2.2, 0.6) * CFrame.Angles(-0.4363323129985824, -0.17453292519943295, 0.20943951023931956)
            }
        },
        {
            ["Time"] = 0.6,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.15, 0.05) * CFrame.Angles(0.05235987755982989, 0, 0)
            },
            ["Easing"] = v_u_12.cubicOut
        },
        {
            ["Time"] = 0.9,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_12.sineInOut
        }
    }
}
local v46 = CFrame.new(-1.55, 0.35, -0.3) * CFrame.Angles(0, -0.04363323129985824, 0.06981317007977318)
local v47 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.5,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(-0.5, -1.4, -0.6) * CFrame.Angles(-0.20943951023931956, 0, 0)
            },
            ["Easing"] = v_u_12.quadIn
        },
        {
            ["Time"] = 1,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(-1.2, -0.6, -0.4) * CFrame.Angles(-0.06981317007977318, 0, 0.03490658503988659)
            },
            ["Easing"] = v_u_12.sineInOut
        },
        {
            ["Time"] = v_u_13.DeployTime,
            ["Pose"] = {
                ["Root"] = v46
            },
            ["Easing"] = v_u_12.quadOut
        }
    }
}
local v48 = {
    ["Looped"] = true,
    ["Keyframes"] = nil,
    ["Keyframes"] = {
        {
            ["Time"] = 2,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Root"] = v46
            }
        },
        {
            ["Time"] = 4,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Root"] = v46 * CFrame.new(0, 0.015, 0)
            }
        }
    }
}
local v49 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Root"] = v46
            }
        },
        {
            ["Time"] = v_u_14 * v_u_11.LiftEnd,
            ["Pose"] = {
                ["Root"] = v46 * CFrame.new(0, 0.25, 0.1) * CFrame.Angles(-0.06981317007977318, 0, 0)
            },
            ["Easing"] = v_u_12.quadOut
        },
        {
            ["Time"] = v_u_14 * (v_u_11.OffFrom + v_u_11.OffRange * 0.5),
            ["Pose"] = {
                ["Root"] = CFrame.new(-0.6, -1, -0.3) * CFrame.Angles(-0.17453292519943295, 0, 0)
            },
            ["Easing"] = v_u_12.quadInOut
        },
        {
            ["Time"] = v_u_14,
            ["Pose"] = {},
            ["Easing"] = v_u_12.cubicOut
        }
    }
}
local v50 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.03,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v46 * CFrame.new(0, 0.01, 0.08),
                ["Tool"] = CFrame.new(0, 0.02, 0.12) * CFrame.Angles(0.020943951023931952, 0, 0)
            },
            ["Easing"] = v_u_12.quadOut
        },
        {
            ["Time"] = 0.1,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v46
            },
            ["Easing"] = v_u_12.sineOut
        }
    }
}
local function v_u_58(p51, p52) -- name: setDeployed
    -- upvalues: (ref) v_u_17, (copy) v_u_5, (copy) v_u_28, (copy) v_u_29, (copy) v_u_6
    v_u_17 = p52
    p51.Tool:SetAttribute("Deployed", p52)
    local v53 = p51.GetPart("Tripod")
    if v53 then
        v53.Transparency = 1
    end
    local v54 = p51.GetPart("TraverseElevation")
    if v54 then
        v54.Transparency = 1
    end
    local v55 = p51.GetPart("Handle")
    if v55 then
        v55 = v55:FindFirstChild("LeftGrip")
    end
    if v55 then
        local v56 = v_u_5.CopyScale(p51)
        local v57
        if p52 then
            v57 = v_u_28
        else
            v57 = v_u_29
        end
        v55.CFrame = CFrame.new(v57.Position * v56)
    end
    if p52 then
        v_u_6.Set("M2Browning", 0)
        p51.PlayClip("Set")
    else
        v_u_6.Set("M2Browning", 0.6)
    end
end
local function v_u_73(p_u_59) -- name: startTakedown
    -- upvalues: (ref) v_u_19, (ref) v_u_20, (copy) v_u_42, (ref) v_u_16, (ref) v_u_18, (copy) v_u_9, (copy) v_u_14, (copy) v_u_11, (copy) v_u_5, (copy) v_u_29, (ref) v_u_33, (ref) v_u_34, (ref) v_u_37, (ref) v_u_17, (copy) v_u_6, (ref) v_u_43, (ref) v_u_21, (copy) v_u_1
    if not v_u_19 then
        v_u_20 = v_u_42()
        v_u_16 = v_u_16 + 1
        v_u_18 = false
        v_u_19 = os.clock()
        v_u_9.Deploy(false)
        p_u_59.PlayClip("Takedown")
        local v_u_60 = v_u_16
        task.delay(v_u_14 * (v_u_11.OffFrom + v_u_11.OffRange * 0.5), function()
            -- upvalues: (ref) v_u_16, (copy) v_u_60, (copy) p_u_59, (ref) v_u_5, (ref) v_u_29
            if v_u_16 == v_u_60 then
                local v61 = p_u_59
                local v62 = v61.GetPart("Handle")
                if v62 then
                    v62 = v62:FindFirstChild("LeftGrip")
                end
                if v62 then
                    local v63 = v_u_5.CopyScale(v61)
                    local v64 = v_u_29
                    v62.CFrame = CFrame.new(v64.Position * v63)
                end
            end
        end)
        task.delay(v_u_14, function()
            -- upvalues: (ref) v_u_16, (copy) v_u_60, (ref) v_u_19, (ref) v_u_33, (ref) v_u_34, (ref) v_u_37, (copy) p_u_59, (ref) v_u_17, (ref) v_u_5, (ref) v_u_29, (ref) v_u_6, (ref) v_u_43, (ref) v_u_21, (ref) v_u_1
            if v_u_16 == v_u_60 then
                v_u_19 = nil
                v_u_33 = 0
                v_u_34 = 0
                v_u_37 = nil
                local v65 = p_u_59
                v_u_17 = false
                v65.Tool:SetAttribute("Deployed", false)
                local v66 = v65.GetPart("Tripod")
                if v66 then
                    v66.Transparency = 1
                end
                local v67 = v65.GetPart("TraverseElevation")
                if v67 then
                    v67.Transparency = 1
                end
                local v68 = v65.GetPart("Handle")
                if v68 then
                    v68 = v68:FindFirstChild("LeftGrip")
                end
                if v68 then
                    local v69 = v_u_5.CopyScale(v65)
                    local v70 = v_u_29
                    v68.CFrame = CFrame.new(v70.Position * v69)
                end
                v_u_6.Set("M2Browning", 0.6)
                if v_u_43 then
                    v_u_43:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                    v_u_43 = nil
                end
                p_u_59.PlayClip("Idle")
                local v71 = v_u_21
                v_u_21 = nil
                local v72 = p_u_59.Tool.Parent
                if v72 then
                    v72 = v72:FindFirstChildOfClass("Humanoid")
                end
                if v71 and (v72 and v72.Health > 0) then
                    if v71.Target == nil then
                        v72:UnequipTools()
                        return
                    end
                    if v71.Target.Parent == v_u_1.LocalPlayer:FindFirstChildOfClass("Backpack") then
                        v72:EquipTool(v71.Target)
                    end
                end
            end
        end)
    end
end
return {
    ["Hints"] = nil,
    ["Id"] = "M2Browning",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.25,
    ["RightShoulder"] = Vector3.new(3.8, -5.6, -0.5),
    ["LeftShoulder"] = Vector3.new(0.8, -5.6, -1.2),
    ["HandInset"] = 0.3,
    ["Cooldown"] = nil,
    ["Automatic"] = true,
    ["BobScale"] = 1.5,
    ["SwayScale"] = 1.5,
    ["Clips"] = nil,
    ["PreFrame"] = nil,
    ["PlaceTool"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnSwitchRequested"] = nil,
    ["OnUnequip"] = nil,
    ["Hints"] = {
        {
            ["Keys"] = nil,
            ["Text"] = "Set it up, then fire",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "LMB",
                ["Gamepad"] = "R2"
            }
        },
        {
            ["Keys"] = nil,
            ["Text"] = "Pack it up",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "R",
                ["Gamepad"] = "X"
            }
        }
    },
    ["HoldOffset"] = CFrame.new(3, -1.9, -4.4) * CFrame.Angles(0, 0.05235987755982989, 0) * CFrame.Angles(0.041887902047863905, 0, -0.05235987755982989),
    ["Cooldown"] = v_u_13.FireInterval,
    ["Clips"] = {
        ["Idle"] = v44,
        ["Equip"] = v45,
        ["Use"] = v50,
        ["Deploy"] = v47,
        ["Set"] = v48,
        ["Takedown"] = v49
    },
    ["PreFrame"] = function(p74) -- name: PreFrame
        -- upvalues: (copy) v_u_42, (ref) v_u_32, (ref) v_u_37, (ref) v_u_34, (ref) v_u_17, (ref) v_u_18, (ref) v_u_19, (ref) v_u_33, (ref) v_u_35, (ref) v_u_36, (copy) v_u_5, (copy) v_u_29, (copy) v_u_6, (ref) v_u_43, (copy) v_u_11, (ref) v_u_31
        local v75 = v_u_42()
        local v76
        if v75 > 0 then
            local v77 = v_u_32
            if v77 then
                v77 = v_u_32.Tool:GetAttribute("Pintle")
            end
            if typeof(v77) == "CFrame" then
                v_u_37 = v77
            end
            v76 = v_u_37
        else
            v76 = nil
        end
        if v76 == nil or v_u_32 == nil then
            return
        end
        if v_u_34 >= 1 and (v_u_17 and (not v_u_18 and (v_u_19 == nil and v_u_32.Tool:GetAttribute("Pintle") == nil))) then
            local v78 = v_u_42()
            local v79 = os.clock()
            v_u_33 = v78
            v_u_34 = 0
            v_u_35 = v79
            v_u_36 = 0.45
            local v80 = v_u_32
            v_u_17 = false
            v80.Tool:SetAttribute("Deployed", false)
            local v81 = v80.GetPart("Tripod")
            if v81 then
                v81.Transparency = 1
            end
            local v82 = v80.GetPart("TraverseElevation")
            if v82 then
                v82.Transparency = 1
            end
            local v83 = v80.GetPart("Handle")
            if v83 then
                v83 = v83:FindFirstChild("LeftGrip")
            end
            if v83 then
                local v84 = v_u_5.CopyScale(v80)
                local v85 = v_u_29
                v83.CFrame = CFrame.new(v85.Position * v84)
            end
            v_u_6.Set("M2Browning", 0.6)
            if v_u_43 then
                v_u_43:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                v_u_43 = nil
            end
            v_u_32.PlayClip("Idle")
            return
        end
        local v86 = v_u_32
        if v86 then
            v86 = v_u_32.Tool:GetAttribute("PintleHeight")
        end
        if typeof(v86) ~= "number" then
            v86 = nil
        end
        local v87 = p74.CFrame
        local _, v88, v89 = v_u_11.Aim(v76, v87.LookVector, v86)
        local v90 = v87.LookVector.Y
        local v91 = math.clamp(v90, -1, 1)
        local v92 = math.asin(v91)
        local v93 = v76:VectorToObjectSpace(v87.LookVector * math.cos(v92) - v87.UpVector * math.sin(v92))
        local v94 = -v93.X
        local v95 = -v93.Z
        local v96 = math.atan2(v94, v95)
        local v97 = -v_u_11.Traverse
        local v98 = v_u_11.Traverse
        local v99 = math.clamp(v96, v97, v98)
        local v100 = v96 - v99
        local v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117
        if math.abs(v100) > 0.00001 then
            v101 = v76.Rotation * CFrame.Angles(0, v99, 0) * CFrame.Angles(v88, 0, 0)
            if v75 < 1 then
                v101 = v87.Rotation:Lerp(v101, v75)
            end
            v102 = p74.Focus.Position
            p74.CFrame = CFrame.new(v102) * v101 * CFrame.new(0, 0, (v87.Position - v102).Magnitude)
            v99, v88 = v_u_11.Aim(v76, p74.CFrame.LookVector, v86)
            v103 = v_u_32.Tool.Parent
            if v103 then
                v103 = v103:FindFirstChild("HumanoidRootPart")
            end
            if v103 ~= nil and v_u_32.IsFirstPerson() then
                v104 = p74.CFrame.Y
                if v_u_31 then
                    v105 = v103.Position.Y + v_u_31
                    v106 = math.min(v104, v105)
                else
                    v106 = v104
                end
                v107 = -v88
                v108 = math.max(v107, 0)
                v109 = math.sin(v108) * v_u_11.Ahead
                v110 = math.min(v109, 1.25)
                v111 = math.max(v88, 0)
                v112 = v110 - math.sin(v111) * v_u_11.GripBack * v_u_11.DuckShare
                v113 = v_u_11.Gunner(v76, v99, v103.Position).Position - v103.Position
                v114 = v113.X
                v115 = v106 + v112 - v104
                v116 = v113.Z
                v117 = Vector3.new(v114, v115, v116) * v75
                p74.CFrame = p74.CFrame + v117
                p74.Focus = p74.Focus + v117
            end
        else
            local v118 = v89 - v88
            if math.abs(v118) > 0.00001 then
                v101 = v76.Rotation * CFrame.Angles(0, v99, 0) * CFrame.Angles(v88, 0, 0)
                if v75 < 1 then
                    v101 = v87.Rotation:Lerp(v101, v75)
                end
                v102 = p74.Focus.Position
                p74.CFrame = CFrame.new(v102) * v101 * CFrame.new(0, 0, (v87.Position - v102).Magnitude)
                v99, v88 = v_u_11.Aim(v76, p74.CFrame.LookVector, v86)
                v103 = v_u_32.Tool.Parent
                if v103 then
                    v103 = v103:FindFirstChild("HumanoidRootPart")
                end
                if v103 ~= nil and v_u_32.IsFirstPerson() then
                    v104 = p74.CFrame.Y
                    if v_u_31 then
                        v105 = v103.Position.Y + v_u_31
                        v106 = math.min(v104, v105)
                    else
                        v106 = v104
                    end
                    v107 = -v88
                    v108 = math.max(v107, 0)
                    v109 = math.sin(v108) * v_u_11.Ahead
                    v110 = math.min(v109, 1.25)
                    v111 = math.max(v88, 0)
                    v112 = v110 - math.sin(v111) * v_u_11.GripBack * v_u_11.DuckShare
                    v113 = v_u_11.Gunner(v76, v99, v103.Position).Position - v103.Position
                    v114 = v113.X
                    v115 = v106 + v112 - v104
                    v116 = v113.Z
                    v117 = Vector3.new(v114, v115, v116) * v75
                    p74.CFrame = p74.CFrame + v117
                    p74.Focus = p74.Focus + v117
                end
            else
                v103 = v_u_32.Tool.Parent
                if v103 then
                    v103 = v103:FindFirstChild("HumanoidRootPart")
                end
                if v103 ~= nil and v_u_32.IsFirstPerson() then
                    v104 = p74.CFrame.Y
                    if v_u_31 then
                        v105 = v103.Position.Y + v_u_31
                        v106 = math.min(v104, v105)
                    else
                        v106 = v104
                    end
                    v107 = -v88
                    v108 = math.max(v107, 0)
                    v109 = math.sin(v108) * v_u_11.Ahead
                    v110 = math.min(v109, 1.25)
                    v111 = math.max(v88, 0)
                    v112 = v110 - math.sin(v111) * v_u_11.GripBack * v_u_11.DuckShare
                    v113 = v_u_11.Gunner(v76, v99, v103.Position).Position - v103.Position
                    v114 = v113.X
                    v115 = v106 + v112 - v104
                    v116 = v113.Z
                    v117 = Vector3.new(v114, v115, v116) * v75
                    p74.CFrame = p74.CFrame + v117
                    p74.Focus = p74.Focus + v117
                end
            end
        end
    end,
    ["PlaceTool"] = function(p119, p120, p121) -- name: PlaceTool
        -- upvalues: (copy) v_u_42, (ref) v_u_32, (ref) v_u_37, (copy) v_u_11, (copy) v_u_30, (ref) v_u_19, (copy) v_u_14, (copy) v_u_5
        local v122 = v_u_42()
        local v123
        if v122 > 0 then
            local v124 = v_u_32
            if v124 then
                v124 = v_u_32.Tool:GetAttribute("Pintle")
            end
            if typeof(v124) == "CFrame" then
                v_u_37 = v124
            end
            v123 = v_u_37
        else
            v123 = nil
        end
        if v123 == nil or v_u_32 == nil then
            return nil
        else
            local v125 = v_u_11.Aim
            local v126 = p119.LookVector
            local v127 = v_u_32
            if v127 then
                v127 = v_u_32.Tool:GetAttribute("PintleHeight")
            end
            if typeof(v127) ~= "number" then
                v127 = nil
            end
            local v128, v129 = v125(v123, v126, v127)
            local v130 = v_u_11.Handle(v123, v128, v129, v_u_30)
            if v_u_19 then
                local _, v131 = v_u_11.Takedown((os.clock() - v_u_19) / v_u_14)
                v130 = v130 + Vector3.new(0, v131, 0)
            end
            local v132 = p119.Position
            local v133 = CFrame.new(v132 + (v130.Position - v132) * v_u_5.CopyScale(v_u_32)) * v130.Rotation * p121
            if v122 >= 1 then
                return v133
            else
                return p120:Lerp(v133, v122)
            end
        end
    end,
    ["OnEquip"] = function(p_u_134) -- name: OnEquip
        -- upvalues: (copy) v_u_7, (ref) v_u_32, (ref) v_u_33, (ref) v_u_34, (ref) v_u_37, (ref) v_u_19, (ref) v_u_21, (ref) v_u_31, (copy) v_u_11, (ref) v_u_18, (ref) v_u_16, (ref) v_u_17, (copy) v_u_5, (copy) v_u_29, (copy) v_u_6, (copy) v_u_25
        v_u_7.Play("M2Browning.Equip")
        v_u_32 = p_u_134
        v_u_33 = 0
        v_u_34 = 0
        v_u_37 = nil
        v_u_19 = nil
        v_u_21 = nil
        local v135 = p_u_134.Tool.Parent
        local v136
        if v135 and v135:IsA("Model") then
            v136 = v_u_11.EyeAboveRoot(v135)
        else
            v136 = nil
        end
        v_u_31 = v136
        v_u_18 = false
        local v_u_137 = v_u_16
        task.defer(function()
            -- upvalues: (ref) v_u_16, (copy) v_u_137, (copy) p_u_134, (ref) v_u_17, (ref) v_u_5, (ref) v_u_29, (ref) v_u_6, (ref) v_u_25
            if v_u_16 == v_u_137 then
                local v138 = p_u_134
                v_u_17 = false
                v138.Tool:SetAttribute("Deployed", false)
                local v139 = v138.GetPart("Tripod")
                if v139 then
                    v139.Transparency = 1
                end
                local v140 = v138.GetPart("TraverseElevation")
                if v140 then
                    v140.Transparency = 1
                end
                local v141 = v138.GetPart("Handle")
                if v141 then
                    v141 = v141:FindFirstChild("LeftGrip")
                end
                if v141 then
                    local v142 = v_u_5.CopyScale(v138)
                    local v143 = v_u_29
                    v141.CFrame = CFrame.new(v143.Position * v142)
                end
                v_u_6.Set("M2Browning", 0.6)
                local v144 = p_u_134
                local v145 = v_u_5.CopyScale(v144)
                v_u_5.SetJoint(v144, "FeedCover", "CoverJoint", v_u_5.About(v_u_25 * v145, CFrame.Angles(-0, 0, 0)))
                local v146 = p_u_134
                v_u_5.SetJoint(v146, "ChargingHandle", "ChargeJoint", CFrame.new(Vector3.new(0, 0, 0.55) * v_u_5.CopyScale(v146) * 0))
            end
        end)
    end,
    ["OnUse"] = function(p_u_147) -- name: OnUse
        -- upvalues: (ref) v_u_18, (ref) v_u_19, (ref) v_u_17, (copy) v_u_9, (copy) v_u_6, (ref) v_u_37, (ref) v_u_32, (ref) v_u_43, (copy) v_u_13, (ref) v_u_33, (ref) v_u_34, (ref) v_u_35, (ref) v_u_36, (copy) v_u_42, (ref) v_u_16, (copy) v_u_5, (copy) v_u_29, (copy) v_u_58, (copy) v_u_22, (copy) v_u_4, (copy) v_u_15
        if v_u_18 or v_u_19 then
            return
        elseif v_u_17 then
            if v_u_5.FireBullet(p_u_147, "M2Browning", 1.6) then
                p_u_147.PlayClip("Use")
                local v148 = p_u_147.Kick
                local v149 = v_u_22:NextNumber(-0.5, 0.5)
                v148((Vector3.new(1.1, v149, 0.06)))
                v_u_4.Impulse(0.2, 0.15, 16)
                v_u_15:Play("bolt", 0.1, function(p150)
                    -- upvalues: (copy) p_u_147, (ref) v_u_5
                    local v151 = p_u_147
                    local v152
                    if p150 < 0.4 then
                        v152 = p150 / 0.4 * 0.25
                    else
                        v152 = 0.25 * (1 - (p150 - 0.4) / 0.6)
                    end
                    v_u_5.SetJoint(v151, "ChargingHandle", "ChargeJoint", CFrame.new(Vector3.new(0, 0, 0.55) * v_u_5.CopyScale(v151) * v152))
                end)
            end
        else
            v_u_18 = true
            v_u_9.Deploy(true)
            p_u_147.PlayClip("Deploy")
            v_u_6.Set("M2Browning", 0)
            v_u_37 = nil
            local v153 = v_u_32
            if v153 then
                v153 = v_u_32.Tool.Parent
            end
            if v153 then
                v153 = v153:FindFirstChildOfClass("Humanoid")
            end
            if v153 then
                v153:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
                v_u_43 = v153
            end
            local v154 = v_u_13.DeployTime
            local v155 = v_u_42()
            local v156 = os.clock()
            v_u_33 = v155
            v_u_34 = 1
            v_u_35 = v156
            v_u_36 = v154
            local v_u_157 = v_u_16
            task.delay(v_u_13.DeployTime, function()
                -- upvalues: (ref) v_u_16, (copy) v_u_157, (copy) p_u_147, (ref) v_u_18, (ref) v_u_33, (ref) v_u_34, (ref) v_u_35, (ref) v_u_36, (ref) v_u_42, (ref) v_u_17, (ref) v_u_5, (ref) v_u_29, (ref) v_u_6, (ref) v_u_43, (ref) v_u_58
                if v_u_16 == v_u_157 then
                    local v158 = 0
                    if p_u_147.Tool:GetAttribute("Pintle") == nil and v158 < 1.5 then
                        v158 = v158 + task.wait(0.1)
                        if v_u_16 == v_u_157 then
                            continue
                        end
                        return
                    else
                        v_u_18 = false
                        if p_u_147.Tool:GetAttribute("Pintle") == nil then
                            local v159 = v_u_42()
                            local v160 = os.clock()
                            v_u_33 = v159
                            v_u_34 = 0
                            v_u_35 = v160
                            v_u_36 = 0.3
                            local v161 = p_u_147
                            v_u_17 = false
                            v161.Tool:SetAttribute("Deployed", false)
                            local v162 = v161.GetPart("Tripod")
                            if v162 then
                                v162.Transparency = 1
                            end
                            local v163 = v161.GetPart("TraverseElevation")
                            if v163 then
                                v163.Transparency = 1
                            end
                            local v164 = v161.GetPart("Handle")
                            if v164 then
                                v164 = v164:FindFirstChild("LeftGrip")
                            end
                            if v164 then
                                local v165 = v_u_5.CopyScale(v161)
                                local v166 = v_u_29
                                v164.CFrame = CFrame.new(v166.Position * v165)
                            end
                            v_u_6.Set("M2Browning", 0.6)
                            if v_u_43 then
                                v_u_43:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                                v_u_43 = nil
                            end
                            p_u_147.PlayClip("Idle")
                        else
                            v_u_58(p_u_147, true)
                        end
                    end
                else
                    return
                end
            end)
            return
        end
    end,
    ["OnReload"] = function(p167) -- name: OnReload
        -- upvalues: (ref) v_u_17, (ref) v_u_18, (ref) v_u_19, (copy) v_u_73
        if v_u_17 and not (v_u_18 or v_u_19) then
            v_u_73(p167)
        end
    end,
    ["OnSwitchRequested"] = function(p168, p169) -- name: OnSwitchRequested
        -- upvalues: (ref) v_u_17, (ref) v_u_18, (ref) v_u_19, (ref) v_u_21, (copy) v_u_73
        if not v_u_17 and (not v_u_18 and v_u_19 == nil) then
            return true
        end
        v_u_21 = {
            ["Target"] = p169
        }
        v_u_73(p168)
        return false
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_16, (copy) v_u_15, (ref) v_u_17, (ref) v_u_18, (ref) v_u_19, (ref) v_u_21, (ref) v_u_33, (ref) v_u_34, (ref) v_u_37, (ref) v_u_43, (copy) v_u_6
        v_u_16 = v_u_16 + 1
        v_u_15:Stop()
        v_u_17 = false
        v_u_18 = false
        v_u_19 = nil
        v_u_21 = nil
        v_u_33 = 0
        v_u_34 = 0
        v_u_37 = nil
        if v_u_43 then
            v_u_43:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
            v_u_43 = nil
        end
        v_u_6.Clear("M2Browning")
    end
}
