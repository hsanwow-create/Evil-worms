local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_4 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_5 = require(script.Parent.Parent.WeaponKit)
local v_u_6 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v7 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_8 = require(v7:WaitForChild("ArsenalController"))
local v9 = require(v7:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_10 = require(v7:WaitForChild("VFX"))
local v_u_11 = v3.easing
local _ = math.rad
local v_u_12 = Random.new()
local v13 = v9.M72LAW
local v_u_14 = v_u_5.NewAnimator()
local v_u_15 = nil
local v_u_16 = 0
local v_u_17 = nil
local v18 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v19 = {}
local v20 = {
    ["Time"] = 2.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.04, 0.02) * CFrame.Angles(0.010471975511965976, 0, -0.006981317007977318)
    },
    ["Easing"] = v_u_11.sineInOut
}
__set_list(v19, 1, {v20, {
    ["Time"] = 4.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineInOut
}})
v18.Keyframes = v19
local v21 = {}
local v22 = {}
local v23 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.4, -2.2, 0.6) * CFrame.Angles(-0.3490658503988659, 0.5235987755982988, 0.17453292519943295),
        ["LeftHand"] = CFrame.new(0, -0.6, 1.6)
    }
}
local v24 = {
    ["Time"] = 0.25,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.6, -1, 0.2) * CFrame.Angles(-0.08726646259971647, 0.6108652381980153, 0.08726646259971647),
        ["LeftHand"] = CFrame.new(0, 0.1, 1.6)
    },
    ["Easing"] = v_u_11.cubicOut
}
local v25 = {
    ["Time"] = 0.55,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.6, -1, 0.2) * CFrame.Angles(-0.08726646259971647, 0.6108652381980153, 0.08726646259971647),
        ["LeftHand"] = CFrame.new(0, 0.1, 3)
    },
    ["Easing"] = v_u_11.quadIn
}
local v26 = {
    ["Time"] = 0.85,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.1, 0) * CFrame.Angles(0.03490658503988659, 0, 0)
    },
    ["Easing"] = v_u_11.cubicOut
}
__set_list(v22, 1, {v23, v24, v25, v26, {
    ["Time"] = 1.05,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineInOut
}})
v21.Keyframes = v22
local v27 = {}
local v28 = {}
local v29 = {
    ["Time"] = 0.03,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.02, 0.03, 0.15) * CFrame.Angles(0.03490658503988659, -0.008726646259971648, 0)
    },
    ["Easing"] = v_u_11.quadOut
}
local v30 = {
    ["Time"] = 0.08,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.02, -0.01, 0.06) * CFrame.Angles(-0.013962634015954637, 0.008726646259971648, 0.008726646259971648)
    },
    ["Easing"] = v_u_11.sineInOut
}
local v31 = {
    ["Time"] = 0.14,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.01, 0.01, 0.04) * CFrame.Angles(0.008726646259971648, 0, -0.006981317007977318)
    },
    ["Easing"] = v_u_11.sineInOut
}
__set_list(v28, 1, {v29, v30, v31, {
    ["Time"] = 0.3,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_11.sineOut
}})
v27.Keyframes = v28
local v32 = CFrame.new(1.4, -8, 1) * CFrame.Angles(-1.0471975511965976, -0.5235987755982988, -0.6981317007977318)
local v33 = {}
local v34 = {}
local v35 = {
    ["Time"] = 0.35,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.3, -1, 0.3) * CFrame.Angles(-0.4363323129985824, -0.2617993877991494, -0.3490658503988659)
    },
    ["Easing"] = v_u_11.sineInOut
}
local v36 = {
    ["Time"] = 0.55,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(1.4, -3.4, 0.5) * CFrame.Angles(-0.8726646259971648, -0.5235987755982988, -0.6981317007977318)
    },
    ["Easing"] = v_u_11.quadIn
}
local v37 = {
    ["Time"] = 0.7,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(1.4, -3.4, 0.5) * CFrame.Angles(-0.8726646259971648, -0.5235987755982988, -0.6981317007977318)
    }
}
local v38 = {
    ["Time"] = 1,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v32
    },
    ["Easing"] = v_u_11.quadIn
}
__set_list(v34, 1, {v35, v36, v37, v38})
v33.Keyframes = v34
local v39 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v40 = {}
local v41 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = v32
    }
}
local v42 = {
    ["Time"] = 1,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = v32
    }
}
__set_list(v40, 1, {v41, v42})
v39.Keyframes = v40
local function v_u_49(p43, p44) -- name: setTube
    -- upvalues: (copy) v_u_5
    local v45 = v_u_5.CopyScale(p43)
    v_u_5.SetJoint(p43, "InnerTube", "TubeJoint", CFrame.new(Vector3.new(0, 0, -1.004) * v45 * (1 - p44)))
    local v46 = p43.GetPart("Sight")
    if v46 then
        v46.Transparency = p44 > 0.9 and 0 or 1
    end
    for _, v47 in { "RearCover", "FrontCover" } do
        local v48 = p43.GetPart(v47)
        if not v48 then
            continue
        end
        v48.Transparency = p44 > 0.5 and 0 or 1
    end
