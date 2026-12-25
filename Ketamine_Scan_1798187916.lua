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
local v_u_10 = require(v8:WaitForChild("ArsenalFx2"))
local v11 = require(v8:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_12 = v3.easing
local _ = math.rad
local v13 = v11.PlasmaSpike
local v_u_14 = v13.ReloadTime
local v_u_15 = Color3.fromRGB(255, 138, 42)
local v_u_16 = Color3.fromRGB(95, 45, 18)
local v_u_17 = v_u_4.NewAnimator()
local v_u_18 = 0
local v_u_19 = false
local v_u_20 = nil
local v_u_21 = 0
local v_u_22 = Random.new()
local v23 = {}
local v24 = {}
local v25 = {
    ["Time"] = 0.05,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.03, 0.18),
        ["Tool"] = CFrame.new(0, 0.06, 0.22) * CFrame.Angles(0.19198621771937624, 0, -0.026179938779914945)
    },
    ["Easing"] = v_u_12.quadOut
}
local v26 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Tool"] = CFrame.new(0, -0.01, 0.03) * CFrame.Angles(-0.017453292519943295, 0, 0)
    },
    ["Easing"] = v_u_12.quadInOut
}
__set_list(v24, 1, {v25, v26, {
    ["Time"] = 0.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineOut
}})
v23.Keyframes = v24
local v27 = CFrame.new(Vector3.new(-0.066, 1.342, 1.166))
local v28 = CFrame.new(Vector3.new(-0.066, 2.002, 1.166))
local v29 = v28 * CFrame.new(-0.9, 0.3, 0.4)
local v30 = CFrame.new(Vector3.new(-1.1, -1.21, 1.7600001))
local v31 = {
    ["Root"] = CFrame.new(-0.25, 0.05, 0.25) * CFrame.Angles(-0.10471975511965978, 0.2792526803190927, -0.24434609527920614)
}
local v32 = {}
local v33 = {}
local v34 = {
    ["Time"] = 0.12 * v_u_14,
    ["Pose"] = v31,
    ["Easing"] = v_u_12.quadOut
}
local v35 = {
    ["Time"] = 0.24 * v_u_14,
    ["Pose"] = {
        ["Root"] = v31.Root,
        ["LeftHand"] = v27
    },
    ["Easing"] = v_u_12.quadInOut
}
local v36 = {
    ["Time"] = 0.36 * v_u_14,
    ["Pose"] = {
        ["Root"] = v31.Root,
        ["LeftHand"] = v28
    },
    ["Easing"] = v_u_12.quadOut
}
local v37 = {
    ["Time"] = 0.44 * v_u_14,
    ["Pose"] = {
        ["Root"] = v31.Root,
        ["LeftHand"] = v29
    },
    ["Easing"] = v_u_12.quadIn
}
local v38 = {
    ["Time"] = 0.54 * v_u_14,
    ["Pose"] = {
        ["Root"] = v31.Root,
        ["LeftHand"] = v30
    },
    ["Easing"] = v_u_12.sineInOut
}
local v39 = {
    ["Time"] = 0.64 * v_u_14,
    ["Pose"] = {
        ["Root"] = v31.Root,
        ["LeftHand"] = v28
    },
    ["Easing"] = v_u_12.cubicOut
}
local v40 = {
    ["Time"] = 0.72 * v_u_14,
    ["Pose"] = {
        ["Root"] = v31.Root,
        ["LeftHand"] = v27
    },
    ["Easing"] = v_u_12.quadIn
}
local v41 = {
    ["Time"] = 0.76 * v_u_14,
    ["Pose"] = {
        ["Root"] = v31.Root * CFrame.new(0, 0.05, 0)
    },
    ["Easing"] = v_u_12.quadOut
}
local v42 = {
    ["Time"] = 0.9 * v_u_14,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0, 0.05) * CFrame.Angles(0.05235987755982989, 0, 0)
    },
    ["Easing"] = v_u_12.quadInOut
}
__set_list(v33, 1, {v34, v35, v36, v37, v38, v39, v40, v41, v42, {
    ["Time"] = v_u_14,
    ["Pose"] = {},
    ["Easing"] = v_u_12.sineOut
}})
v32.Keyframes = v33
local function v_u_64(p_u_43) -- name: startReload
    -- upvalues: (ref) v_u_19, (copy) v_u_9, (ref) v_u_18, (copy) v_u_7, (copy) v_u_14, (copy) v_u_17, (copy) v_u_12, (copy) v_u_4
    if v_u_19 and v_u_9.Reload("PlasmaSpike") then
        v_u_18 = v_u_18 + 1
        local v_u_44 = v_u_18
        p_u_43.PlayClip("Reload")
        local v_u_45 = v_u_7.Timeline({
            { "PlasmaSpike.MagOut", 0.26 * v_u_14 },
            { "PlasmaSpike.MagIn", 0.72 * v_u_14 },
            { "PlasmaSpike.Chamber", 0.88 * v_u_14 }
        })
        task.delay(0.24 * v_u_14, function()
            -- upvalues: (copy) v_u_44, (ref) v_u_18, (ref) v_u_17, (ref) v_u_14, (copy) p_u_43, (ref) v_u_12, (ref) v_u_4
            if v_u_44 == v_u_18 then
                v_u_17:Play("mag", 0.12 * v_u_14, function(p46)
                    -- upvalues: (ref) p_u_43, (ref) v_u_12, (ref) v_u_4
                    local v47 = p_u_43
                    local v48 = v_u_12.quadOut(p46)
                    local v49 = v_u_4.CopyScale(v47)
                    v_u_4.SetJoint(v47, "Magazine", "MagazineJoint", CFrame.new(Vector3.new(0, 0.3, 0) * v49 * v48))
                end)
            end
        end)
        task.delay(0.42 * v_u_14, function()
            -- upvalues: (copy) v_u_44, (ref) v_u_18, (copy) p_u_43, (ref) v_u_4
            if v_u_44 == v_u_18 then
                local v50 = p_u_43.GetPart("Magazine")
                if v50 then
                    v_u_4.DropCopy(v50, Vector3.new(-5, 3, 0), Vector3.new(2, 0, 4), 1.2)
                end
                local v51 = p_u_43
                local v52 = v51.GetPart("Magazine")
                if v52 then
                    v52.Transparency = 1
                end
                local v53 = v51.Tool:FindFirstChild("Magazine")
                if v53 then
                    v53.Transparency = 1
                end
            end
        end)
        task.delay(0.62 * v_u_14, function()
            -- upvalues: (copy) v_u_44, (ref) v_u_18, (copy) p_u_43, (ref) v_u_17, (ref) v_u_14, (ref) v_u_12, (ref) v_u_4
            if v_u_44 == v_u_18 then
                local v54 = p_u_43
                local v55 = v54.GetPart("Magazine")
                if v55 then
                    v55.Transparency = 0
                end
                local v56 = v54.Tool:FindFirstChild("Magazine")
                if v56 then
                    v56.Transparency = 0
                end
                v_u_17:Play("mag", 0.1 * v_u_14, function(p57)
                    -- upvalues: (ref) p_u_43, (ref) v_u_12, (ref) v_u_4
                    local v58 = p_u_43
                    local v59 = 1 - v_u_12.quadIn(p57)
                    local v60 = v_u_4.CopyScale(v58)
                    v_u_4.SetJoint(v58, "Magazine", "MagazineJoint", CFrame.new(Vector3.new(0, 0.3, 0) * v60 * v59))
                end)
            end
        end)
        task.delay(0.88 * v_u_14, function()
            -- upvalues: (copy) v_u_44, (ref) v_u_18, (copy) p_u_43
            if v_u_44 == v_u_18 then
                local v61 = p_u_43
                local v62 = v61.GetPart("Spike")
                if v62 then
                    v62.Transparency = 0
                end
                local v63 = v61.Tool:FindFirstChild("Spike")
                if v63 then
                    v63.Transparency = 0
                end
            end
        end)
        task.spawn(function()
            -- upvalues: (copy) v_u_44, (ref) v_u_18, (ref) v_u_9, (copy) v_u_45
            while v_u_44 == v_u_18 and select(2, v_u_9.Get("PlasmaSpike")) do
                task.wait()
            end
            if v_u_44 ~= v_u_18 then
                v_u_45()
            end
        end)
    end
