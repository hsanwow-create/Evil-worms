local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v5 = require(script.Parent.Parent.CommonClips)
local v_u_6 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v7 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_8 = require(v7:WaitForChild("ArsenalController"))
local v9 = require(v7:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v10 = v3.easing
local v_u_11 = math.rad
local v_u_12 = v9.VoidPistol
local v_u_13 = Color3.fromRGB(179, 97, 249)
local v_u_14 = Color3.fromRGB(46, 24, 70)
local v_u_15 = 0
local v_u_16 = 0
local v_u_17 = nil
local v18 = {}
local v19 = {}
local v20 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.4, -1.8, 0.6) * CFrame.Angles(-0.6981317007977318, 0.20943951023931956, 0.3490658503988659),
        ["LeftHand"] = CFrame.new(-0.3, -0.8, 0.4)
    }
}
local v21 = {
    ["Time"] = 0.3,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.Angles(0.03490658503988659, 0, 0)
    },
    ["Easing"] = v10.cubicOut
}
__set_list(v19, 1, {v20, v21, {
    ["Time"] = 0.5,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v10.sineInOut
}})
v18.Keyframes = v19
local v22 = {}
local v23 = {}
local v24 = {
    ["Time"] = 0.05,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.02, 0.12),
        ["Tool"] = CFrame.new(0, 0.05, 0.2) * CFrame.Angles(0.20943951023931956, 0, -0.03490658503988659)
    },
    ["Easing"] = v10.quadOut
}
local v25 = {
    ["Time"] = 0.18,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.01, 0.02) * CFrame.Angles(-0.026179938779914945, 0, 0)
    },
    ["Easing"] = v10.quadInOut
}
__set_list(v23, 1, {v24, v25, {
    ["Time"] = 0.3,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v10.sineOut
}})
v22.Keyframes = v23
local v49 = {
    ["Id"] = "VoidPistol",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.85,
    ["RightShoulder"] = Vector3.new(2.3, -3.6, 1.8),
    ["LeftShoulder"] = Vector3.new(-0.4, -6, -0.8),
    ["HandInset"] = 0.12,
    ["AimOffset"] = nil,
    ["AimFov"] = 55,
    ["Cooldown"] = nil,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.15, -1.55, -3.3) * CFrame.Angles(0, 0.019198621771937627, 0) * CFrame.Angles(0.019198621771937627, 0, -0.05235987755982989),
    ["AimOffset"] = CFrame.new(0, -0.80845, -2.4),
    ["Cooldown"] = v_u_12.Interval,
    ["Clips"] = {
        ["Idle"] = v5.Idle,
        ["Equip"] = v18,
        ["Use"] = v22
    },
    ["OnEquip"] = function(p_u_26) -- name: OnEquip
        -- upvalues: (copy) v_u_6, (ref) v_u_17, (copy) v_u_8, (copy) v_u_2, (copy) v_u_12, (copy) v_u_14, (copy) v_u_13, (ref) v_u_15, (ref) v_u_16, (copy) v_u_4, (copy) v_u_11
        v_u_6.Play("VoidPistol.Equip")
        if v_u_17 then
            v_u_17:Disconnect()
        end
        local v_u_27 = v_u_8.Get("VoidPistol") >= 1
        v_u_17 = v_u_2.RenderStepped:Connect(function(p28)
            -- upvalues: (ref) v_u_8, (copy) p_u_26, (ref) v_u_12, (ref) v_u_14, (ref) v_u_13, (ref) v_u_27, (ref) v_u_6, (ref) v_u_15, (ref) v_u_16, (ref) v_u_4, (ref) v_u_11
            local v29 = v_u_8.Get("VoidPistol") >= 1
            local v30 = p_u_26
            local v31 = v29 and 1 or 0.15 + 0.6 * (1 - v_u_8.RechargeLeft("VoidPistol") / v_u_12.Recharge)
            local v32 = v_u_14:Lerp(v_u_13, (math.clamp(v31, 0, 1)))
            local v33 = v30.GetPart("Core")
            if v33 then
                v33.Color = v32
            end
            local v34 = v30.Tool:FindFirstChild("Core")
            if v34 then
                v34.Color = v32
            end
            if v29 and not v_u_27 then
                v_u_6.Play("Void.Ready")
            end
            v_u_27 = v29
            local v35 = v_u_15
            local v36 = (v29 and 0.6 or 0.15) - v_u_15
            local v37 = p28 * 2
            v_u_15 = v35 + v36 * math.min(v37, 1)
            v_u_16 = (v_u_16 + v_u_15 * p28 * 360) % 360
            v_u_4.SetJointLocal(p_u_26, "Rings", "RingsJoint", CFrame.Angles(0, 0, (v_u_11(v_u_16))))
        end)
    end,
    ["OnUse"] = function(p38) -- name: OnUse
        -- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_4, (ref) v_u_15, (copy) v_u_14, (copy) v_u_13
        local v39 = p38.GetAimRay()
        local v40 = p38.GetAttachment("Muzzle")
        local v41 = v_u_8.Use("VoidPistol", v39.Origin, v39.Direction.Unit)
        if v41 == nil then
            v_u_6.Play("Glock.Dry")
        else
            local v42 = v_u_8.FireOrb
            local v43 = v39.Origin
            local v44 = v39.Direction.Unit
            local v45
            if v40 then
                v45 = v40.Position
            else
                v45 = nil
            end
            v42(v41, v43, v44, v45)
            v_u_6.Play("Void.Fire")
            v_u_4.MuzzleFlash(p38, 0.9, "MuzzleRail")
            p38.PlayClip("Use")
            p38.Kick(Vector3.new(5, 0, 0.2))
            v_u_15 = 4
            local v46 = v_u_14:Lerp(v_u_13, 0.1)
            local v47 = p38.GetPart("Core")
            if v47 then
                v47.Color = v46
            end
            local v48 = p38.Tool:FindFirstChild("Core")
            if v48 then
                v48.Color = v46
            end
        end
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_17
        if v_u_17 then
            v_u_17:Disconnect()
            v_u_17 = nil
        end
    end
}
return v49
