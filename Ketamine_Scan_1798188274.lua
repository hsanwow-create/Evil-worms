local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = require(v2:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_5 = require(v2:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_6 = require(v2:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v7 = v2:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_8 = require(v7:WaitForChild("ArsenalController"))
local v9 = require(v7:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_10 = require(v7:WaitForChild("ScytheFx"))
local v_u_11 = v4.easing
local v_u_12 = math.rad
local v_u_13 = v9.ReaperScythe
local v_u_14 = v1.LocalPlayer
local v_u_15 = v_u_13.Spins * v_u_13.SpinEvery
local v_u_16 = v_u_15 + v_u_13.Cooldown
local v17 = -(Vector3.new(0.29, 0.81, -0.23)).Unit
local v18 = -(Vector3.new(0.21, -0.26, -1) - v17 * (Vector3.new(0.21, -0.26, -1)):Dot(v17)).Unit
local v_u_19 = CFrame.fromMatrix(Vector3.new(2.2, -0.55, -3.15), v18:Cross(v17), v18, v17)
local function v_u_23(p20) -- name: pose
    -- upvalues: (copy) v_u_19
    local v21 = p20 * v_u_19:Inverse()
    local v22 = v21:Inverse()
    return {
        ["Root"] = v21,
        ["RightShoulder"] = CFrame.new(v22 * Vector3.new(2.4, -4.2, 1.4) - Vector3.new(2.4, -4.2, 1.4)),
        ["LeftShoulder"] = CFrame.new(v22 * Vector3.new(-1.2, -4.8, 1.2) - Vector3.new(-1.2, -4.8, 1.2))
    }
end
local v24 = -(Vector3.new(1, -0.05, -0.2)).Unit
local v25 = -(Vector3.new(0, -0.1, -1) - v24 * (Vector3.new(0, -0.1, -1)):Dot(v24)).Unit
local v_u_26 = CFrame.fromMatrix(Vector3.new(1.1, -0.85, -2.6), v25:Cross(v24), v25, v24)
local v27 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v28 = {}
local v29 = {
    ["Time"] = 2.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.04, 0.06, 0) * CFrame.Angles(0.020943951023931952, 0.010471975511965976, -0.017453292519943295)
    },
    ["Easing"] = v_u_11.sineInOut
}
__set_list(v28, 1, {v29, {
    ["Time"] = 4.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineInOut
}})
v27.Keyframes = v28
local v30 = {}
local v31 = {}
local v32 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(1.2, -3.2, 1) * CFrame.Angles(-0.8726646259971648, 0.4363323129985824, 0.5235987755982988)
    }
}
local v33 = {
    ["Time"] = 0.45,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.15, 0) * CFrame.Angles(0.06981317007977318, 0, -0.03490658503988659)
    },
    ["Easing"] = v_u_11.cubicOut
}
__set_list(v31, 1, {v32, v33, {
    ["Time"] = 0.65,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineInOut
}})
v30.Keyframes = v31
local v34 = -(Vector3.new(1, 0, -0.15)).Unit
local v35 = -(Vector3.new(0, -0.1, -1) - v34 * (Vector3.new(0, -0.1, -1)):Dot(v34)).Unit
local v36 = CFrame.fromMatrix(Vector3.new(1.1, -0.7, -2.5), v35:Cross(v34), v35, v34)
local v37 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.16,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = v_u_23(CFrame.Angles(0, -0.9599310885968813, 0) * v36),
            ["Easing"] = v_u_11.quadOut
        },
        {
            ["Time"] = 0.30000000000000004,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = v_u_23(CFrame.Angles(0, 0.17453292519943295, 0) * v36),
            ["Easing"] = v_u_11.quadIn
        },
        {
            ["Time"] = 0.42000000000000004,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = v_u_23(CFrame.Angles(0, 0.7853981633974483, 0) * v36),
            ["Easing"] = v_u_11.quadOut
        },
        {
            ["Time"] = 0.8,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_11.sineInOut
        }
    }
}
local v_u_38 = false
local v_u_39 = false
local v_u_40 = (-1 / 0)
local v_u_41 = nil
local v_u_42 = 0
local function v_u_57() -- name: bodySpin
    -- upvalues: (copy) v_u_14, (copy) v_u_3, (copy) v_u_15, (ref) v_u_38, (copy) v_u_13
    local v43 = v_u_14.Character
    if v43 then
        v43 = v43:FindFirstChild("HumanoidRootPart")
    end
    if not (v43 and v43:IsA("BasePart")) then
        v43 = nil
    end
    local v44 = v_u_14.Character
    if v44 then
        v44 = v_u_14.Character:FindFirstChildOfClass("Humanoid")
    end
    if v43 ~= nil and v44 ~= nil then
        local v45 = v43.CFrame.LookVector
        local v46 = -v45.X
        local v47 = -v45.Z
        local v_u_48 = math.atan2(v46, v47)
        local v_u_49 = os.clock()
        v44.AutoRotate = false
        v_u_3:UnbindFromRenderStep("ReaperBodySpin")
        v_u_3:BindToRenderStep("ReaperBodySpin", Enum.RenderPriority.Camera.Value + 1, function()
            -- upvalues: (copy) v_u_49, (ref) v_u_14, (ref) v_u_15, (ref) v_u_38, (ref) v_u_3, (ref) v_u_13, (copy) v_u_48
            local v50 = os.clock() - v_u_49
            local v51 = v_u_14.Character
            if v51 then
                v51 = v51:FindFirstChild("HumanoidRootPart")
            end
            if not (v51 and v51:IsA("BasePart")) then
                v51 = nil
            end
            if v_u_15 <= v50 or (v51 == nil or not v_u_38) then
                v_u_3:UnbindFromRenderStep("ReaperBodySpin")
                local v52 = v_u_14.Character
                if v52 then
                    v52 = v_u_14.Character:FindFirstChildOfClass("Humanoid")
                end
                if v52 then
                    v52.AutoRotate = true
                end
            else
                local v53 = v50 / v_u_15
                local v54 = v_u_13.Spins * 2 * 3.141592653589793
                local v55
                if v53 < 0.1 then
                    v55 = v53 * v53 / 0.2
                else
                    v55 = v53 - 0.05
                end
                local v56 = v54 * v55 / 0.95
                v51.CFrame = CFrame.new(v51.Position) * CFrame.Angles(0, v_u_48 + v56, 0)
            end
        end)
    end
