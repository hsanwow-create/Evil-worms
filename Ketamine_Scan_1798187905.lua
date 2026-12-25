local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_4 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v5 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_6 = require(v5:WaitForChild("CombatController"))
local v_u_7 = require(v5:WaitForChild("RocketController"))
local v8 = require(v5:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_9 = require(v5:WaitForChild("VFX"))
local v_u_10 = require(script.Parent.Parent.WeaponKit)
local v_u_11 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local function v_u_12() end
local v_u_13 = v3.easing
local v_u_14 = math.rad
local v_u_15 = Random.new()
local v16 = v8.RPG
local v17 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v18 = {}
local v19 = {
    ["Time"] = 2.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.04, 0.02) * CFrame.Angles(0.010471975511965976, 0, -0.006981317007977318)
    },
    ["Easing"] = v_u_13.sineInOut
}
__set_list(v18, 1, {v19, {
    ["Time"] = 4.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_13.sineInOut
}})
v17.Keyframes = v18
local v20 = {}
local v21 = {}
local v22 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.6, -2.6, 1) * CFrame.Angles(-0.6108652381980153, -0.17453292519943295, 0.4363323129985824),
        ["LeftHand"] = CFrame.new(0, -1.2, 0.6)
    }
}
local v23 = {
    ["Time"] = 0.42,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.12, 0) * CFrame.Angles(0.05235987755982989, 0, -0.017453292519943295),
        ["LeftHand"] = CFrame.new(0, -0.3, 0.2)
    },
    ["Easing"] = v_u_13.cubicOut
}
__set_list(v21, 1, {v22, v23, {
    ["Time"] = 0.7,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_13.sineInOut
}})
v20.Keyframes = v21
local v24 = {}
local v25 = {}
local v26 = {
    ["Time"] = 0.035,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.03, 0.22) * CFrame.Angles(0.026179938779914945, 0, 0),
        ["Tool"] = CFrame.new(0, 0.06, 0.12) * CFrame.Angles(0.05235987755982989, 0, -0.017453292519943295)
    },
    ["Easing"] = v_u_13.quadOut
}
local v27 = {
    ["Time"] = 0.075,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.02, -0.01, 0.08) * CFrame.Angles(-0.013962634015954637, 0, 0.010471975511965976),
        ["Tool"] = CFrame.Angles(-0.017453292519943295, 0, 0.013962634015954637)
    },
    ["Easing"] = v_u_13.sineInOut
}
local v28 = {
    ["Time"] = 0.12,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.02, 0.01, 0.1) * CFrame.Angles(0.010471975511965976, 0, -0.008726646259971648),
        ["Tool"] = CFrame.Angles(0.017453292519943295, 0, -0.006981317007977318)
    },
    ["Easing"] = v_u_13.sineInOut
}
local v29 = {
    ["Time"] = 0.18,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0, 0.04) * CFrame.Angles(0, 0, 0.005235987755982988)
    },
    ["Easing"] = v_u_13.sineInOut
}
__set_list(v25, 1, {v26, v27, v28, v29, {
    ["Time"] = 0.7,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_13.cubicOut
}})
v24.Keyframes = v25
local v30 = CFrame.new(-0.7, -1, 0.5) * CFrame.Angles(0.3839724354387525, 0.4886921905584123, 0.17453292519943295)
local v31 = {}
local v32 = {}
local v33 = {
    ["Time"] = 0.35,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30,
        ["LeftHand"] = CFrame.new(0, -0.25, 0.2)
    },
    ["Easing"] = v_u_13.cubicOut
}
local v34 = {
    ["Time"] = 0.75,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30 * CFrame.Angles(-0.03490658503988659, 0, 0),
        ["LeftHand"] = CFrame.new(-0.3, -2.2, 0.6)
    },
    ["Easing"] = v_u_13.sineInOut
}
local v35 = {
    ["Time"] = 1,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30,
        ["LeftHand"] = CFrame.new(-0.1, -0.2, -2.7)
    },
    ["Easing"] = v_u_13.sineOut
}
local v36 = {
    ["Time"] = 1.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30,
        ["LeftHand"] = CFrame.new(0, 0.3, -2.6)
    },
    ["Easing"] = v_u_13.sineInOut
}
local v37 = {
    ["Time"] = 1.55,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30,
        ["LeftHand"] = CFrame.new(0, 0.32, -2.05)
    },
    ["Easing"] = v_u_13.quadInOut
}
local v38 = {
    ["Time"] = 1.7,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30 * CFrame.new(0, 0, 0.06) * CFrame.Angles(-0.026179938779914945, 0, 0),
        ["LeftHand"] = CFrame.new(0, 0.32, -1.95)
    },
    ["Easing"] = v_u_13.quadOut
}
local v39 = {
    ["Time"] = 1.9,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30,
        ["LeftHand"] = CFrame.new(0, 0.45, -3.3)
    },
    ["Easing"] = v_u_13.sineInOut
}
local v40 = {
    ["Time"] = 2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30,
        ["LeftHand"] = CFrame.new(-0.6, 0.2, -2.9)
    },
    ["Easing"] = v_u_13.quadOut
}
local v41 = {
    ["Time"] = 2.15,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = v30 * CFrame.Angles(0, 0, -0.05235987755982989)
    },
    ["Easing"] = v_u_13.quadOut
}
__set_list(v32, 1, {v33, v34, v35, v36, v37, v38, v39, v40, v41, {
    ["Time"] = v16.ReloadTime,
    ["Pose"] = {},
    ["Easing"] = v_u_13.cubicInOut
}})
v31.Keyframes = v32
local v_u_42 = { "Warhead", "RocketMotor" }
local v_u_43 = nil
local v_u_44 = nil
local v_u_45 = 0
local function v_u_50(p46, p47) -- name: setRocketVisible
    -- upvalues: (copy) v_u_42
    for _, v48 in v_u_42 do
        local v49 = p46.GetPart(v48)
        if not v49 then
            continue
        end
        v49.Transparency = p47 and 0 or 1
    end
