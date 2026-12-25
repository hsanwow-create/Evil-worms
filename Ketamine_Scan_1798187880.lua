local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(script.Parent.Parent.WeaponKit)
local v_u_4 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v5 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_6 = require(v5:WaitForChild("CombatController"))
local v7 = require(v5:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_8 = v2.easing
local _ = math.rad
local v_u_9 = Random.new()
local v10 = v7.Uzi
local v_u_11 = v_u_3.NewAnimator()
local v12 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v13 = {}
local v14 = {
    ["Time"] = 1.7,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.03, 0.012) * CFrame.Angles(0.008726646259971648, -0.002617993877991494, 0.005235987755982988)
    },
    ["Easing"] = v_u_8.sineInOut
}
__set_list(v13, 1, {v14, {
    ["Time"] = 3.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_8.sineInOut
}})
v12.Keyframes = v13
local v15 = {}
local v16 = {}
local v17 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.3, -1.9, 0.5) * CFrame.Angles(-0.9599310885968813, 0.17453292519943295, 0.4886921905584123),
        ["LeftHand"] = CFrame.new(-0.3, -1, 0.6)
    }
}
local v18 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.1, 0.06) * CFrame.Angles(0.06981317007977318, 0, -0.03490658503988659),
        ["LeftHand"] = CFrame.new(0, 0.05, 0.05)
    },
    ["Easing"] = v_u_8.cubicOut
}
local v19 = {
    ["Time"] = 0.32,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.015, 0.05) * CFrame.Angles(-0.008726646259971648, 0, 0),
        ["RightHand"] = CFrame.new(0, 0.03, -0.05)
    },
    ["Easing"] = v_u_8.quadOut
}
__set_list(v16, 1, {v17, v18, v19, {
    ["Time"] = 0.5,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_8.sineInOut
}})
v15.Keyframes = v16
local v20 = {}
local v21 = {}
local v22 = {
    ["Time"] = 0.022,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0, 0.03),
        ["Tool"] = CFrame.new(0, 0.012, 0.08) * CFrame.Angles(0.04537856055185257, 0, -0.010471975511965976)
    },
    ["Easing"] = v_u_8.quadOut
}
local v23 = {
    ["Time"] = 0.046,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.004, -0.035) * CFrame.Angles(-0.006981317007977318, 0, 0.003490658503988659)
    },
    ["Easing"] = v_u_8.quadIn
}
__set_list(v21, 1, {v22, v23, {
    ["Time"] = 0.072,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_8.sineOut
}})
v20.Keyframes = v21
local v24 = CFrame.new(-0.55, 1.2, -0.5) * CFrame.Angles(0.17453292519943295, 0.4188790204786391, -0.5934119456780721)
local v25 = CFrame.new(-0.5, 0.75, -0.3) * CFrame.Angles(-0.13962634015954636, 0.3490658503988659, -0.17453292519943295)
local v26 = CFrame.new(-0.2, -0.615, 1.25)
local v27 = CFrame.new(0, -0.875, 0.97)
local v28 = CFrame.new(0, -1.965, 0.97)
local v29 = CFrame.new(-0.9, -2.315, 0.6)
local v30 = CFrame.new(-0.6, -2.715, 1.2)
local v31 = CFrame.new(0, -1.965, 0.97)
local v32 = CFrame.new(0, -0.935, 0.97)
local v33 = CFrame.new(0, -0.795, 0.97)
local v34 = CFrame.new(0, 0.845, 0.17)
local v35 = CFrame.new(0, 0.845, 0.95)
local v36 = CFrame.new(0.12, 1.065, 1)
local v_u_37 = CFrame.new(0, 0.32, 0) * CFrame.Angles(0, 0, 0.05235987755982989)
local v38 = CFrame.new(-3.1, 3.2, -0.2)
local v39 = CFrame.identity
local v40 = {}
local v41 = {}
local v42 = {
    ["Time"] = 0.18,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = CFrame.new(-0.1, -0.45, 0.5)
    },
    ["Easing"] = v_u_8.cubicOut
}
local v43 = {
    ["Time"] = 0.28,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24 * CFrame.Angles(0.026179938779914945, 0, 0),
        ["LeftHand"] = v26
    },
    ["Easing"] = v_u_8.quadOut
}
local v44 = {
    ["Time"] = 0.36,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = v27
    },
    ["Easing"] = v_u_8.sineInOut
}
local v45 = {
    ["Time"] = 0.52,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24 * CFrame.new(0, 0.03, 0),
        ["LeftHand"] = v28
    },
    ["Easing"] = v_u_8.quadIn
}
local v46 = {
    ["Time"] = 0.62,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = v29
    },
    ["Easing"] = v_u_8.quadOut
}
local v47 = {
    ["Time"] = 0.84,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = v30
    },
    ["Easing"] = v_u_8.sineInOut
}
local v48 = {
    ["Time"] = 1.06,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = v31
    },
    ["Easing"] = v_u_8.cubicOut
}
local v49 = {
    ["Time"] = 1.18,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24,
        ["LeftHand"] = v32
    },
    ["Easing"] = v_u_8.quadIn
}
local v50 = {
    ["Time"] = 1.24,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v24 * CFrame.new(0, 0.07, 0) * CFrame.Angles(0.06981317007977318, 0, 0),
        ["LeftHand"] = v33
    },
    ["Easing"] = v_u_8.quadOut
}
local v51 = {
    ["Time"] = 1.42,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v25,
        ["LeftHand"] = v34
    },
    ["Easing"] = v_u_8.cubicInOut
}
local v52 = {
    ["Time"] = 1.56,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v25 * CFrame.new(0, 0, 0.02),
        ["LeftHand"] = v35
    },
    ["Easing"] = v_u_8.quadIn
}
local v53 = {
    ["Time"] = 1.6,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v25 * CFrame.Angles(0.017453292519943295, 0, 0),
        ["LeftHand"] = v36
    },
    ["Easing"] = v_u_8.quadOut
}
local v54 = {
    ["Time"] = v10.ReloadTime - 0.12,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.015, 0.035) * CFrame.Angles(-0.010471975511965976, 0, 0)
    },
    ["Easing"] = v_u_8.cubicOut
}
__set_list(v41, 1, {v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, {
    ["Time"] = v10.ReloadTime,
    ["Pose"] = {},
    ["Easing"] = v_u_8.sineInOut
}})
v40.Keyframes = v41
local v_u_55 = 0
local function v_u_56() end
for _, v57 in v40.Keyframes do
    if v57.Time < 0.18 or v57.Time > 1.24 then
        continue
    end
    v57.Pose.LeftShoulder = v38
    v57.Pose.RightShoulder = v39
