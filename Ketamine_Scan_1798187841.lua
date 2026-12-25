local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v5 = require(script.Parent.Parent.CommonClips)
local v_u_6 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v7 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_8 = require(v7:WaitForChild("CombatController"))
local v9 = require(v7:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_10 = v2.easing
local v_u_11 = math.rad
local v_u_12 = Random.new()
local v13 = v9.Revolver
local v_u_14 = v13.ReloadTime
local v15 = v1:WaitForChild("Weapons"):WaitForChild("Revolver", 5)
local v16
if v15 then
    v16 = v15:FindFirstChild("Handle")
else
    v16 = v15
end
local v17
if v16 then
    v17 = v16:FindFirstChild("CranePivot")
else
    v17 = v16
end
local v_u_18 = not v17 and Vector3.new(-0.063, 0.18, -0.772) or v17.Position
if v16 then
    v16 = v16:FindFirstChild("LeftGrip")
end
local v19 = not v16 and Vector3.new(-0.125, 0.14, -0.08) or v16.Position
local v20
if v15 then
    v20 = v15:FindFirstChild("Cylinder")
else
    v20 = v15
end
if v20 then
    v20 = v20:FindFirstChildOfClass("Weld")
end
local v21 = not v20 and Vector3.new(0, 0, 0) or v20.C0.Position
local v22 = v15
if v22 then
    v22 = v15:FindFirstChild("Speedloader")
end
if v22 then
    v22 = v22:FindFirstChildOfClass("Weld")
end
if v22 then
    local _ = v22.C0.Position
end
local v_u_23 = v_u_4.NewAnimator()
local v24 = CFrame.new(-0.3, 0.35, 0.6) * CFrame.Angles(0.17453292519943295, 0.4363323129985824, -1.0471975511965976)
local v25 = CFrame.new(-0.3, 0.5, 0.7) * CFrame.Angles(1.2217304763960306, 0.3490658503988659, -0.5235987755982988)
local v26 = CFrame.new(-0.25, 0.2, 0.6) * CFrame.Angles(-0.8726646259971648, 0.2617993877991494, -0.6108652381980153)
local v27 = v21 + Vector3.new(-0.25, -0.05, 0)
local v28 = CFrame.new((v27 - v19) * 1.85)
local v29 = v21 + Vector3.new(-0.22, 0, -0.35)
local v30 = CFrame.new((v29 - v19) * 1.85)
local v31 = v28 * CFrame.new(-0.6, -1.6, 0.8)
local v32 = v21 + Vector3.new(-0.22, 0, 0.35)
local v33 = CFrame.new((v32 - v19) * 1.85)
local v_u_34 = CFrame.new(0, 0.12, 0)
local v35 = {}
local v36 = {}
local v37 = {
    ["Time"] = 0.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = v28 * CFrame.new(0.1, 0, 0)
    },
    ["Easing"] = v_u_10.cubicOut
}
local v38 = {
    ["Time"] = 0.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = v28
    },
    ["Easing"] = v_u_10.quadOut
}
local v39 = {
    ["Time"] = 0.65,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v25,
        ["LeftHand"] = v30
    },
    ["Easing"] = v_u_10.sineInOut
}
local v40 = {
    ["Time"] = 0.8,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v25 * CFrame.new(0, -0.03, 0),
        ["LeftHand"] = v30 * CFrame.new(0, 0, 0.27565)
    },
    ["Easing"] = v_u_10.quadIn
}
local v41 = {
    ["Time"] = 1.1,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v26,
        ["LeftHand"] = v28
    },
    ["Easing"] = v_u_10.sineInOut
}
local v42 = {
    ["Time"] = 1.45,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v26,
        ["LeftHand"] = v31
    },
    ["Easing"] = v_u_10.sineInOut
}
local v43 = {
    ["Time"] = 1.75,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v26,
        ["LeftHand"] = v33
    },
    ["Easing"] = v_u_10.cubicOut
}
local v44 = {
    ["Time"] = 1.95,
    ["Pose"] = nil,
    ["Easing"] = nil
}
local v45 = {
    ["Tool"] = v26 * CFrame.new(0, -0.02, 0)
}
local v46 = v21 + Vector3.new(-0.22, 0, 0.17)
v45.LeftHand = CFrame.new((v46 - v19) * 1.85)
v44.Pose = v45
v44.Easing = v_u_10.quadIn
local v47 = {
    ["Time"] = 2.1,
    ["Pose"] = nil,
    ["Easing"] = nil
}
local v48 = {
    ["Tool"] = v26
}
local v49 = v21 + Vector3.new(-0.22, 0, 0.17)
v48.LeftHand = CFrame.new((v49 - v19) * 1.85) * CFrame.Angles(0, 0, 0.6108652381980153)
v47.Pose = v48
v47.Easing = v_u_10.quadOut
__set_list(v36, 1, {v37, v38, v39, v40, v41, v42, v43, v44, v47, {
    ["Time"] = 2.25,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v26,
        ["LeftHand"] = v31
    },
    ["Easing"] = v_u_10.sineIn
}, {
    ["Time"] = 2.5,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24 * CFrame.Angles(0, 0, 0.17453292519943295),
        ["LeftHand"] = v28
    },
    ["Easing"] = v_u_10.quadIn
}, {
    ["Time"] = v_u_14 - 0.1,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.02, 0.03)
    },
    ["Easing"] = v_u_10.cubicOut
}, {
    ["Time"] = v_u_14,
    ["Pose"] = {},
    ["Easing"] = v_u_10.sineInOut
}})
v35.Keyframes = v36
local v_u_50 = 0
local function v_u_51() end
local v_u_52 = 0
for v53, v54 in v35.Keyframes do
    if v53 > 11 then
        continue
    end
    v54.Pose.LeftShoulder = CFrame.new(-1.6, 1.4, 0)
