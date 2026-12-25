local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("Debris")
local v4 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
local v5 = require(script.Parent.Parent.CommonClips)
require(script.Parent.Parent.ToolTypes)
local v_u_6 = require(script.Parent.Parent.WeaponKit)
local v_u_7 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local function v_u_8() end
local v9 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_10 = require(v9:WaitForChild("CombatController"))
local v11 = require(v9:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_12 = v4.easing
local _ = math.rad
local v_u_13 = Random.new()
local v_u_14 = v11.Glock
local v15 = {}
local v16 = {}
local v17 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.6, -2.4, 0.9) * CFrame.Angles(-1.2217304763960306, 0.17453292519943295, 0.5235987755982988),
        ["LeftHand"] = CFrame.new(-0.6, -1.4, 0.8)
    }
}
local v18 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.1, -0.25, 0.15) * CFrame.Angles(-0.20943951023931956, 0.03490658503988659, 0.10471975511965978),
        ["LeftHand"] = CFrame.new(-0.3, -0.5, 0.3)
    },
    ["Easing"] = v_u_12.cubicOut
}
local v19 = {
    ["Time"] = 0.36,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.Angles(0.04363323129985824, 0, 0)
    },
    ["Easing"] = v_u_12.sineInOut
}
__set_list(v16, 1, {v17, v18, v19, {
    ["Time"] = 0.55,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineInOut
}})
v15.Keyframes = v16
local v20 = {}
local v21 = {}
local v22 = {
    ["Time"] = 0.03,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0, 0.05),
        ["Tool"] = CFrame.new(0, 0.04, 0.22) * CFrame.Angles(0.17453292519943295, 0, -0.026179938779914945)
    },
    ["Easing"] = v_u_12.quadOut
}
local v23 = {
    ["Time"] = 0.11,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.01, 0.03) * CFrame.Angles(-0.026179938779914945, 0, 0.006981317007977318)
    },
    ["Easing"] = v_u_12.quadInOut
}
__set_list(v21, 1, {v22, v23, {
    ["Time"] = 0.24,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineInOut
}})
v20.Keyframes = v21
local v_u_24 = CFrame.new(-0.5, 0.35, 0.35) * CFrame.Angles(0.24434609527920614, -0.3490658503988659, -0.6108652381980153)
local function v36(p25) -- name: reloadKeyframes
    -- upvalues: (copy) v_u_24, (copy) v_u_12, (copy) v_u_14
    local v26 = {}
    local v27 = {
        ["Time"] = 0.18,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_24,
            ["LeftHand"] = CFrame.new(-0.25, -0.6, 0.15)
        },
        ["Easing"] = v_u_12.cubicOut
    }
    local v28 = {
        ["Time"] = 0.24,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_24 * CFrame.Angles(0.03490658503988659, 0, 0),
            ["LeftHand"] = CFrame.new(-0.3, -0.8, 0.2)
        },
        ["Easing"] = v_u_12.quadOut
    }
    local v29 = {
        ["Time"] = 0.55,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_24,
            ["LeftHand"] = CFrame.new(0, -2.25, 0.7)
        },
        ["Easing"] = v_u_12.sineInOut
    }
    local v30 = {
        ["Time"] = 0.82,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_24,
            ["LeftHand"] = CFrame.new(0, -1.3, 0.25)
        },
        ["Easing"] = v_u_12.sineInOut
    }
    local v31 = {
        ["Time"] = 0.9,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_24 * CFrame.new(0, 0.1, 0) * CFrame.Angles(0.08726646259971647, 0, 0),
            ["LeftHand"] = CFrame.new(0, -0.4, 0.05)
        },
        ["Easing"] = v_u_12.quadOut
    }
    local v32 = {
        ["Time"] = 1.05,
        ["Pose"] = nil,
        ["Easing"] = nil,
        ["Pose"] = {
            ["Tool"] = v_u_24
        },
        ["Easing"] = v_u_12.sineInOut
    }
    __set_list(v26, 1, {v27, v28, v29, v30, v31, v32})
    if p25 then
        local v33 = {
            ["Time"] = 1.13,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = v_u_24 * CFrame.Angles(-0.06981317007977318, 0, 0),
                ["LeftHand"] = CFrame.new(0.05, 0.42, 0.25)
            },
            ["Easing"] = v_u_12.sineInOut
        }
        table.insert(v26, v33)
        local v34 = {
            ["Time"] = 1.2,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = v_u_24 * CFrame.new(0, 0, -0.06),
                ["LeftHand"] = CFrame.new(0.05, 0.47, 0.7)
            },
            ["Easing"] = v_u_12.quadIn
        }
        table.insert(v26, v34)
    end
    local v35 = {
        ["Time"] = v_u_14.ReloadTime,
        ["Pose"] = {},
        ["Easing"] = v_u_12.cubicInOut
    }
    table.insert(v26, v35)
    return v26