end
local v104 = {
    ["Id"] = "PlasmaSpike",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 2.2,
    ["RightShoulder"] = Vector3.new(2.3, -3.6, 1.8),
    ["LeftShoulder"] = Vector3.new(-0.4, -6, -0.8),
    ["HandInset"] = 0.12,
    ["AimOffset"] = nil,
    ["AimFov"] = 55,
    ["Cooldown"] = nil,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.25, -1.6, -3.5) * CFrame.Angles(0, 0.020943951023931952, 0) * CFrame.Angles(0.02181661564992912, 0, -0.05235987755982989),
    ["AimOffset"] = CFrame.new(0.05, -1.3030000000000002, -2.6) * CFrame.Angles(-0.017453292519943295, 0, -0.10471975511965978),
    ["Cooldown"] = v13.Interval,
    ["Clips"] = {
        ["Idle"] = v5.Idle,
        ["Equip"] = v5.Equip,
        ["Use"] = v23,
        ["Reload"] = v32
    },
    ["OnEquip"] = function(p_u_65) -- name: OnEquip
        -- upvalues: (ref) v_u_19, (copy) v_u_7, (copy) v_u_9, (copy) v_u_4, (ref) v_u_20, (copy) v_u_2, (ref) v_u_21, (copy) v_u_16, (copy) v_u_15, (copy) v_u_64
        v_u_19 = true
        v_u_7.Play(v_u_7.Has("PlasmaSpike.Equip") and "PlasmaSpike.Equip" or "VoidPistol.Equip")
        local v_u_66, v_u_67 = v_u_9.Get("PlasmaSpike")
        task.defer(function()
            -- upvalues: (copy) p_u_65, (ref) v_u_4, (copy) v_u_66, (copy) v_u_67
            local v68 = p_u_65
            local v69 = v_u_4.CopyScale(v68)
            v_u_4.SetJoint(v68, "Magazine", "MagazineJoint", CFrame.new(Vector3.new(0, 0.3, 0) * v69 * 0))
            local v70 = p_u_65
            local v71 = v70.GetPart("Magazine")
            if v71 then
                v71.Transparency = 0
            end
            local v72 = v70.Tool:FindFirstChild("Magazine")
            if v72 then
                v72.Transparency = 0
            end
            local v73 = p_u_65
            local v74
            if v_u_66 >= 1 then
                v74 = not v_u_67
            else
                v74 = false
            end
            local v75 = v73.GetPart("Spike")
            if v75 then
                v75.Transparency = v74 and 0 or 1
            end
            local v76 = v73.Tool:FindFirstChild("Spike")
            if v76 then
                v76.Transparency = v74 and 0 or 1
            end
        end)
        if v_u_20 then
            v_u_20:Disconnect()
        end
        v_u_20 = v_u_2.RenderStepped:Connect(function(p77)
            -- upvalues: (ref) v_u_21, (ref) v_u_9, (ref) v_u_16, (ref) v_u_15, (copy) p_u_65
            local v78 = v_u_21 - p77 * 2.5
            v_u_21 = math.max(0, v78)
            local v79
            if v_u_9.Get("PlasmaSpike") >= 1 then
                local v80 = os.clock() * 5
                v79 = math.sin(v80) * 0.08 + 0.75
            else
                v79 = 0.15
            end
            local v81 = v_u_16
            local v82 = v_u_15
            local v83 = v79 + v_u_21
            local v84 = v81:Lerp(v82, (math.clamp(v83, 0, 1)))
            local v85 = p_u_65.GetPart("Chamber")
            if v85 then
                v85.Color = v84
            end
        end)
        if v_u_66 < 1 and not v_u_67 then
            task.delay(0.4, function()
                -- upvalues: (ref) v_u_64, (copy) p_u_65
                v_u_64(p_u_65)
            end)
        end
    end,
    ["OnUse"] = function(p_u_86) -- name: OnUse
        -- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_64, (copy) v_u_10, (copy) v_u_4, (copy) v_u_22, (copy) v_u_6, (ref) v_u_21, (ref) v_u_19
        local v87, v88 = v_u_9.Get("PlasmaSpike")
        if v88 then
            return
        elseif v87 < 1 then
            v_u_7.Play("Glock.Dry")
            v_u_64(p_u_86)
            return
        else
            local v89 = p_u_86.GetAimRay()
            local v90 = v89.Direction.Unit
            local v91 = v_u_9.Use("PlasmaSpike", v89.Origin, v90)
            if v91 == nil then
                return
            else
                local v92 = p_u_86.GetAttachment("Muzzle")
                local v93 = v_u_10.Launch
                local v94 = "PlasmaSpike"
                local v95
                if v92 then
                    v95 = v92.Position
                else
                    v95 = v89.Origin
                end
                v93(v94, v91, v95, v90)
                v_u_7.Play(v_u_7.Has("PlasmaSpike.Fire") and "PlasmaSpike.Fire" or "Void.Fire")
                v_u_4.MuzzleFlash(p_u_86, 0.9, "MuzzleSpike")
                p_u_86.PlayClip("Use")
                local v96 = p_u_86.Kick
                local v97 = v_u_22:NextNumber(-0.5, 0.5)
                v96((Vector3.new(4, v97, 0.25)))
                v_u_6.Impulse(0.35, 0.16, 16)
                v_u_21 = 1
                local v98 = v_u_9.Get("PlasmaSpike")
                local v99 = p_u_86.GetPart("Spike")
                if v99 then
                    v99.Transparency = 1
                end
                local v100 = p_u_86.Tool:FindFirstChild("Spike")
                if v100 then
                    v100.Transparency = 1
                end
                if v98 >= 1 then
                    task.delay(0.28, function()
                        -- upvalues: (ref) v_u_19, (copy) p_u_86
                        if v_u_19 then
                            local v101 = p_u_86
                            local v102 = v101.GetPart("Spike")
                            if v102 then
                                v102.Transparency = 0
                            end
                            local v103 = v101.Tool:FindFirstChild("Spike")
                            if v103 then
                                v103.Transparency = 0
                            end
                        end
                    end)
                else
                    task.delay(0.45, function()
                        -- upvalues: (ref) v_u_64, (copy) p_u_86
                        v_u_64(p_u_86)
                    end)
                end
            end
        end
    end,
    ["OnReload"] = v_u_64,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_19, (ref) v_u_18, (copy) v_u_17, (ref) v_u_20, (copy) v_u_9
        v_u_19 = false
        v_u_18 = v_u_18 + 1
        v_u_17:Stop()
        if v_u_20 then
            v_u_20:Disconnect()
            v_u_20 = nil
        end
        v_u_9.CancelReload("PlasmaSpike")
    end
}
return v104