end
local function v_u_87(p_u_58) -- name: startReload
    -- upvalues: (copy) v_u_6, (ref) v_u_55, (ref) v_u_56, (copy) v_u_4, (copy) v_u_11, (copy) v_u_8, (copy) v_u_3, (copy) v_u_37
    if v_u_6.Reload("Uzi") then
        v_u_55 = v_u_55 + 1
        local v_u_59 = v_u_55
        v_u_56()
        v_u_56 = v_u_4.Timeline({
            { "Uzi.MagOut", 0.28 },
            { "Uzi.MagIn", 1.24 },
            { "Uzi.Cock", 1.6 }
        })
        p_u_58.PlayClip("Reload")
        local function v_u_63()
            -- upvalues: (ref) v_u_11, (copy) p_u_58, (ref) v_u_8, (ref) v_u_3
            v_u_11:Play("mag", 0.06, function(p60)
                -- upvalues: (ref) p_u_58, (ref) v_u_8, (ref) v_u_3
                local v61 = p_u_58
                local v62 = 0.15 * v_u_8.quadOut(p60)
                v_u_3.SetJoint(v61, "Magazine", "MagazineJoint", CFrame.new(0, -0.57 * v_u_3.CopyScale(v61) * v62, 0))
            end)
        end
        task.delay(0.28, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_63
            local v64
            if v_u_55 == v_u_59 then
                v64 = p_u_58.GetPart("Magazine") ~= nil
            else
                v64 = false
            end
            if v64 then
                v_u_63()
            end
        end)
        local function v_u_65()
            -- upvalues: (ref) v_u_11, (copy) p_u_58, (ref) v_u_37
            v_u_11:Stop("mag")
            p_u_58.HoldPart("Magazine", "Left", v_u_37)
        end
        task.delay(0.36, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_65
            local v66
            if v_u_55 == v_u_59 then
                v66 = p_u_58.GetPart("Magazine") ~= nil
            else
                v66 = false
            end
            if v66 then
                v_u_65()
            end
        end)
        local function v_u_68()
            -- upvalues: (copy) p_u_58, (ref) v_u_3
            p_u_58.ReleasePart("Magazine")
            local v67 = p_u_58.GetPart("Magazine")
            if v67 then
                v_u_3.DropCopy(v67, v67.CFrame.RightVector * -4 + v67.CFrame.UpVector * -3, v67.CFrame.LookVector * 6)
                v67.Transparency = 1
            end
        end
        task.delay(0.62, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_68
            local v69
            if v_u_55 == v_u_59 then
                v69 = p_u_58.GetPart("Magazine") ~= nil
            else
                v69 = false
            end
            if v69 then
                v_u_68()
            end
        end)
        local function v_u_71()
            -- upvalues: (copy) p_u_58, (ref) v_u_37
            local v70 = p_u_58.GetPart("Magazine")
            if v70 then
                v70.Transparency = 0
            end
            p_u_58.HoldPart("Magazine", "Left", v_u_37)
        end
        task.delay(0.7999999999999999, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_71
            local v72
            if v_u_55 == v_u_59 then
                v72 = p_u_58.GetPart("Magazine") ~= nil
            else
                v72 = false
            end
            if v72 then
                v_u_71()
            end
        end)
        local function v_u_73()
            -- upvalues: (copy) p_u_58, (ref) v_u_3, (ref) v_u_11, (ref) v_u_8
            p_u_58.ReleasePart("Magazine")
            v_u_3.BlendJoint(v_u_11, "mag", p_u_58, "Magazine", "MagazineJoint", CFrame.identity, 0.06000000000000005, v_u_8.quadOut)
        end
        task.delay(1.18, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_73
            local v74
            if v_u_55 == v_u_59 then
                v74 = p_u_58.GetPart("Magazine") ~= nil
            else
                v74 = false
            end
            if v74 then
                v_u_73()
            end
        end)
        local function v_u_75()
            -- upvalues: (copy) p_u_58
            p_u_58.Kick(Vector3.new(0.4, 0, 0.02))
        end
        task.delay(1.24, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_75
            local v76
            if v_u_55 == v_u_59 then
                v76 = p_u_58.GetPart("Magazine") ~= nil
            else
                v76 = false
            end
            if v76 then
                v_u_75()
            end
        end)
        local function v_u_80()
            -- upvalues: (ref) v_u_11, (copy) p_u_58, (ref) v_u_8, (ref) v_u_3
            v_u_11:Play("knob", 0.14000000000000012, function(p77)
                -- upvalues: (ref) p_u_58, (ref) v_u_8, (ref) v_u_3
                local v78 = p_u_58
                local v79 = v_u_8.quadIn(p77)
                v_u_3.SetJoint(v78, "ChargingHandle", "ChargeJoint", CFrame.new(0, 0, 0.42 * v_u_3.CopyScale(v78) * v79))
            end)
        end
        task.delay(1.42, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_80
            local v81
            if v_u_55 == v_u_59 then
                v81 = p_u_58.GetPart("Magazine") ~= nil
            else
                v81 = false
            end
            if v81 then
                v_u_80()
            end
        end)
        local function v_u_85()
            -- upvalues: (ref) v_u_11, (copy) p_u_58, (ref) v_u_8, (ref) v_u_3
            v_u_11:Play("knob", 0.05, function(p82)
                -- upvalues: (ref) p_u_58, (ref) v_u_8, (ref) v_u_3
                local v83 = p_u_58
                local v84 = 1 - v_u_8.quadIn(p82)
                v_u_3.SetJoint(v83, "ChargingHandle", "ChargeJoint", CFrame.new(0, 0, 0.42 * v_u_3.CopyScale(v83) * v84))
            end)
            p_u_58.Kick(Vector3.new(0.5, 0, 0.03))
        end
        task.delay(1.57, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_59, (copy) p_u_58, (copy) v_u_85
            local v86
            if v_u_55 == v_u_59 then
                v86 = p_u_58.GetPart("Magazine") ~= nil
            else
                v86 = false
            end
            if v86 then
                v_u_85()
            end
        end)
    end