end
local v37 = {
    ["Keyframes"] = v36(false)
}
local v38 = {
    ["Keyframes"] = v36(true)
}
local v_u_39 = {}
local v_u_40 = false
local v_u_41 = 0
local function v_u_50(p_u_42, p_u_43, p_u_44) -- name: animate
    -- upvalues: (copy) v_u_39, (copy) v_u_2
    local v45 = v_u_39[p_u_42]
    if v45 then
        v45:Disconnect()
    end
    local v_u_46 = os.clock()
    local v_u_47 = nil
    v_u_47 = v_u_2.RenderStepped:Connect(function()
        -- upvalues: (copy) v_u_46, (copy) p_u_43, (copy) p_u_44, (ref) v_u_47, (ref) v_u_39, (copy) p_u_42
        local v48 = (os.clock() - v_u_46) / p_u_43
        local v49 = math.clamp(v48, 0, 1)
        p_u_44(v49)
        if v49 >= 1 then
            v_u_47:Disconnect()
            if v_u_39[p_u_42] == v_u_47 then
                v_u_39[p_u_42] = nil
            end
        end
    end)
    v_u_39[p_u_42] = v_u_47
    p_u_44(0)
end
local function v_u_57(p51, p52, p53) -- name: joint
    local v54 = p51.GetPart(p52)
    local v55
    if v54 then
        v55 = v54:FindFirstChild(p53)
    else
        v55 = v54
    end
    if v54 == nil or (v55 == nil or not v55:IsA("Weld")) then
        return nil, nil, nil
    end
    local v56 = v55:GetAttribute("RestC0")
    if v56 == nil then
        v56 = v55.C0
        v55:SetAttribute("RestC0", v56)
    end
    return v55, v54, v56
end
local function v_u_70(p_u_58, p59) -- name: cycleSlide
    -- upvalues: (copy) v_u_50, (copy) v_u_57
    if p59 then
        v_u_50("slide", 0.03, function(p60)
            -- upvalues: (copy) p_u_58, (ref) v_u_57
            local v61, v62, v63 = v_u_57(p_u_58, "Slide", "SlideJoint")
            if v61 and (v62 and v63) then
                v61.C0 = CFrame.new(0, 0, v62.Size.Z * 0.22 * p60) * v63
            end
        end)
    else
        v_u_50("slide", 0.075, function(p64)
            -- upvalues: (copy) p_u_58, (ref) v_u_57
            local v65 = p_u_58
            local v66
            if p64 < 0.3 then
                v66 = p64 / 0.3
            else
                v66 = 1 - (p64 - 0.3) / 0.7
            end
            local v67, v68, v69 = v_u_57(v65, "Slide", "SlideJoint")
            if v67 and (v68 and v69) then
                v67.C0 = CFrame.new(0, 0, v68.Size.Z * 0.22 * v66) * v69
            end
        end)
    end
end
local function v_u_74(p71) -- name: dropMagazine
    -- upvalues: (copy) v_u_10, (copy) v_u_3
    local v72 = p71:Clone()
    for _, v73 in v72:GetChildren() do
        v73:Destroy()
    end
    v72.Anchored = false
    v72.CanCollide = false
    v72.AssemblyLinearVelocity = p71.CFrame:VectorToWorldSpace(Vector3.new(0, -4.6359196, 1.8730329))
    v72.AssemblyAngularVelocity = p71.CFrame.RightVector * 4
    v72.Parent = v_u_10.GetEffectsFolder()
    v_u_3:AddItem(v72, 1.5)
