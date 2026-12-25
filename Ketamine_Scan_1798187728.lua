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
local v_u_10 = require(v1:WaitForChild("Services"):WaitForChild("UIService"):WaitForChild("Notify"))
local v_u_11 = require(v7:WaitForChild("Shared"):WaitForChild("PlayBounds"))
local v12 = v3.easing
local v_u_13 = math.rad
local v_u_14 = v9.GrapplePistol
local v_u_15 = nil
local v_u_16 = 0
local v_u_17 = 0
local v_u_18 = 0
local v19 = {}
local v20 = {}
local v21 = {
    ["Time"] = 0.04,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.02, 0.14),
        ["Tool"] = CFrame.new(0, 0.04, 0.18) * CFrame.Angles(0.15707963267948966, 0, -0.03490658503988659)
    },
    ["Easing"] = v12.quadOut
}
local v22 = {
    ["Time"] = 0.16,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.01, 0.02) * CFrame.Angles(-0.017453292519943295, 0, 0)
    },
    ["Easing"] = v12.quadInOut
}
__set_list(v20, 1, {v21, v22, {
    ["Time"] = 0.26,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v12.sineOut
}})
v19.Keyframes = v20
local v23 = {}
local v24 = {}
local v25 = {
    ["Time"] = 0.12,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.15, -0.35) * CFrame.Angles(0.06981317007977318, 0, 0)
    },
    ["Easing"] = v12.quadOut
}
local v26 = {
    ["Time"] = 0.9,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.12, -0.3) * CFrame.Angles(0.05235987755982989, 0, 0.017453292519943295)
    },
    ["Easing"] = v12.sineInOut
}
__set_list(v24, 1, {v25, v26, {
    ["Time"] = 1.15,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v12.sineInOut
}})
v23.Keyframes = v24
local function v_u_30(p27, p28) -- name: setHook
    for _, v29 in { p27.GetPart("Hook"), (p27.Tool:FindFirstChild("Hook")) } do
        if not v29 then
            continue
        end
        v29.Transparency = p28 and 0 or 1
    end
end
local v52 = {
    ["Id"] = "GrapplePistol",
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
    ["HoldOffset"] = CFrame.new(1.15, -1.5, -3.3) * CFrame.Angles(0, 0.019198621771937627, 0) * CFrame.Angles(0.017453292519943295, 0, -0.05235987755982989),
    ["AimOffset"] = CFrame.new(0, -0.6882, -2.4),
    ["Cooldown"] = v_u_14.Interval,
    ["Clips"] = {
        ["Idle"] = v5.Idle,
        ["Equip"] = v5.Equip,
        ["Use"] = v19,
        ["Reel"] = v23
    },
    ["OnEquip"] = function(p_u_31) -- name: OnEquip
        -- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_30, (ref) v_u_15, (copy) v_u_2, (ref) v_u_17, (ref) v_u_16, (copy) v_u_4, (copy) v_u_13
        v_u_6.Play("GrapplePistol.Equip")
        function v_u_8.GrappleMuzzle()
            -- upvalues: (copy) p_u_31
            local v32 = p_u_31.GetAttachment("Muzzle")
            if v32 then
                v32 = v32.Position
            end
            return v32
        end
        task.defer(v_u_30, p_u_31, v_u_8.Get("GrapplePistol") >= 1)
        if v_u_15 then
            v_u_15:Disconnect()
        end
        local v_u_33 = v_u_8.Get("GrapplePistol") >= 1
        v_u_15 = v_u_2.RenderStepped:Connect(function(p34)
            -- upvalues: (ref) v_u_17, (ref) v_u_16, (ref) v_u_4, (copy) p_u_31, (ref) v_u_13, (ref) v_u_8, (ref) v_u_33, (ref) v_u_6
            local v35 = v_u_17
            local v36 = 1 - p34 * 2.5
            v_u_17 = v35 * math.max(0, v36)
            v_u_16 = (v_u_16 + v_u_17 * p34) % 360
            v_u_4.SetJointLocal(p_u_31, "Spool", "SpoolJoint", CFrame.Angles(v_u_13(v_u_16), 0, 0))
            local v37 = v_u_8.Get("GrapplePistol") >= 1
            if v37 and not v_u_33 then
                local v38 = p_u_31
                for _, v39 in { v38.GetPart("Hook"), (v38.Tool:FindFirstChild("Hook")) } do
                    if not v39 then
                        continue
                    end
                    v39.Transparency = 0
                end
                v_u_6.Play("Grapple.Hit")
                p_u_31.Kick(Vector3.new(0.4, 0, 0.02))
            end
            v_u_33 = v37
        end)
    end,
    ["OnUse"] = function(p_u_40) -- name: OnUse
        -- upvalues: (copy) v_u_8, (copy) v_u_6, (ref) v_u_17, (copy) v_u_4, (copy) v_u_14, (copy) v_u_11, (ref) v_u_18, (copy) v_u_10
        local v41 = p_u_40.GetAimRay()
        local v42 = v41.Origin
        local v43 = v41.Direction.Unit
        if v_u_8.Use("GrapplePistol", v42, v43) == nil then
            v_u_6.Play("Glock.Dry")
            return
        else
            v_u_6.Play("Grapple.Fire")
            p_u_40.PlayClip("Use")
            p_u_40.Kick(Vector3.new(4, 0, 0.18))
            for _, v44 in { p_u_40.GetPart("Hook"), (p_u_40.Tool:FindFirstChild("Hook")) } do
                if not v44 then
                    continue
                end
                v44.Transparency = 1
            end
            v_u_17 = 1400
            local v_u_45 = v_u_4.WorldParams(p_u_40)
            local v_u_46 = workspace:Raycast(v42, v43 * v_u_14.Range, v_u_45)
            if v_u_46 ~= nil and v_u_11.Inside(v_u_46.Position) then
                local v_u_47 = v_u_46.Position
                local v_u_48 = v_u_46.Normal
                v_u_18 = v_u_18 + 1
                local v_u_49 = v_u_18
                local v50 = v_u_46.Distance / v_u_14.HookSpeed
                task.delay(v50, function()
                    -- upvalues: (copy) v_u_49, (ref) v_u_18, (ref) v_u_6, (copy) v_u_46, (ref) v_u_17, (ref) v_u_8, (copy) v_u_47, (copy) v_u_48, (copy) v_u_45, (ref) v_u_10, (copy) p_u_40
                    if v_u_49 == v_u_18 then
                        v_u_6.Play("Grapple.Hit", v_u_46.Position)
                        v_u_17 = -1800
                        local v51 = v_u_8.Zip(v_u_47 + v_u_48 * 2, v_u_47, v_u_48, v_u_45)
                        if v51 then
                            v_u_10.Error("Too high to climb")
                        end
                        if v51 ~= "Slip" then
                            v_u_6.Play("Grapple.Reel")
                            p_u_40.PlayClip("Reel")
                        end
                    end
                end)
            end
        end
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (copy) v_u_8, (ref) v_u_18, (ref) v_u_15
        v_u_8.GrappleMuzzle = nil
        v_u_18 = v_u_18 + 1
        if v_u_15 then
            v_u_15:Disconnect()
            v_u_15 = nil
        end
    end
}
return v52