end
local function v_u_58(p51, p52, p53, p54) -- name: setRocketPose
    -- upvalues: (copy) v_u_14
    local v55 = p51.GetPart("Warhead")
    local v56
    if v55 then
        v56 = v55:FindFirstChild("RocketJoint")
    else
        v56 = v55
    end
    if v55 ~= nil and (v56 ~= nil and v56:IsA("Weld")) then
        local v57 = v56:GetAttribute("RestC0")
        if v57 == nil then
            v57 = v56.C0
            v56:SetAttribute("RestC0", v57)
        end
        v56.C0 = CFrame.new(0, -p53, -v55.Size.Z * p52) * v57 * CFrame.Angles(0, 0, (v_u_14(p54)))
    end
end
local function v_u_76(p_u_59, p_u_60) -- name: playRocketLoad
    -- upvalues: (ref) v_u_43, (copy) v_u_58, (copy) v_u_42, (copy) v_u_2, (copy) v_u_13
    if v_u_43 then
        v_u_43:Disconnect()
        v_u_43 = nil
    end
    v_u_58(p_u_59, 1.3, 0.5, 30)
    for _, v61 in v_u_42 do
        local v62 = p_u_59.GetPart(v61)
        if not v62 then
            continue
        end
        v62.Transparency = 0
    end
    local v_u_63 = os.clock() - 0.75
    v_u_43 = v_u_2.RenderStepped:Connect(function()
        -- upvalues: (copy) p_u_60, (ref) v_u_43, (copy) v_u_63, (ref) v_u_13, (ref) v_u_58, (copy) p_u_59
        if p_u_60() then
            local v64 = os.clock() - v_u_63
            if v64 < 1 then
                local v65 = v_u_13.sineOut
                local v66 = (v64 - 0.75) / 0.25
                local v67 = v65((math.clamp(v66, 0, 1)))
                v_u_58(p_u_59, 1.3, 0.5 * (1 - v67) + 0.15 * v67, 30)
                return
            elseif v64 < 1.2 then
                local v68 = v_u_13.sineInOut
                local v69 = (v64 - 1) / 0.19999999999999996
                local v70 = v68((math.clamp(v69, 0, 1)))
                v_u_58(p_u_59, 1.3 - 0.3 * v70, 0.15 * (1 - v70), 30)
                return
            elseif v64 < 1.55 then
                local v71 = v_u_13.quadInOut
                local v72 = (v64 - 1.2) / 0.3500000000000001
                local v73 = v71((math.clamp(v72, 0, 1)))
                v_u_58(p_u_59, 1 - 0.85 * v73, 0, 30 * (1 - v73))
                return
            elseif v64 < 1.7 then
                local v74 = v_u_13.quadOut
                local v75 = (v64 - 1.55) / 0.1499999999999999
                v_u_58(p_u_59, 0.15 * (1 - v74((math.clamp(v75, 0, 1)))), 0, 0)
            else
                v_u_58(p_u_59, 0, 0, 0)
                if v_u_43 then
                    v_u_43:Disconnect()
                    v_u_43 = nil
                end
            end
        else
            if v_u_43 then
                v_u_43:Disconnect()
                v_u_43 = nil
            end
            return
        end
    end)