end
local function v_u_70(p_u_58) -- name: attack
    -- upvalues: (ref) v_u_39, (ref) v_u_40, (copy) v_u_16, (copy) v_u_8, (ref) v_u_42, (copy) v_u_57, (copy) v_u_10, (copy) v_u_15, (copy) v_u_13, (ref) v_u_38, (copy) v_u_14, (copy) v_u_6, (copy) v_u_5
    local v59 = os.clock()
    if v_u_39 or v59 - v_u_40 < v_u_16 then
        return
    else
        local v60 = p_u_58.GetAimRay()
        if v_u_8.Use("ReaperScythe", v60.Origin, v60.Direction.Unit, 0) ~= nil then
            v_u_40 = v59
            v_u_8.StartCooldown("ReaperScythe", v_u_16)
            v_u_39 = true
            v_u_42 = v_u_42 + 1
            local v_u_61 = v_u_42
            p_u_58.PlayClip("Spin")
            v_u_57()
            local v62 = v_u_10.Trail
            local v63 = p_u_58.GetEffectPart("BladeEdge")
            local v64
            if v63 then
                v64 = v63.Parent
            else
                v64 = nil
            end
            v62(v64, v_u_15 + 0.1)
            for v_u_65 = 1, v_u_13.Spins do
                task.delay(v_u_13.FirstHit + (v_u_65 - 1) * v_u_13.SpinEvery, function()
                    -- upvalues: (ref) v_u_38, (copy) v_u_61, (ref) v_u_42, (ref) v_u_14, (ref) v_u_10, (ref) v_u_6, (copy) v_u_65, (ref) v_u_5, (copy) p_u_58, (ref) v_u_13
                    if v_u_38 and v_u_61 == v_u_42 then
                        local v66 = v_u_14.Character
                        if v66 then
                            v66 = v66:FindFirstChild("HumanoidRootPart")
                        end
                        if not (v66 and v66:IsA("BasePart")) then
                            v66 = nil
                        end
                        if v66 then
                            v_u_10.SpinSlash(v66.Position - Vector3.new(0, 1, 0))
                        end
                        v_u_6.Play(v_u_6.Has("Hammer.Swing") and "Hammer.Swing" or "Machete.Swing", nil, 0.9, v_u_65 * 0.08 + 0.85)
                        v_u_5.Impulse(0.12, 0.08, 16)
                        local v67 = v_u_10.Trail
                        local v68 = p_u_58.GetEffectPart("BladeEdge")
                        local v69
                        if v68 then
                            v69 = v68.Parent
                        else
                            v69 = nil
                        end
                        v67(v69, (v_u_13.Spins - v_u_65 + 1) * v_u_13.SpinEvery)
                    end
                end)
            end
            task.delay(v_u_15, function()
                -- upvalues: (copy) v_u_61, (ref) v_u_42, (ref) v_u_39
                if v_u_61 == v_u_42 then
                    v_u_39 = false
                end
            end)
        end
    end
