local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(script.Parent.Parent.WeaponKit)
local v4 = require(script.Parent.Parent.CommonClips)
local v_u_5 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v6 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_7 = require(v6:WaitForChild("ArsenalController"))
local v_u_8 = require(v6:WaitForChild("ArsenalFx2"))
local v9 = require(v6:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_10 = v2.easing
local _ = math.rad
local v11 = v9.Blowpipe
local v_u_12 = v11.ReloadTime
local v_u_13 = v_u_3.NewAnimator()
local v_u_14 = 0
local v_u_15 = false
local function v_u_21(p16, p17) -- name: dartShown
    for _, v18 in { "Dart", "DartVial" } do
        local v19 = p16.GetPart(v18)
        if v19 then
            v19.Transparency = p17 and 0 or 1
        end
        local v20 = p16.Tool:FindFirstChild(v18)
        if not v20 then
            continue
        end
        v20.Transparency = p17 and 0 or 1
    end
end
local function v_u_26(p22, p23) -- name: setDart
    -- upvalues: (copy) v_u_3
    local v24 = v_u_3.CopyScale(p22)
    local v25 = CFrame.new(0, 0, p23 * v24)
    v_u_3.SetJoint(p22, "Dart", "DartJoint", v25)
    v_u_3.SetJoint(p22, "DartVial", "VialJoint", v25)
end
local v27 = {}
local v28 = {}
local v29 = {
    ["Time"] = 0.06,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.01, -0.06) * CFrame.Angles(-0.010471975511965976, 0, 0)
    },
    ["Easing"] = v_u_10.quadOut
}
__set_list(v28, 1, {v29, {
    ["Time"] = 0.3,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_10.sineInOut
}})
v27.Keyframes = v28
local v30 = {}
local v31 = {}
local v32 = {
    ["Time"] = 0.12 * v_u_12,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.05, -0.35, 0.15) * CFrame.Angles(-0.10471975511965978, 0.06981317007977318, -0.24434609527920614)
    },
    ["Easing"] = v_u_10.quadOut
}
local v33 = {
    ["Time"] = 0.32 * v_u_12,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.05, -0.35, 0.15) * CFrame.Angles(-0.10471975511965978, 0.06981317007977318, -0.2792526803190927),
        ["RightHand"] = CFrame.new(0.25, -0.2, -1.6)
    },
    ["Easing"] = v_u_10.sineInOut
}
local v34 = {
    ["Time"] = 0.5 * v_u_12,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.05, -0.38, 0.15) * CFrame.Angles(-0.10471975511965978, 0.06981317007977318, -0.24434609527920614),
        ["RightHand"] = CFrame.new(0.15, 0.1, 1)
    },
    ["Easing"] = v_u_10.quadInOut
}
local v35 = {
    ["Time"] = 0.72 * v_u_12,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.05, -0.36, 0.15) * CFrame.Angles(-0.10471975511965978, 0.06981317007977318, -0.20943951023931956),
        ["RightHand"] = CFrame.new(0, 0.05, 0.6)
    },
    ["Easing"] = v_u_10.sineOut
}
local v36 = {
    ["Time"] = 0.86 * v_u_12,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, -0.1, 0.05) * CFrame.Angles(-0.03490658503988659, 0, -0.05235987755982989)
    },
    ["Easing"] = v_u_10.quadInOut
}
__set_list(v31, 1, {v32, v33, v34, v35, v36, {
    ["Time"] = v_u_12,
    ["Pose"] = {},
    ["Easing"] = v_u_10.sineOut
}})
v30.Keyframes = v31
local function v_u_41(p_u_37) -- name: startReload
    -- upvalues: (ref) v_u_15, (copy) v_u_7, (ref) v_u_14, (copy) v_u_5, (copy) v_u_12, (copy) v_u_26, (copy) v_u_21, (copy) v_u_13, (copy) v_u_10
    if v_u_15 and v_u_7.Reload("Blowpipe") then
        v_u_14 = v_u_14 + 1
        local v_u_38 = v_u_14
        p_u_37.PlayClip("Reload")
        local v_u_39 = v_u_5.Timeline({
            { "Blowpipe.DartDraw", 0.3 * v_u_12 },
            { "Blowpipe.DartIn", 0.75 * v_u_12 }
        })
        task.delay(0.55 * v_u_12, function()
            -- upvalues: (copy) v_u_38, (ref) v_u_14, (ref) v_u_26, (copy) p_u_37, (ref) v_u_21, (ref) v_u_13, (ref) v_u_12, (ref) v_u_10
            if v_u_38 == v_u_14 then
                v_u_26(p_u_37, 0.774)
                v_u_21(p_u_37, true)
                v_u_13:Play("dart", 0.2 * v_u_12, function(p40)
                    -- upvalues: (ref) v_u_26, (ref) p_u_37, (ref) v_u_10
                    v_u_26(p_u_37, 0.774 * (1 - v_u_10.quadInOut(p40)))
                end)
            end
        end)
        task.spawn(function()
            -- upvalues: (copy) v_u_38, (ref) v_u_14, (ref) v_u_7, (copy) v_u_39
            while v_u_38 == v_u_14 and select(2, v_u_7.Get("Blowpipe")) do
                task.wait()
            end
            if v_u_38 ~= v_u_14 then
                v_u_39()
            end
        end)
    end