end
local function v_u_82(p_u_77) -- name: startReload
    -- upvalues: (copy) v_u_6, (ref) v_u_45, (ref) v_u_12, (copy) v_u_11, (copy) v_u_76
    if v_u_6.ReloadRocket() then
        v_u_45 = v_u_45 + 1
        local v_u_78 = v_u_45
        v_u_12()
        v_u_12 = v_u_11.Timeline({
            { "RPG.RocketSlide", 1.55 },
            { "RPG.RocketSeat", 1.7 },
            { "RPG.CapOff", 1.9 },
            { "RPG.Cock", 2.15 }
        })
        p_u_77.PlayClip("Reload")
        local function v_u_80() -- name: still
            -- upvalues: (ref) v_u_45, (copy) v_u_78, (copy) p_u_77
            local v79
            if v_u_45 == v_u_78 then
                v79 = p_u_77.GetPart("Warhead") ~= nil
            else
                v79 = false
            end
            return v79
        end
        task.delay(0.75, function()
            -- upvalues: (ref) v_u_45, (copy) v_u_78, (copy) p_u_77, (ref) v_u_76, (copy) v_u_80
            local v81
            if v_u_45 == v_u_78 then
                v81 = p_u_77.GetPart("Warhead") ~= nil
            else
                v81 = false
            end
            if v81 then
                v_u_76(p_u_77, v_u_80)
            end
        end)
    end