end
local function v_u_88(p_u_71) -- name: throw
    -- upvalues: (ref) v_u_39, (copy) v_u_14, (copy) v_u_13, (copy) v_u_6, (ref) v_u_42, (ref) v_u_38, (copy) v_u_8, (copy) v_u_10, (copy) v_u_5
    if not v_u_39 then
        local v72 = v_u_14:GetAttribute("ReaperSouls")
        if (typeof(v72) ~= "number" and 0 or v72) >= v_u_13.SoulsMax then
            v_u_39 = true
            v_u_42 = v_u_42 + 1
            local v_u_73 = v_u_42
            p_u_71.PlayClip("Throw")
            v_u_6.Play(v_u_6.Has("Hammer.Swing") and "Hammer.Swing" or "Machete.Swing", nil, 1, 0.7)
            task.delay(0.28, function()
                -- upvalues: (copy) v_u_73, (ref) v_u_42, (ref) v_u_39, (ref) v_u_38, (copy) p_u_71, (ref) v_u_8, (ref) v_u_14, (ref) v_u_13, (ref) v_u_10, (ref) v_u_5
                if v_u_73 == v_u_42 then
                    v_u_39 = false
                    if v_u_38 then
                        local v74 = p_u_71.GetAimRay()
                        local v75 = v74.Direction.Unit
                        local v76 = v_u_8.Use("ReaperScythe", v74.Origin, v75, 1)
                        local v77 = v_u_14.Character
                        if v77 then
                            v77 = v77:FindFirstChild("HumanoidRootPart")
                        end
                        if not (v77 and v77:IsA("BasePart")) then
                            v77 = nil
                        end
                        if v76 and v77 then
                            local v78 = v75.X
                            local v79 = v75.Z
                            local v80 = Vector3.new(v78, 0, v79)
                            local v81 = v80.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v80.Unit
                            local v82 = v77.Position + v81 * 1.5
                            local v83 = RaycastParams.new()
                            v83.FilterType = Enum.RaycastFilterType.Exclude
                            v83.FilterDescendantsInstances = { v_u_14.Character }
                            local v84 = workspace:Raycast(v82 + Vector3.new(0, 3, 0), Vector3.new(0, -14, 0), v83)
                            if v84 then
                                local v85 = v82.X
                                local v86 = v84.Position.Y + v_u_13.GhostHeight
                                local v87 = v82.Z
                                v82 = Vector3.new(v85, v86, v87)
                            end
                            v_u_10.Ghost(v_u_14.UserId .. ":" .. v76, v82, v81, v_u_13.GhostRange)
                            v_u_5.Impulse(0.3, 0.15, 14)
                            p_u_71.Kick(Vector3.new(-1.5, 0, -0.1))
                        end
                    end
                else
                    return
                end
            end)
            return
        end
    end
    v_u_6.Play("Machete.Equip", nil, 0.5, 1.4)