end
local function v_u_107(p_u_75) -- name: startReload
    -- upvalues: (copy) v_u_10, (ref) v_u_41, (ref) v_u_8, (copy) v_u_7, (ref) v_u_40, (copy) v_u_50, (copy) v_u_57, (copy) v_u_74, (copy) v_u_12
    if v_u_10.Reload() then
        v_u_41 = v_u_41 + 1
        local v_u_76 = v_u_41
        v_u_8()
        local v77 = {
            { "Glock.MagOut", 0.24 },
            { "Glock.MagIn", 0.9 },
            v_u_40 and { "Glock.SlideRelease", 1.2 } or nil
        }
        v_u_8 = v_u_7.Timeline(v77)
        p_u_75.PlayClip(v_u_40 and "ReloadEmpty" or "Reload")
        task.delay(0.24, function()
            -- upvalues: (ref) v_u_41, (copy) v_u_76, (copy) p_u_75, (ref) v_u_50, (ref) v_u_57, (ref) v_u_74
            local v78
            if v_u_41 == v_u_76 then
                v78 = p_u_75.GetPart("Magazine") ~= nil
            else
                v78 = false
            end
            if v78 then
                v_u_50("mag", 0.12, function(p79)
                    -- upvalues: (ref) p_u_75, (ref) v_u_57
                    local v80, v81, v82 = v_u_57(p_u_75, "Magazine", "MagazineJoint")
                    if v80 and (v81 and v82) then
                        v80.C0 = CFrame.new(Vector3.new(0, -0.92718387, 0.37460658) * v81.Size.Y * 1.1 * p79) * v82
                    end
                end)
                task.delay(0.12, function()
                    -- upvalues: (ref) v_u_41, (ref) v_u_76, (ref) p_u_75, (ref) v_u_74
                    local v83
                    if v_u_41 == v_u_76 then
                        v83 = p_u_75.GetPart("Magazine") ~= nil
                    else
                        v83 = false
                    end
                    if v83 then
                        local v84 = p_u_75.GetPart("Magazine")
                        if v84 then
                            v_u_74(v84)
                            v84.Transparency = 1
                        end
                    end
                end)
            end
        end)
        task.delay(0.62, function()
            -- upvalues: (ref) v_u_41, (copy) v_u_76, (copy) p_u_75, (ref) v_u_50, (ref) v_u_12, (ref) v_u_57
            local v85
            if v_u_41 == v_u_76 then
                v85 = p_u_75.GetPart("Magazine") ~= nil
            else
                v85 = false
            end
            if v85 then
                local v86 = p_u_75.GetPart("Magazine")
                if v86 then
                    v86.Transparency = 0
                end
                v_u_50("mag", 0.28, function(p87)
                    -- upvalues: (ref) p_u_75, (ref) v_u_12, (ref) v_u_57
                    local v88 = p_u_75
                    local v89 = 1 - v_u_12.quadOut(p87)
                    local v90, v91, v92 = v_u_57(v88, "Magazine", "MagazineJoint")
                    if v90 and (v91 and v92) then
                        v90.C0 = CFrame.new(Vector3.new(0, -0.92718387, 0.37460658) * v91.Size.Y * 1.1 * v89) * v92
                    end
                end)
            end
        end)
        task.delay(1.13, function()
            -- upvalues: (ref) v_u_41, (copy) v_u_76, (copy) p_u_75, (ref) v_u_40, (ref) v_u_50, (ref) v_u_12, (ref) v_u_57
            local v93
            if v_u_41 == v_u_76 then
                v93 = p_u_75.GetPart("Magazine") ~= nil
            else
                v93 = false
            end
            if v93 and v_u_40 then
                v_u_50("slide", 0.07000000000000006, function(p94)
                    -- upvalues: (ref) p_u_75, (ref) v_u_12, (ref) v_u_57
                    local v95 = p_u_75
                    local v96 = 1 + 0.12 * v_u_12.quadOut(p94)
                    local v97, v98, v99 = v_u_57(v95, "Slide", "SlideJoint")
                    if v97 and (v98 and v99) then
                        v97.C0 = CFrame.new(0, 0, v98.Size.Z * 0.22 * v96) * v99
                    end
                end)
            end
        end)
        task.delay(1.2, function()
            -- upvalues: (ref) v_u_41, (copy) v_u_76, (copy) p_u_75, (ref) v_u_40, (ref) v_u_50, (ref) v_u_57
            local v100
            if v_u_41 == v_u_76 then
                v100 = p_u_75.GetPart("Magazine") ~= nil
            else
                v100 = false
            end
            if v100 and v_u_40 then
                v_u_40 = false
                v_u_50("slide", 0.05, function(p101)
                    -- upvalues: (ref) p_u_75, (ref) v_u_57
                    local v102 = p_u_75
                    local v103 = 1.12 * (1 - p101)
                    local v104, v105, v106 = v_u_57(v102, "Slide", "SlideJoint")
                    if v104 and (v105 and v106) then
                        v104.C0 = CFrame.new(0, 0, v105.Size.Z * 0.22 * v103) * v106
                    end
                end)
                p_u_75.Kick(Vector3.new(0.8, 0, 0.05))
            end
        end)
    end