end
local v108 = {
    ["Id"] = "RPG",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.5,
    ["RightShoulder"] = Vector3.new(3.9, -4.2, 0),
    ["LeftShoulder"] = Vector3.new(0.9, -5.8, 0.4),
    ["HandInset"] = 0.3,
    ["AimOffset"] = nil,
    ["AimFov"] = 50,
    ["Cooldown"] = nil,
    ["BobScale"] = 1.25,
    ["SwayScale"] = 1.3,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1, -1.1, -3.6) * CFrame.Angles(0.008726646259971648, 0.04363323129985824, -0.05235987755982989),
    ["AimOffset"] = CFrame.new(0.55, -0.95, -2.6),
    ["Cooldown"] = v16.FireInterval,
    ["Clips"] = {
        ["Idle"] = v17,
        ["Equip"] = v20,
        ["Use"] = v24,
        ["Reload"] = v31
    },
    ["OnEquip"] = function(p_u_83) -- name: OnEquip
        -- upvalues: (ref) v_u_45, (copy) v_u_10, (copy) v_u_11, (copy) v_u_6, (copy) v_u_58, (copy) v_u_50, (ref) v_u_44, (ref) v_u_12, (ref) v_u_43
        local v_u_84 = v_u_45
        v_u_10.AfterDraw(p_u_83, 0, function()
            -- upvalues: (ref) v_u_45, (copy) v_u_84
            return v_u_45 == v_u_84
        end, function()
            -- upvalues: (ref) v_u_11
            v_u_11.Play("RPG.Equip")
        end)
        local v_u_85, v_u_86 = v_u_6.GetRocket()
        task.defer(function()
            -- upvalues: (ref) v_u_58, (copy) p_u_83, (ref) v_u_50, (copy) v_u_85, (copy) v_u_86
            v_u_58(p_u_83, 0, 0, 0)
            local v87 = v_u_50
            local v88 = p_u_83
            local v89 = v_u_85
            if v89 then
                v89 = not v_u_86
            end
            v87(v88, v89)
        end)
        if v_u_44 then
            v_u_44:Disconnect()
        end
        local v_u_90 = v_u_86
        v_u_44 = v_u_6.RocketChanged:Connect(function(p91, p92)
            -- upvalues: (ref) v_u_90, (ref) v_u_45, (ref) v_u_12, (ref) v_u_43, (ref) v_u_58, (copy) p_u_83, (ref) v_u_50
            local v93 = v_u_90
            v_u_90 = p92
            if not p92 then
                if v93 and not p91 then
                    v_u_45 = v_u_45 + 1
                    v_u_12()
                    if v_u_43 then
                        v_u_43:Disconnect()
                        v_u_43 = nil
                    end
                end
                if p91 then
                    v_u_58(p_u_83, 0, 0, 0)
                end
                v_u_50(p_u_83, p91)
            end
        end)
    end,
    ["OnUse"] = function(p94) -- name: OnUse
        -- upvalues: (copy) v_u_6, (copy) v_u_82, (copy) v_u_7, (copy) v_u_9, (copy) v_u_10, (copy) v_u_42, (copy) v_u_15, (copy) v_u_4
        local v95, v96 = v_u_6.GetRocket()
        if v96 then
            return
        elseif v95 then
            local v97 = p94.GetAimRay()
            local v98 = v97.Origin
            local v99 = v97.Direction.Unit
            local v100 = v_u_6.TryFireRocket(v98, v99)
            if v100 ~= nil then
                local v101 = p94.GetEffectPart("Warhead")
                local v102
                if v101 then
                    v102 = v101.Position
                else
                    v102 = v98
                end
                v_u_7.FireLocal(v100, v98, v99, v102)
                local v103 = p94.GetEffectPart("Handle")
                if v103 then
                    v_u_9.Play("Muzzle", CFrame.lookAt(v102, v102 + v99), {
                        ["Scale"] = v_u_10.EffectScale(p94) * 0.8,
                        ["Parent"] = v103
                    })
                end
                for _, v104 in v_u_42 do
                    local v105 = p94.GetPart(v104)
                    if not v105 then
                        continue
                    end
                    v105.Transparency = 1
                end
                p94.PlayClip("Use")
                local v106 = p94.Kick
                local v107 = v_u_15:NextNumber(-0.8, 0.8)
                v106((Vector3.new(3.2, v107, 0.3)))
                v_u_4.Impulse(0.7, 0.22, 16)
            end
        else
            v_u_82(p94)
            return
        end
    end,
    ["OnReload"] = v_u_82,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_44, (ref) v_u_12, (ref) v_u_45, (ref) v_u_43, (copy) v_u_6
        if v_u_44 then
            v_u_44:Disconnect()
            v_u_44 = nil
        end
        v_u_12()
        v_u_45 = v_u_45 + 1
        if v_u_43 then
            v_u_43:Disconnect()
            v_u_43 = nil
        end
        v_u_6.CancelRocketReload()
    end
}
return v108
