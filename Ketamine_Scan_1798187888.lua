local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v5 = require(script.Parent.Parent.CommonClips)
local v_u_6 = require(v1:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_7 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v8 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_9 = require(v8:WaitForChild("ArsenalController"))
local v_u_10 = require(v8:WaitForChild("ArsenalFx3"))
local v11 = require(v8:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_12 = v3.easing
local _ = math.rad
local v13 = v11.StickyPistol
local v14 = v13.ReloadTime
local v_u_15 = Color3.fromRGB(255, 70, 40)
local v_u_16 = Color3.fromRGB(70, 20, 14)
local v_u_17 = v_u_4.NewAnimator()
local v_u_18 = 0
local v_u_19 = false
local v_u_20 = nil
local v_u_21 = Random.new()
local function v_u_22() end
local function v_u_49(p23, p24) -- name: showCharges
    local v25 = "Charge" .. 1
    local v26 = p24 >= 1
    local v27 = p23.GetPart(v25)
    if v27 then
        v27.Transparency = v26 and 0 or 1
    end
    local v28 = p23.Tool:FindFirstChild(v25)
    if v28 then
        v28.Transparency = v26 and 0 or 1
    end
    local v29 = "Light" .. 1
    local v30 = p24 >= 1
    local v31 = p23.GetPart(v29)
    if v31 then
        v31.Transparency = v30 and 0 or 1
    end
    local v32 = p23.Tool:FindFirstChild(v29)
    if v32 then
        v32.Transparency = v30 and 0 or 1
    end
    local v33 = "Charge" .. 2
    local v34 = p24 >= 2
    local v35 = p23.GetPart(v33)
    if v35 then
        v35.Transparency = v34 and 0 or 1
    end
    local v36 = p23.Tool:FindFirstChild(v33)
    if v36 then
        v36.Transparency = v34 and 0 or 1
    end
    local v37 = "Light" .. 2
    local v38 = p24 >= 2
    local v39 = p23.GetPart(v37)
    if v39 then
        v39.Transparency = v38 and 0 or 1
    end
    local v40 = p23.Tool:FindFirstChild(v37)
    if v40 then
        v40.Transparency = v38 and 0 or 1
    end
    local v41 = "Charge" .. 3
    local v42 = p24 >= 3
    local v43 = p23.GetPart(v41)
    if v43 then
        v43.Transparency = v42 and 0 or 1
    end
    local v44 = p23.Tool:FindFirstChild(v41)
    if v44 then
        v44.Transparency = v42 and 0 or 1
    end
    local v45 = "Light" .. 3
    local v46 = p24 >= 3
    local v47 = p23.GetPart(v45)
    if v47 then
        v47.Transparency = v46 and 0 or 1
    end
    local v48 = p23.Tool:FindFirstChild(v45)
    if v48 then
        v48.Transparency = v46 and 0 or 1
    end
end
local v50 = {}
local v51 = {}
local v52 = {
    ["Time"] = 0.05,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.02, 0.14),
        ["Tool"] = CFrame.new(0, 0.04, 0.16) * CFrame.Angles(0.13962634015954636, 0, -0.017453292519943295)
    },
    ["Easing"] = v_u_12.quadOut
}
local v53 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.01, 0.02) * CFrame.Angles(-0.013962634015954637, 0, 0)
    },
    ["Easing"] = v_u_12.quadInOut
}
__set_list(v51, 1, {v52, v53, {
    ["Time"] = 0.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineOut
}})
v50.Keyframes = v51
local v54 = {}
local v55 = {}
local v56 = {
    ["Time"] = 0.06,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.03, 0) * CFrame.Angles(-0.026179938779914945, 0, 0.013962634015954637),
        ["LeftHand"] = CFrame.new(0, -0.04, 0)
    },
    ["Easing"] = v_u_12.quadOut
}
__set_list(v55, 1, {v56, {
    ["Time"] = 0.28,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineOut
}})
v54.Keyframes = v55
local v57 = CFrame.new(Vector3.new(-0.12200001, 1.504, 1.128))
local v58 = CFrame.new(Vector3.new(0.178, 1.5839999, 1.668))
local v59 = CFrame.new(Vector3.new(-1.2, -1.076, 1.44))
local v60 = CFrame.new(Vector3.new(-0.04, 1.7639999, 1.88)) * CFrame.Angles(0.6981317007977318, 0, 0)
local v61 = CFrame.new(-0.3, 0.12, 0.3) * CFrame.Angles(-0.06981317007977318, 0.3141592653589793, -0.3839724354387525)
local v62 = {}
local v63 = {}
local v64 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v61,
        ["LeftHand"] = v57
    },
    ["Easing"] = v_u_12.quadOut
}
local v65 = {
    ["Time"] = 0.42,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v61,
        ["LeftHand"] = v58
    },
    ["Easing"] = v_u_12.quadOut
}
local v66 = {
    ["Time"] = 0.85,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v61,
        ["LeftHand"] = v59
    },
    ["Easing"] = v_u_12.sineInOut
}
local v67 = {
    ["Time"] = 1.25,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v61,
        ["LeftHand"] = v60
    },
    ["Easing"] = v_u_12.cubicOut
}
local v68 = {
    ["Time"] = 1.45,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v61 * CFrame.new(0, -0.02, 0),
        ["LeftHand"] = v60 * CFrame.Angles(0, 0, -0.2617993877991494)
    },
    ["Easing"] = v_u_12.sineInOut
}
local v69 = {
    ["Time"] = 1.65,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v61 * CFrame.new(0, -0.05, 0),
        ["LeftHand"] = v57
    },
    ["Easing"] = v_u_12.quadIn
}
local v70 = {
    ["Time"] = 1.95,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0, 0.04) * CFrame.Angles(0.03490658503988659, 0, 0)
    },
    ["Easing"] = v_u_12.quadInOut
}
__set_list(v63, 1, {v64, v65, v66, v67, v68, v69, v70, {
    ["Time"] = v14,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineOut
}})
v62.Keyframes = v63
local function v_u_95(p_u_71) -- name: startReload
    -- upvalues: (ref) v_u_19, (copy) v_u_9, (ref) v_u_18, (ref) v_u_22, (copy) v_u_7, (copy) v_u_17, (copy) v_u_12, (copy) v_u_4
    if v_u_19 and v_u_9.Reload("StickyPistol") then
        v_u_18 = v_u_18 + 1
        local v_u_72 = v_u_18
        p_u_71.PlayClip("Reload")
        v_u_22()
        v_u_22 = v_u_7.Timeline({
            { "StickyPistol.CapOpen", 0.31999999999999995 },
            { "StickyPistol.Pour", 1.25 },
            { "StickyPistol.CapShut", 1.65 }
        })
        local function v_u_77()
            -- upvalues: (ref) v_u_17, (copy) p_u_71, (ref) v_u_12, (ref) v_u_4
            v_u_17:Play("cap", 0.19999999999999998, function(p73)
                -- upvalues: (ref) p_u_71, (ref) v_u_12, (ref) v_u_4
                local v74 = p_u_71
                local v75 = v_u_12.quadOut(p73)
                local v76 = v_u_4.CopyScale(v74)
                v_u_4.SetJoint(v74, "MagCap", "CapJoint", v_u_4.About(Vector3.new(0.139, 0.41, 0.094) * v76, CFrame.Angles(0, v75 * 1.9198621771937625, 0)))
            end)
        end
        task.delay(0.22, function()
            -- upvalues: (ref) v_u_18, (copy) v_u_72, (ref) v_u_19, (copy) v_u_77
            if v_u_18 == v_u_72 and v_u_19 then
                v_u_77()
            end
        end)
        for v_u_78 = 1, 3 do
            local v79 = v_u_78 * 0.08 + 1.25
            local function v_u_88()
                -- upvalues: (copy) p_u_71, (copy) v_u_78
                local v80 = p_u_71
                local v81 = "Charge" .. v_u_78
                local v82 = v80.GetPart(v81)
                if v82 then
                    v82.Transparency = 0
                end
                local v83 = v80.Tool:FindFirstChild(v81)
                if v83 then
                    v83.Transparency = 0
                end
                local v84 = p_u_71
                local v85 = "Light" .. v_u_78
                local v86 = v84.GetPart(v85)
                if v86 then
                    v86.Transparency = 0
                end
                local v87 = v84.Tool:FindFirstChild(v85)
                if v87 then
                    v87.Transparency = 0
                end
            end
            task.delay(v79, function()
                -- upvalues: (ref) v_u_18, (copy) v_u_72, (ref) v_u_19, (copy) v_u_88
                if v_u_18 == v_u_72 and v_u_19 then
                    v_u_88()
                end
            end)
        end
        local function v_u_93()
            -- upvalues: (ref) v_u_17, (copy) p_u_71, (ref) v_u_12, (ref) v_u_4
            v_u_17:Play("cap", 0.12, function(p89)
                -- upvalues: (ref) p_u_71, (ref) v_u_12, (ref) v_u_4
                local v90 = p_u_71
                local v91 = 1 - v_u_12.quadIn(p89)
                local v92 = v_u_4.CopyScale(v90)
                v_u_4.SetJoint(v90, "MagCap", "CapJoint", v_u_4.About(Vector3.new(0.139, 0.41, 0.094) * v92, CFrame.Angles(0, v91 * 1.9198621771937625, 0)))
            end)
        end
        task.delay(1.5299999999999998, function()
            -- upvalues: (ref) v_u_18, (copy) v_u_72, (ref) v_u_19, (copy) v_u_93
            if v_u_18 == v_u_72 and v_u_19 then
                v_u_93()
            end
        end)
        local function v_u_94()
            -- upvalues: (copy) p_u_71
            p_u_71.Kick(Vector3.new(0.5, 0, 0.02))
        end
        task.delay(1.65, function()
            -- upvalues: (ref) v_u_18, (copy) v_u_72, (ref) v_u_19, (copy) v_u_94
            if v_u_18 == v_u_72 and v_u_19 then
                v_u_94()
            end
        end)
    end