end
local v128 = {
    ["Id"] = "Glock",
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
    ["HoldOffset"] = CFrame.new(0.8, -1.8, -3.3) * CFrame.Angles(0.017453292519943295, 0.05235987755982989, -0.017453292519943295),
    ["AimOffset"] = CFrame.new(0, -1.5, -2.6),
    ["Cooldown"] = v_u_14.FireInterval,
    ["Clips"] = {
        ["Idle"] = v5.Idle,
        ["Equip"] = v15,
        ["Use"] = v20,
        ["Reload"] = v37,
        ["ReloadEmpty"] = v38
    },
    ["OnEquip"] = function(p_u_108) -- name: OnEquip
        -- upvalues: (ref) v_u_41, (copy) v_u_6, (copy) v_u_7, (copy) v_u_10, (ref) v_u_40, (copy) v_u_57
        local v_u_109 = v_u_41
        v_u_6.AfterDraw(p_u_108, 0, function()
            -- upvalues: (ref) v_u_41, (copy) v_u_109
            return v_u_41 == v_u_109
        end, function()
            -- upvalues: (ref) v_u_7
            v_u_7.Play("Glock.Equip")
        end)
        local v110, v111 = v_u_10.GetAmmo()
        local v112
        if v110 == 0 then
            v112 = not v111
        else
            v112 = false
        end
        v_u_40 = v112
        task.defer(function()
            -- upvalues: (copy) p_u_108, (ref) v_u_40, (ref) v_u_57
            local v113 = v_u_40 and 1 or 0
            local v114, v115, v116 = v_u_57(p_u_108, "Slide", "SlideJoint")
            if v114 and (v115 and v116) then
                v114.C0 = CFrame.new(0, 0, v115.Size.Z * 0.22 * v113) * v116
            end
            local v117, v118, v119 = v_u_57(p_u_108, "Magazine", "MagazineJoint")
            if v117 and (v118 and v119) then
                v117.C0 = CFrame.new(Vector3.new(0, -0.92718387, 0.37460658) * v118.Size.Y * 1.1 * 0) * v119
            end
        end)
    end,
    ["OnUse"] = function(p120) -- name: OnUse
        -- upvalues: (copy) v_u_10, (copy) v_u_7, (copy) v_u_107, (copy) v_u_6, (copy) v_u_13, (ref) v_u_40, (copy) v_u_70
        local v121, v122 = v_u_10.GetAmmo()
        if v122 then
            return
        elseif v121 <= 0 then
            v_u_7.Play("Glock.Dry")
            v_u_107(p120)
            return
        elseif v_u_6.FireBullet(p120, "Glock", 0.6) then
            p120.PlayClip("Use")
            local v123 = p120.Kick
            local v124 = v_u_13:NextNumber(-0.7, 0.7)
            v123((Vector3.new(2.6, v124, 0.14)))
            local v125 = v_u_10.GetAmmo() == 0
            v_u_40 = v125
            v_u_70(p120, v125)
        end
    end,
    ["OnReload"] = v_u_107,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_8, (ref) v_u_41, (copy) v_u_39, (copy) v_u_10
        v_u_8()
        v_u_41 = v_u_41 + 1
        for _, v126 in v_u_39 do
            v126:Disconnect()
        end
        local v127 = v_u_39
        table.clear(v127)
        v_u_10.CancelReload()
    end
}
return v128