end
local v55 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0.4, -1.8, 0.6) * CFrame.Angles(-0.6981317007977318, 0.20943951023931956, 0.3490658503988659),
                ["LeftHand"] = CFrame.new(-0.3, -0.8, 0.4)
            }
        },
        {
            ["Time"] = 0.3,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.Angles(0.03490658503988659, 0, 0)
            },
            ["Easing"] = v_u_10.cubicOut
        },
        {
            ["Time"] = 0.5,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_10.sineInOut
        }
    }
}
local v56 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.04,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.03, 0.15),
                ["Tool"] = CFrame.new(0, 0.08, 0.18) * CFrame.Angles(0.3839724354387525, 0, -0.05235987755982989)
            },
            ["Easing"] = v_u_10.quadOut
        },
        {
            ["Time"] = 0.2,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = CFrame.new(0, -0.01, 0.02) * CFrame.Angles(-0.03490658503988659, 0, 0)
            },
            ["Easing"] = v_u_10.quadInOut
        },
        {
            ["Time"] = 0.36,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_10.sineOut
        }
    }
}
local v_u_57 = { "CylinderRounds", "CylinderBullets" }
local v_u_58 = { "Speedloader", "SpeedloaderRounds", "SpeedloaderBullets" }
local function v_u_99(p_u_59) -- name: startReload
    -- upvalues: (copy) v_u_8, (ref) v_u_50, (ref) v_u_51, (copy) v_u_6, (copy) v_u_23, (copy) v_u_10, (copy) v_u_4, (copy) v_u_18, (copy) v_u_11, (copy) v_u_57, (copy) v_u_58, (copy) v_u_34, (copy) v_u_14
    if v_u_8.Reload("Revolver") then
        v_u_50 = v_u_50 + 1
        local v_u_60 = v_u_50
        v_u_51()
        v_u_51 = v_u_6.Timeline({
            { "Revolver.CylinderOpen", 0.4 },
            { "Revolver.Eject", 0.8 },
            { "Revolver.SpeedloaderIn", 1.95 },
            { "Revolver.CylinderClose", 2.5 }
        })
        p_u_59.PlayClip("Reload")
        task.delay(0.2, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (ref) v_u_23, (copy) p_u_59, (ref) v_u_10, (ref) v_u_4, (ref) v_u_18, (ref) v_u_11
            if v_u_50 == v_u_60 then
                v_u_23:Play("crane", 0.2, function(p61)
                    -- upvalues: (ref) p_u_59, (ref) v_u_10, (ref) v_u_4, (ref) v_u_18, (ref) v_u_11
                    local v62 = p_u_59
                    local v63 = v_u_10.quadOut(p61)
                    local v64 = v_u_4.CopyScale(v62)
                    v_u_4.SetJoint(v62, "Crane", "CraneJoint", v_u_4.About(v_u_18 * v64, CFrame.Angles(0, 0, (v_u_11(v63 * 90)))))
                end)
            end
        end)
        task.delay(0.65, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (ref) v_u_23, (copy) p_u_59, (ref) v_u_10, (ref) v_u_4
            if v_u_50 == v_u_60 then
                v_u_23:Play("ejector", 0.15000000000000002, function(p65)
                    -- upvalues: (ref) p_u_59, (ref) v_u_10, (ref) v_u_4
                    local v66 = p_u_59
                    local v67 = v_u_10.quadIn(p65)
                    v_u_4.SetJoint(v66, "EjectorRod", "EjectorJoint", CFrame.new(0, 0, 0.149 * v_u_4.CopyScale(v66) * v67))
                end)
            end
        end)
        task.delay(0.8, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (copy) p_u_59, (ref) v_u_4, (ref) v_u_57, (ref) v_u_23
            if v_u_50 == v_u_60 then
                local v68 = p_u_59.GetPart("CylinderRounds")
                if v68 then
                    v_u_4.DropCopy(v68, Vector3.new(0, -8, 0), Vector3.new(4, 2, 1))
                end
                local v69 = p_u_59
                for _, v70 in v_u_57 do
                    local v71 = v69.GetPart(v70)
                    if not v71 then
                        continue
                    end
                    v71.Transparency = 1
                end
                v_u_23:Play("ejector", 0.15, function(p72)
                    -- upvalues: (ref) p_u_59, (ref) v_u_4
                    local v73 = p_u_59
                    local v74 = 1 - p72
                    v_u_4.SetJoint(v73, "EjectorRod", "EjectorJoint", CFrame.new(0, 0, 0.149 * v_u_4.CopyScale(v73) * v74))
                end)
            end
        end)
        task.delay(1.45, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (copy) p_u_59, (ref) v_u_58, (ref) v_u_34
            if v_u_50 == v_u_60 then
                local v75 = p_u_59
                for _, v76 in v_u_58 do
                    local v77 = v75.GetPart(v76)
                    if not v77 then
                        continue
                    end
                    v77.Transparency = 0
                end
                p_u_59.HoldPart("Speedloader", "Left", v_u_34)
            end
        end)
        task.delay(1.95, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (copy) p_u_59, (ref) v_u_57
            if v_u_50 == v_u_60 then
                p_u_59.ReleasePart("Speedloader")
                local v78 = p_u_59
                for _, v79 in v_u_57 do
                    local v80 = v78.GetPart(v79)
                    if not v80 then
                        continue
                    end
                    v80.Transparency = 0
                end
                local v81 = p_u_59
                for _, v82 in { "SpeedloaderRounds", "SpeedloaderBullets" } do
                    local v83 = v81.GetPart(v82)
                    if not v83 then
                        continue
                    end
                    v83.Transparency = 1
                end
            end
        end)
        task.delay(2.1, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (copy) p_u_59
            if v_u_50 == v_u_60 then
                p_u_59.Kick(Vector3.new(0.2, 0, 0.01))
            end
        end)
        task.delay(2.25, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (copy) p_u_59, (ref) v_u_58
            if v_u_50 == v_u_60 then
                local v84 = p_u_59
                for _, v85 in v_u_58 do
                    local v86 = v84.GetPart(v85)
                    if not v86 then
                        continue
                    end
                    v86.Transparency = 1
                end
            end
        end)
        task.delay(2.32, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (ref) v_u_23, (copy) p_u_59, (ref) v_u_10, (ref) v_u_4, (ref) v_u_18, (ref) v_u_11
            if v_u_50 == v_u_60 then
                v_u_23:Play("crane", 0.18, function(p87)
                    -- upvalues: (ref) p_u_59, (ref) v_u_10, (ref) v_u_4, (ref) v_u_18, (ref) v_u_11
                    local v88 = p_u_59
                    local v89 = 1 - v_u_10.quadIn(p87)
                    local v90 = v_u_4.CopyScale(v88)
                    v_u_4.SetJoint(v88, "Crane", "CraneJoint", v_u_4.About(v_u_18 * v90, CFrame.Angles(0, 0, (v_u_11(v89 * 90)))))
                end)
            end
        end)
        task.delay(2.5, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (copy) p_u_59
            if v_u_50 == v_u_60 then
                p_u_59.Kick(Vector3.new(0.6, 0, 0.03))
            end
        end)
        task.delay(v_u_14, function()
            -- upvalues: (ref) v_u_50, (copy) v_u_60, (copy) p_u_59, (ref) v_u_4, (ref) v_u_18, (ref) v_u_57, (ref) v_u_58
            if v_u_50 == v_u_60 then
                local v91 = p_u_59
                local v92 = v_u_4.CopyScale(v91)
                v_u_4.SetJoint(v91, "Crane", "CraneJoint", v_u_4.About(v_u_18 * v92, CFrame.Angles(0, 0, 0)))
                local v93 = p_u_59
                for _, v94 in v_u_57 do
                    local v95 = v93.GetPart(v94)
                    if not v95 then
                        continue
                    end
                    v95.Transparency = 0
                end
                local v96 = p_u_59
                for _, v97 in v_u_58 do
                    local v98 = v96.GetPart(v97)
                    if not v98 then
                        continue
                    end
                    v98.Transparency = 1
                end
            end
        end)
    end