end
local v97 = {
    ["Id"] = "Uzi",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.85,
    ["RightShoulder"] = Vector3.new(2.3, -3.6, 1.8),
    ["LeftShoulder"] = Vector3.new(-0.4, -6, -0.8),
    ["HandInset"] = 0.12,
    ["AimOffset"] = nil,
    ["AimFov"] = 55,
    ["Cooldown"] = nil,
    ["Automatic"] = true,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.2, -1.45, -3.4) * CFrame.Angles(0, 0.02111848394913139, 0) * CFrame.Angles(0.017453292519943295, 0, -0.06981317007977318),
    ["AimOffset"] = CFrame.new(0, -1.05, -2.4),
    ["Cooldown"] = v10.FireInterval,
    ["Clips"] = {
        ["Idle"] = v12,
        ["Equip"] = v15,
        ["Use"] = v20,
        ["Reload"] = v40
    },
    ["OnEquip"] = function(p_u_88) -- name: OnEquip
        -- upvalues: (ref) v_u_55, (copy) v_u_3, (copy) v_u_4
        local v_u_89 = v_u_55
        v_u_3.AfterDraw(p_u_88, 0, function()
            -- upvalues: (ref) v_u_55, (copy) v_u_89
            return v_u_55 == v_u_89
        end, function()
            -- upvalues: (ref) v_u_4
            v_u_4.Play("Uzi.Equip")
        end)
        task.defer(function()
            -- upvalues: (copy) p_u_88, (ref) v_u_3
            local v90 = p_u_88
            v_u_3.SetJoint(v90, "Magazine", "MagazineJoint", CFrame.new(0, -0.57 * v_u_3.CopyScale(v90) * 0, 0))
            local v91 = p_u_88
            v_u_3.SetJoint(v91, "ChargingHandle", "ChargeJoint", CFrame.new(0, 0, 0.42 * v_u_3.CopyScale(v91) * 0))
        end)
    end,
    ["OnUse"] = function(p92) -- name: OnUse
        -- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_87, (copy) v_u_3, (copy) v_u_9
        local v93, v94 = v_u_6.GetAmmo("Uzi")
        if v94 then
            return
        elseif v93 <= 0 then
            v_u_4.Play("Uzi.Dry")
            v_u_87(p92)
            return
        elseif v_u_3.FireBullet(p92, "Uzi", 0.7) then
            p92.PlayClip("Use")
            local v95 = p92.Kick
            local v96 = v_u_9:NextNumber(-0.6, 0.6)
            v95((Vector3.new(0.9, v96, 0.04)))
        end
    end,
    ["OnReload"] = v_u_87,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_56, (ref) v_u_55, (copy) v_u_11, (copy) v_u_6
        v_u_56()
        v_u_55 = v_u_55 + 1
        v_u_11:Stop()
        v_u_6.CancelReload("Uzi")
    end
}
return v97