end
local v104 = {
    ["Id"] = "ReaperScythe",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.2,
    ["RightShoulder"] = Vector3.new(2.4, -4.2, 1.4),
    ["LeftShoulder"] = Vector3.new(-1.2, -4.8, 1.2),
    ["HandInset"] = 0.14,
    ["Cooldown"] = 0.2,
    ["BobScale"] = 1.2,
    ["SwayScale"] = 1.3,
    ["Clips"] = nil,
    ["Hints"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnAltUse"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = v_u_19,
    ["Clips"] = {
        ["Idle"] = v27,
        ["Equip"] = v30,
        ["Spin"] = (function() -- name: spinClip
            -- upvalues: (copy) v_u_13, (copy) v_u_23, (copy) v_u_26, (copy) v_u_11, (copy) v_u_12
            local v89 = {}
            local v90 = v_u_13.SpinEvery / 8
            local v91 = {
                ["Time"] = 0.06,
                ["Pose"] = nil,
                ["Easing"] = nil,
                ["Pose"] = v_u_23(CFrame.Angles(0, -0.3490658503988659, 0) * v_u_26),
                ["Easing"] = v_u_11.quadOut
            }
            table.insert(v89, v91)
            local v92 = 0.06
            for v93 = 1, v_u_13.Spins * 8 do
                local v94 = {
                    ["Time"] = v92 + v93 * v90
                }
                local v95 = v93 * 45 + -20
                v94.Pose = v_u_23(CFrame.Angles(0, v_u_12(v95), 0) * v_u_26)
                v94.Easing = v_u_11.linear
                table.insert(v89, v94)
            end
            local v96 = {
                ["Time"] = v92 + v_u_13.Spins * 8 * v90 + 0.3,
                ["Pose"] = {},
                ["Easing"] = v_u_11.sineInOut
            }
            table.insert(v89, v96)
            return {
                ["Keyframes"] = v89
            }
        end)(),
        ["Throw"] = v37
    },
    ["Hints"] = {
        {
            ["Keys"] = nil,
            ["Text"] = "Spin attack, 3 spins",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "LMB",
                ["Gamepad"] = "R2"
            }
        },
        {
            ["Keys"] = nil,
            ["Text"] = "Ghost scythe, costs 30 souls",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "RMB",
                ["Gamepad"] = "L2"
            }
        }
    },
    ["OnEquip"] = function(p_u_97) -- name: OnEquip
        -- upvalues: (ref) v_u_38, (ref) v_u_39, (copy) v_u_6, (ref) v_u_41, (copy) v_u_3, (copy) v_u_10
        v_u_38 = true
        v_u_39 = false
        v_u_6.Play(v_u_6.Has("Hammer.Equip") and "Hammer.Equip" or "Machete.Equip", nil, 1, 0.75)
        if v_u_41 then
            v_u_41:Disconnect()
        end
        v_u_41 = v_u_3.RenderStepped:Connect(function()
            -- upvalues: (ref) v_u_10, (ref) v_u_38, (copy) p_u_97
            local v98 = v_u_10.SetLocal
            local v99
            if v_u_38 then
                local v100 = p_u_97.GetEffectPart("BladeEdge")
                if v100 then
                    v99 = v100.Parent
                else
                    v99 = nil
                end
            else
                v99 = nil
            end
            v98(v99)
        end)
    end,
    ["OnUse"] = function(p101) -- name: OnUse
        -- upvalues: (copy) v_u_70
        v_u_70(p101)
    end,
    ["OnAltUse"] = function(p102) -- name: OnAltUse
        -- upvalues: (copy) v_u_88
        v_u_88(p102)
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_38, (ref) v_u_39, (ref) v_u_42, (copy) v_u_3, (copy) v_u_14, (ref) v_u_41, (copy) v_u_10
        v_u_38 = false
        v_u_39 = false
        v_u_42 = v_u_42 + 1
        v_u_3:UnbindFromRenderStep("ReaperBodySpin")
        local v103 = v_u_14.Character
        if v103 then
            v103 = v_u_14.Character:FindFirstChildOfClass("Humanoid")
        end
        if v103 then
            v103.AutoRotate = true
        end
        if v_u_41 then
            v_u_41:Disconnect()
            v_u_41 = nil
        end
        v_u_10.SetLocal(nil)
    end
}
return v104