end
local v140 = {
    ["Id"] = "StickyPistol",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 2,
    ["RightShoulder"] = Vector3.new(2.3, -3.6, 1.8),
    ["LeftShoulder"] = Vector3.new(-0.4, -6, -0.8),
    ["HandInset"] = 0.12,
    ["Cooldown"] = nil,
    ["Clips"] = nil,
    ["Hints"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnAltUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.25, -1.6, -3.5) * CFrame.Angles(0, 0.02212028522875539, 0) * CFrame.Angles(0.018865018368212312, 0, -0.05235987755982989),
    ["Cooldown"] = v13.Interval,
    ["Clips"] = {
        ["Idle"] = v5.Idle,
        ["Equip"] = v5.Equip,
        ["Use"] = v50,
        ["Detonate"] = v54,
        ["Reload"] = v62
    },
    ["Hints"] = {
        {
            ["Keys"] = nil,
            ["Text"] = "Fire a sticky charge, up to 3",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "LMB",
                ["Gamepad"] = "R2"
            }
        },
        {
            ["Keys"] = nil,
            ["Text"] = "Detonate all charges",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "RMB",
                ["Gamepad"] = "L2"
            }
        }
    },
    ["OnEquip"] = function(p_u_96) -- name: OnEquip
        -- upvalues: (ref) v_u_19, (copy) v_u_7, (copy) v_u_9, (copy) v_u_4, (copy) v_u_49, (ref) v_u_20, (copy) v_u_2, (copy) v_u_15, (copy) v_u_16, (copy) v_u_95
        v_u_19 = true
        if v_u_7.Has("StickyPistol.Equip") then
            v_u_7.Play("StickyPistol.Equip")
        end
        local v_u_97, v_u_98 = v_u_9.Get("StickyPistol")
        task.defer(function()
            -- upvalues: (copy) p_u_96, (ref) v_u_4, (ref) v_u_49, (copy) v_u_98, (copy) v_u_97
            local v99 = p_u_96
            local v100 = v_u_4.CopyScale(v99)
            v_u_4.SetJoint(v99, "MagCap", "CapJoint", v_u_4.About(Vector3.new(0.139, 0.41, 0.094) * v100, CFrame.Angles(0, 0, 0)))
            local v101 = p_u_96
            local v102 = v_u_4.CopyScale(v101)
            v_u_4.SetJoint(v101, "Detonator", "DetonatorJoint", v_u_4.About(Vector3.new(0, -0.115, -0.694) * v102, CFrame.Angles(-0, 0, 0)))
            local v103 = p_u_96
            local v104 = v_u_4.CopyScale(v103)
            v_u_4.SetJoint(v103, "Trigger", "TriggerJoint", v_u_4.About(Vector3.new(0, 0.054, -0.179) * v104, CFrame.Angles(-0, 0, 0)))
            v_u_49(p_u_96, v_u_98 and 0 or v_u_97)
        end)
        if v_u_20 then
            v_u_20:Disconnect()
        end
        v_u_20 = v_u_2.RenderStepped:Connect(function()
            -- upvalues: (copy) p_u_96, (ref) v_u_15, (ref) v_u_16
            local v105 = os.clock() * 2 % 1 < 0.25
            local v106 = p_u_96.GetPart("Light" .. 1)
            if v106 then
                local v107
                if v105 then
                    v107 = v_u_15
                else
                    v107 = v_u_16
                end
                v106.Color = v107
            end
            local v108 = p_u_96.GetPart("Light" .. 2)
            if v108 then
                local v109
                if v105 then
                    v109 = v_u_15
                else
                    v109 = v_u_16
                end
                v108.Color = v109
            end
            local v110 = p_u_96.GetPart("Light" .. 3)
            if v110 then
                local v111
                if v105 then
                    v111 = v_u_15
                else
                    v111 = v_u_16
                end
                v110.Color = v111
            end
        end)
        if v_u_97 < 1 and not v_u_98 then
            task.delay(0.4, function()
                -- upvalues: (ref) v_u_95, (copy) p_u_96
                v_u_95(p_u_96)
            end)
        end
    end,
    ["OnUse"] = function(p_u_112) -- name: OnUse
        -- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_95, (copy) v_u_10, (copy) v_u_4, (copy) v_u_21, (copy) v_u_6, (copy) v_u_17, (ref) v_u_19, (copy) v_u_49
        local v113, v114 = v_u_9.Get("StickyPistol")
        if v114 then
            return
        elseif v113 < 1 then
            if v_u_7.Has("StickyPistol.Dry") then
                v_u_7.Play("StickyPistol.Dry")
            end
            v_u_95(p_u_112)
            return
        else
            local v115 = p_u_112.GetAimRay()
            local v116 = v115.Direction.Unit
            local v117 = v_u_9.Use("StickyPistol", v115.Origin, v116)
            if v117 ~= nil then
                local v118 = p_u_112.GetAttachment("Muzzle")
                local v119 = v_u_10.Launch
                local v120 = "StickyPistol"
                local v121
                if v118 then
                    v121 = v118.Position
                else
                    v121 = v115.Origin
                end
                v119(v120, v117, v121, v116)
                if v_u_7.Has("StickyPistol.Fire") then
                    v_u_7.Play("StickyPistol.Fire")
                end
                v_u_4.MuzzleFlash(p_u_112, 0.6)
                p_u_112.PlayClip("Use")
                local v122 = p_u_112.Kick
                local v123 = v_u_21:NextNumber(-0.4, 0.4)
                v122((Vector3.new(3, v123, 0.18)))
                v_u_6.Impulse(0.25, 0.12, 16)
                v_u_17:Play("trigger", 0.04, function(p124)
                    -- upvalues: (copy) p_u_112, (ref) v_u_4
                    local v125 = p_u_112
                    local v126 = v_u_4.CopyScale(v125)
                    v_u_4.SetJoint(v125, "Trigger", "TriggerJoint", v_u_4.About(Vector3.new(0, 0.054, -0.179) * v126, CFrame.Angles(p124 * -0.20943951023931956, 0, 0)))
                end)
                task.delay(0.08, function()
                    -- upvalues: (ref) v_u_19, (ref) v_u_17, (copy) p_u_112, (ref) v_u_4
                    if v_u_19 then
                        v_u_17:Play("trigger", 0.1, function(p127)
                            -- upvalues: (ref) p_u_112, (ref) v_u_4
                            local v128 = p_u_112
                            local v129 = 1 - p127
                            local v130 = v_u_4.CopyScale(v128)
                            v_u_4.SetJoint(v128, "Trigger", "TriggerJoint", v_u_4.About(Vector3.new(0, 0.054, -0.179) * v130, CFrame.Angles(v129 * -0.20943951023931956, 0, 0)))
                        end)
                    end
                end)
                local v131 = v_u_9.Get("StickyPistol")
                v_u_49(p_u_112, v131)
                if v131 < 1 then
                    task.delay(0.45, function()
                        -- upvalues: (ref) v_u_95, (copy) p_u_112
                        v_u_95(p_u_112)
                    end)
                end
            end
        end
    end,
    ["OnAltUse"] = function(p_u_132) -- name: OnAltUse
        -- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_17, (copy) v_u_4, (ref) v_u_19
        v_u_9.Trigger("StickyPistol", 1)
        if v_u_7.Has("StickyPistol.Click") then
            v_u_7.Play("StickyPistol.Click")
        end
        p_u_132.PlayClip("Detonate")
        v_u_17:Play("det", 0.05, function(p133)
            -- upvalues: (copy) p_u_132, (ref) v_u_4
            local v134 = p_u_132
            local v135 = v_u_4.CopyScale(v134)
            v_u_4.SetJoint(v134, "Detonator", "DetonatorJoint", v_u_4.About(Vector3.new(0, -0.115, -0.694) * v135, CFrame.Angles(p133 * -0.13962634015954636, 0, 0)))
        end)
        task.delay(0.12, function()
            -- upvalues: (ref) v_u_19, (ref) v_u_17, (copy) p_u_132, (ref) v_u_4
            if v_u_19 then
                v_u_17:Play("det", 0.12, function(p136)
                    -- upvalues: (ref) p_u_132, (ref) v_u_4
                    local v137 = p_u_132
                    local v138 = 1 - p136
                    local v139 = v_u_4.CopyScale(v137)
                    v_u_4.SetJoint(v137, "Detonator", "DetonatorJoint", v_u_4.About(Vector3.new(0, -0.115, -0.694) * v139, CFrame.Angles(v138 * -0.13962634015954636, 0, 0)))
                end)
            end
        end)
    end,
    ["OnReload"] = v_u_95,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_19, (ref) v_u_18, (ref) v_u_22, (copy) v_u_17, (ref) v_u_20, (copy) v_u_9
        v_u_19 = false
        v_u_18 = v_u_18 + 1
        v_u_22()
        v_u_17:Stop()
        if v_u_20 then
            v_u_20:Disconnect()
            v_u_20 = nil
        end
        v_u_9.CancelReload("StickyPistol")
    end
}
return v140