end
local function v_u_56(p50, p51) -- name: setAll
    local v52 = p50.GetPart("Handle")
    local v53 = {}
    if v52 then
        v52 = v52.Parent
    end
    __set_list(v53, 1, {v52, p50.Tool})
    for _, v54 in v53 do
        if not v54 then
            continue
        end
        for _, v55 in v54:GetDescendants() do
            if not v55:IsA("BasePart") or v55.Name == "Handle" then
                continue
            end
            v55.Transparency = p51 and 0 or 1
        end
    end
end
local function v_u_60(p_u_57) -- name: ready
    -- upvalues: (ref) v_u_16, (copy) v_u_56, (copy) v_u_49, (copy) v_u_6, (copy) v_u_5, (copy) v_u_14, (copy) v_u_11, (ref) v_u_17
    v_u_16 = v_u_16 + 1
    local v_u_58 = v_u_16
    v_u_56(p_u_57, true)
    v_u_49(p_u_57, 0)
    p_u_57.PlayClip("Idle")
    p_u_57.PlayClip("Equip")
    v_u_6.Play("M72LAW.Equip")
    v_u_5.AfterDraw(p_u_57, 0.25, function()
        -- upvalues: (ref) v_u_16, (copy) v_u_58
        return v_u_16 == v_u_58
    end, function()
        -- upvalues: (ref) v_u_14, (ref) v_u_49, (copy) p_u_57, (ref) v_u_11, (ref) v_u_16, (copy) v_u_58, (ref) v_u_17, (ref) v_u_6
        v_u_14:Play("tube", 0.30000000000000004, function(p59)
            -- upvalues: (ref) v_u_49, (ref) p_u_57, (ref) v_u_11
            v_u_49(p_u_57, v_u_11.quadIn(p59))
        end)
        task.delay(0.30000000000000004, function()
            -- upvalues: (ref) v_u_16, (ref) v_u_58, (ref) v_u_17, (ref) v_u_6, (ref) p_u_57
            if v_u_16 == v_u_58 then
                v_u_17 = v_u_6.Play("M72LAW.Extend")
                p_u_57.Kick(Vector3.new(0.6, 0, 0.03))
            end
        end)
    end)