end
return {
    ["Id"] = "Revolver",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.85,
    ["RightShoulder"] = Vector3.new(1.7, -3.6, 2.6),
    ["LeftShoulder"] = Vector3.new(-1.5, -3.7, 2.6),
    ["HandInset"] = 0.3,
    ["AimOffset"] = nil,
    ["AimFov"] = 55,
    ["Cooldown"] = nil,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(0.8, -1.95, -3.3) * CFrame.Angles(0.024434609527920613, 0.05235987755982989, -0.017453292519943295),
    ["AimOffset"] = CFrame.new(0, -1.75, -2.6),
    ["Cooldown"] = v13.FireInterval,
    ["Clips"] = {
        ["Idle"] = v5.Idle,
        ["Equip"] = v55,
        ["Use"] = v56,
        ["Reload"] = v35
    },
    ["OnEquip"] = function(p_u_100) -- name: OnEquip
        -- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_18, (ref) v_u_52, (copy) v_u_11, (copy) v_u_58, (copy) v_u_57
        v_u_6.Play("Revolver.Equip")
        task.defer(function()
            -- upvalues: (copy) p_u_100, (ref) v_u_4, (ref) v_u_18, (ref) v_u_52, (ref) v_u_11, (ref) v_u_58, (ref) v_u_57
            local v101 = p_u_100
            local v102 = v_u_4.CopyScale(v101)
            v_u_4.SetJoint(v101, "Crane", "CraneJoint", v_u_4.About(v_u_18 * v102, CFrame.Angles(0, 0, 0)))
            local v103 = p_u_100
            local v104 = v_u_4.CopyScale(v103)
            v_u_4.SetJoint(v103, "Hammer", "HammerJoint", v_u_4.About(Vector3.new(0, 0.508, -0.257) * v104, CFrame.Angles(0, 0, 0)))
            local v105 = p_u_100
            v_u_4.SetJoint(v105, "EjectorRod", "EjectorJoint", CFrame.new(0, 0, 0.149 * v_u_4.CopyScale(v105) * 0))
            local v106 = p_u_100
            local v107 = v_u_52
            v_u_4.SetJointLocal(v106, "Cylinder", "CylinderJoint", CFrame.Angles(0, 0, (v_u_11(v107))))
            local v108 = p_u_100
            for _, v109 in v_u_58 do
                local v110 = v108.GetPart(v109)
                if not v110 then
                    continue
                end
                v110.Transparency = 1
            end
            local v111 = p_u_100
            for _, v112 in v_u_57 do
                local v113 = v111.GetPart(v112)
                if not v113 then
                    continue
                end
                v113.Transparency = 0
            end
        end)
    end,
    ["OnUse"] = function(p_u_114) -- name: OnUse
        -- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_99, (copy) v_u_4, (copy) v_u_12, (copy) v_u_3, (ref) v_u_52, (copy) v_u_23, (copy) v_u_10, (copy) v_u_11
        local v115, v116 = v_u_8.GetAmmo("Revolver")
        if v116 then
            return
        elseif v115 <= 0 then
            v_u_6.Play("Revolver.Dry")
            v_u_99(p_u_114)
            return
        elseif v_u_4.FireBullet(p_u_114, "Revolver", 1.2) then
            p_u_114.PlayClip("Use")
            local v117 = p_u_114.Kick
            local v118 = v_u_12:NextNumber(-0.8, 0.8)
            v117((Vector3.new(6, v118, 0.15)))
            v_u_3.Impulse(0.4, 0.18, 16)
            local v119 = v_u_4.CopyScale(p_u_114)
            v_u_4.SetJoint(p_u_114, "Hammer", "HammerJoint", v_u_4.About(Vector3.new(0, 0.508, -0.257) * v119, CFrame.Angles(0, 0, 0)))
            local v_u_120 = v_u_52
            v_u_52 = (v_u_52 + 60) % 360
            v_u_23:Play("cyl", 0.18, function(p121)
                -- upvalues: (copy) p_u_114, (copy) v_u_120, (ref) v_u_10, (ref) v_u_4, (ref) v_u_11
                local v122 = p_u_114
                local v123 = v_u_120 + 60 * v_u_10.quadInOut(p121)
                v_u_4.SetJointLocal(v122, "Cylinder", "CylinderJoint", CFrame.Angles(0, 0, (v_u_11(v123))))
                local v124 = p_u_114
                local v125 = p121 * 3.141592653589793
                local v126 = math.sin(v125) * 0.6
                local v127 = v_u_4.CopyScale(v124)
                v_u_4.SetJoint(v124, "Hammer", "HammerJoint", v_u_4.About(Vector3.new(0, 0.508, -0.257) * v127, CFrame.Angles(v_u_11(v126 * 40), 0, 0)))
            end)
        end
    end,
    ["OnReload"] = v_u_99,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_51, (ref) v_u_50, (copy) v_u_23, (copy) v_u_8
        v_u_51()
        v_u_50 = v_u_50 + 1
        v_u_23:Stop()
        v_u_8.CancelReload("Revolver")
    end
}