end
local v55 = {
    ["Id"] = "Blowpipe",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.6,
    ["RightShoulder"] = Vector3.new(1.8, -3.6, 1.6),
    ["LeftShoulder"] = Vector3.new(-1.2, -3.9, 1.2),
    ["HandInset"] = 0.2,
    ["AimOffset"] = nil,
    ["AimFov"] = 50,
    ["Cooldown"] = nil,
    ["BobScale"] = 0.9,
    ["SwayScale"] = 1,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(0.55, -1, -1.7) * CFrame.Angles(0, 0.00942477796076938, 0) * CFrame.Angles(0.01710422666954443, 0, -0.03490658503988659),
    ["AimOffset"] = CFrame.new(0, -0.45, -0.48) * CFrame.Angles(0.010471975511965976, 0, 0),
    ["Cooldown"] = v11.Interval,
    ["Clips"] = {
        ["Idle"] = v4.Idle,
        ["Equip"] = v4.Equip,
        ["Use"] = v27,
        ["Reload"] = v30
    },
    ["OnEquip"] = function(p_u_42) -- name: OnEquip
        -- upvalues: (ref) v_u_15, (copy) v_u_5, (copy) v_u_7, (copy) v_u_21, (copy) v_u_26, (copy) v_u_41
        v_u_15 = true
        v_u_5.Play(v_u_5.Has("Blowpipe.Equip") and "Blowpipe.Equip" or "Machete.Equip")
        local v43, v44 = v_u_7.Get("Blowpipe")
        local v45 = v_u_21
        local v46
        if v43 >= 1 then
            v46 = not v44
        else
            v46 = false
        end
        v45(p_u_42, v46)
        v_u_26(p_u_42, 0)
        if v43 < 1 and not v44 then
            task.delay(0.3, function()
                -- upvalues: (ref) v_u_41, (copy) p_u_42
                v_u_41(p_u_42)
            end)
        end
    end,
    ["OnUse"] = function(p_u_47) -- name: OnUse
        -- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_5, (copy) v_u_21, (copy) v_u_41
        local v48 = p_u_47.GetAimRay()
        local v49 = v48.Direction.Unit
        local v50 = v_u_7.Use("Blowpipe", v48.Origin, v49)
        if v50 ~= nil then
            local v51 = p_u_47.GetAttachment("Muzzle")
            local v52 = v_u_8.Launch
            local v53 = "Blowpipe"
            local v54
            if v51 then
                v54 = v51.Position
            else
                v54 = v48.Origin
            end
            v52(v53, v50, v54, v49)
            v_u_5.Play(v_u_5.Has("Blowpipe.Fire") and "Blowpipe.Fire" or "Glock.Dry")
            p_u_47.PlayClip("Use")
            v_u_21(p_u_47, false)
            task.delay(0.25, function()
                -- upvalues: (ref) v_u_7, (ref) v_u_41, (copy) p_u_47
                if v_u_7.Get("Blowpipe") < 1 then
                    v_u_41(p_u_47)
                end
            end)
        end
    end,
    ["OnReload"] = v_u_41,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_15, (ref) v_u_14, (copy) v_u_13, (copy) v_u_7
        v_u_15 = false
        v_u_14 = v_u_14 + 1
        v_u_13:Stop()
        v_u_7.CancelReload("Blowpipe")
    end
}
return v55