end
local v80 = {
    ["Id"] = "M72LAW",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.5,
    ["RightShoulder"] = Vector3.new(3.4, -4.2, 0.4),
    ["LeftShoulder"] = Vector3.new(0.6, -5.8, -0.6),
    ["HandInset"] = 0.25,
    ["AimOffset"] = nil,
    ["AimFov"] = 50,
    ["Cooldown"] = nil,
    ["BobScale"] = 1.2,
    ["SwayScale"] = 1.25,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1, -1.05, -3.4) * CFrame.Angles(0.008726646259971648, 0.04363323129985824, -0.05235987755982989),
    ["AimOffset"] = CFrame.new(0.15, -1.15, -1.6),
    ["Cooldown"] = v13.Interval,
    ["Clips"] = {
        ["Idle"] = v18,
        ["Equip"] = v21,
        ["Use"] = v27,
        ["Discard"] = v33,
        ["Empty"] = v39
    },
    ["OnEquip"] = function(p_u_61) -- name: OnEquip
        -- upvalues: (copy) v_u_8, (copy) v_u_60, (copy) v_u_56, (ref) v_u_15, (copy) v_u_2
        local v_u_62 = v_u_8.Get("M72LAW") >= 1
        task.defer(function()
            -- upvalues: (ref) v_u_62, (ref) v_u_60, (copy) p_u_61, (ref) v_u_56
            if v_u_62 then
                v_u_60(p_u_61)
            else
                v_u_56(p_u_61, false)
                p_u_61.PlayClip("Empty")
            end
        end)
        if v_u_15 then
            v_u_15:Disconnect()
        end
        v_u_15 = v_u_2.Heartbeat:Connect(function()
            -- upvalues: (ref) v_u_8, (ref) v_u_62, (ref) v_u_60, (copy) p_u_61
            local v63 = v_u_8.Get("M72LAW") >= 1
            if v63 and not v_u_62 then
                v_u_60(p_u_61)
            end
            v_u_62 = v63
        end)
    end,
    ["OnUse"] = function(p_u_64) -- name: OnUse
        -- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_10, (copy) v_u_5, (copy) v_u_12, (copy) v_u_4, (ref) v_u_16, (copy) v_u_56
        local v65 = p_u_64.GetAimRay()
        local v66 = v65.Origin
        local v67 = v65.Direction.Unit
        local v68 = p_u_64.GetEffectPart("Rocket")
        local v69 = v_u_8.Use("M72LAW", v66, v67)
        if v69 == nil then
            v_u_6.Play("Glock.Dry")
        else
            local v70 = p_u_64.GetAttachment("Muzzle")
            local v71 = v_u_8.FireRocket
            local v72 = "M72LAW"
            local v73
            if v70 then
                v73 = v70.Position
            elseif v68 then
                v73 = v68.Position
            else
                v73 = nil
            end
            v71(v72, v69, v66, v67, v73)
            v_u_6.Play("M72LAW.Fire")
            local v74 = p_u_64.GetEffectPart("Handle")
            if v74 and v70 then
                v_u_10.Play("Muzzle", v70, {
                    ["Scale"] = v_u_5.EffectScale(p_u_64) * 0.8,
                    ["Parent"] = v74
                })
            end
            if v74 then
                v74 = v74:FindFirstChild("BackBlast")
            end
            if v74 then
                v_u_10.Play("Backblast", CFrame.lookAt(v74.WorldPosition, v74.WorldPosition + (v74.WorldPosition - (v70 and v70.Position or v74.WorldPosition)).Unit))
            end
            local v75 = p_u_64.GetPart("Rocket")
            if v75 then
                v75.Transparency = 1
            end
            p_u_64.PlayClip("Use")
            local v76 = p_u_64.Kick
            local v77 = v_u_12:NextNumber(-0.6, 0.6)
            v76((Vector3.new(2.6, v77, 0.25)))
            v_u_4.Impulse(0.8, 0.24, 16)
            local v_u_78 = v_u_16
            task.delay(0.55, function()
                -- upvalues: (ref) v_u_16, (copy) v_u_78, (copy) p_u_64, (ref) v_u_5, (ref) v_u_6, (ref) v_u_56, (ref) v_u_8
                if v_u_16 == v_u_78 then
                    p_u_64.PlayClip("Discard")
                    task.delay(0.5, function()
                        -- upvalues: (ref) v_u_16, (ref) v_u_78, (ref) p_u_64, (ref) v_u_5, (ref) v_u_6, (ref) v_u_56, (ref) v_u_8
                        if v_u_16 == v_u_78 then
                            local v79 = p_u_64.GetPart("OuterTube")
                            if v79 then
                                v_u_5.DropCopy(v79, v79.CFrame.RightVector * 6 + Vector3.new(0, -4, 0), Vector3.new(2, 1, 3), 2)
                            end
                            v_u_6.Play("M72LAW.Throw")
                            v_u_56(p_u_64, false)
                            task.delay(0.4, function()
                                -- upvalues: (ref) v_u_16, (ref) v_u_78, (ref) v_u_8, (ref) p_u_64
                                if v_u_16 == v_u_78 and v_u_8.Get("M72LAW") < 1 then
                                    p_u_64.PlayClip("Empty")
                                end
                            end)
                        end
                    end)
                end
            end)
        end
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_16, (copy) v_u_14, (copy) v_u_6, (ref) v_u_17, (ref) v_u_15
        v_u_16 = v_u_16 + 1
        v_u_14:Stop()
        v_u_6.Stop(v_u_17)
        v_u_17 = nil
        if v_u_15 then
            v_u_15:Disconnect()
            v_u_15 = nil
        end
    end
}
return v80
