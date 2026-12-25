local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v_u_5 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v6 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_7 = require(v6:WaitForChild("ArsenalController"))
local v8 = require(v6:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_9 = require(v6:WaitForChild("VFX"))
local v_u_10 = v2.easing
local v_u_11 = math.rad
local v_u_12 = Random.new()
local v13 = v8.RecoillessRifle
local v_u_14 = v13.ReloadTime
local v15 = v1:WaitForChild("Weapons"):WaitForChild("RecoillessRifle", 5)
if v15 then
    v15 = v15:FindFirstChild("Handle")
end
local v16
if v15 then
    v16 = v15:FindFirstChild("VenturiHinge")
else
    v16 = v15
end
if v15 then
    v15 = v15:FindFirstChild("LeftGrip")
end
local v_u_17 = not v16 and Vector3.new(-0.24, 0.4, 1.84) or v16.Position
local v18 = not v15 and Vector3.new(0, 0.02, -0.81) or v15.Position
local v_u_19 = v_u_4.NewAnimator()
local v_u_20 = 0
local function v_u_21() end
local v22 = CFrame.new(-0.4, 0.3, 1.6) * CFrame.Angles(0.2617993877991494, -0.9599310885968813, 0.17453292519943295)
local v23 = v_u_17 + Vector3.new(0.24, 0, 0.1)
local v24 = v_u_17 + Vector3.new(0, 0.1, 0.2)
local v25 = CFrame.new((v24 - v18) * 1.5)
local v26 = v_u_17 + Vector3.new(-0.35, 0.25, 0.3)
local v27 = CFrame.new((v26 - v18) * 1.5)
local v28 = CFrame.new((v23 - v18) * 1.5)
local v29 = v23 + Vector3.new(0, 0, 1.5)
local v30 = CFrame.new((v29 - v18) * 1.5)
local v31 = v30 * CFrame.new(-0.8, -1.4, 0.6)
local v32 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.3,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22,
                ["LeftHand"] = v25 * CFrame.new(0, 0.3, 0)
            },
            ["Easing"] = v_u_10.cubicOut
        },
        {
            ["Time"] = 0.5,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22,
                ["LeftHand"] = v25
            },
            ["Easing"] = v_u_10.sineOut
        },
        {
            ["Time"] = 0.75,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22 * CFrame.Angles(0, 0, -0.03490658503988659),
                ["LeftHand"] = v27
            },
            ["Easing"] = v_u_10.quadInOut
        },
        {
            ["Time"] = 0.95,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22,
                ["LeftHand"] = v28
            },
            ["Easing"] = v_u_10.sineInOut
        },
        {
            ["Time"] = 1.25,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22,
                ["LeftHand"] = v30
            },
            ["Easing"] = v_u_10.quadOut
        },
        {
            ["Time"] = 1.4,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22,
                ["LeftHand"] = v30 * CFrame.new(-0.4, -0.6, 0.2)
            },
            ["Easing"] = v_u_10.sineInOut
        },
        {
            ["Time"] = 1.8,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22,
                ["LeftHand"] = v31
            },
            ["Easing"] = v_u_10.sineInOut
        },
        {
            ["Time"] = 2.1,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22,
                ["LeftHand"] = v30
            },
            ["Easing"] = v_u_10.cubicOut
        },
        {
            ["Time"] = 2.4,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22 * CFrame.new(0, 0, -0.04),
                ["LeftHand"] = v28
            },
            ["Easing"] = v_u_10.quadIn
        },
        {
            ["Time"] = 2.65,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = v22 * CFrame.Angles(0, 0, 0.03490658503988659),
                ["LeftHand"] = v25
            },
            ["Easing"] = v_u_10.quadIn
        },
        {
            ["Time"] = 2.85,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.1, 0.1),
                ["LeftHand"] = CFrame.new(0, -0.2, 0.2)
            },
            ["Easing"] = v_u_10.cubicOut
        },
        {
            ["Time"] = v_u_14,
            ["Pose"] = {},
            ["Easing"] = v_u_10.sineInOut
        }
    }
}
local v33 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.035,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0.02, 0.04, 0.3) * CFrame.Angles(0.05235987755982989, -0.013962634015954637, 0)
            },
            ["Easing"] = v_u_10.quadOut
        },
        {
            ["Time"] = 0.1,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(-0.02, -0.02, 0.1) * CFrame.Angles(-0.017453292519943295, 0.010471975511965976, 0.010471975511965976)
            },
            ["Easing"] = v_u_10.sineInOut
        },
        {
            ["Time"] = 0.18,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0.01, 0.01, 0.05) * CFrame.Angles(0.006981317007977318, 0, -0.006981317007977318)
            },
            ["Easing"] = v_u_10.sineInOut
        },
        {
            ["Time"] = 0.4,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_10.sineOut
        }
    }
}
local v34 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0.6, -2.6, 1) * CFrame.Angles(-0.6108652381980153, -0.17453292519943295, 0.4363323129985824),
                ["LeftHand"] = CFrame.new(0, -1.2, 0.6)
            }
        },
        {
            ["Time"] = 0.45,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.12, 0) * CFrame.Angles(0.05235987755982989, 0, -0.017453292519943295)
            },
            ["Easing"] = v_u_10.cubicOut
        },
        {
            ["Time"] = 0.75,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_10.sineInOut
        }
    }
}
local v35 = {
    ["Looped"] = true,
    ["Keyframes"] = nil,
    ["Keyframes"] = {
        {
            ["Time"] = 2.3,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.045, 0.02) * CFrame.Angles(0.010471975511965976, 0, -0.006981317007977318)
            },
            ["Easing"] = v_u_10.sineInOut
        },
        {
            ["Time"] = 4.6,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_10.sineInOut
        }
    }
}
local function v_u_61(p_u_36) -- name: startReload
    -- upvalues: (copy) v_u_7, (ref) v_u_20, (ref) v_u_21, (copy) v_u_5, (copy) v_u_19, (copy) v_u_10, (copy) v_u_4, (copy) v_u_17, (copy) v_u_11, (copy) v_u_14
    local v37 = v_u_7.Get("RecoillessRifle")
    if v_u_7.Reload("RecoillessRifle") then
        v_u_20 = v_u_20 + 1
        local v_u_38 = v_u_20
        local v_u_39 = v37 >= 1
        v_u_21()
        v_u_21 = v_u_5.Timeline({
            { "RecoillessRifle.VenturiOpen", 0.5 },
            { "RecoillessRifle.CaseOut", 1.25 },
            { "RecoillessRifle.RoundIn", 2.4 },
            { "RecoillessRifle.VenturiClose", 2.65 }
        })
        p_u_36.PlayClip("Reload")
        task.delay(0.5, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (ref) v_u_19, (copy) p_u_36, (ref) v_u_10, (ref) v_u_4, (ref) v_u_17, (ref) v_u_11
            if v_u_20 == v_u_38 then
                v_u_19:Play("venturi", 0.25, function(p40)
                    -- upvalues: (ref) p_u_36, (ref) v_u_10, (ref) v_u_4, (ref) v_u_17, (ref) v_u_11
                    local v41 = p_u_36
                    local v42 = v_u_10.quadOut(p40)
                    local v43 = v_u_4.CopyScale(v41)
                    v_u_4.SetJoint(v41, "Venturi", "VenturiJoint", v_u_4.About(v_u_17 * v43, CFrame.Angles(0, 0, (v_u_11(v42 * -135)))))
                end)
            end
        end)
        task.delay(0.95, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (ref) v_u_19, (copy) p_u_36, (ref) v_u_10, (ref) v_u_4
            if v_u_20 == v_u_38 then
                v_u_19:Play("round", 0.30000000000000004, function(p44)
                    -- upvalues: (ref) p_u_36, (ref) v_u_10, (ref) v_u_4
                    local v45 = p_u_36
                    local v46 = v_u_10.quadOut(p44)
                    v_u_4.SetJoint(v45, "Round", "RoundJoint", CFrame.new(Vector3.new(0, 0, 1.5) * v_u_4.CopyScale(v45) * v46))
                end)
            end
        end)
        task.delay(1.25, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (copy) p_u_36, (copy) v_u_39, (ref) v_u_4
            if v_u_20 == v_u_38 then
                local v47 = p_u_36.GetPart("Round")
                if v47 then
                    if v_u_39 then
                        v47.Transparency = 1
                        return
                    end
                    v_u_4.DropCopy(v47, Vector3.new(0, -6, 0) + v47.CFrame.LookVector * 3, Vector3.new(3, 0, 1))
                    v47.Transparency = 1
                end
            end
        end)
        task.delay(2.1, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (copy) p_u_36, (ref) v_u_4, (ref) v_u_19, (ref) v_u_10
            if v_u_20 == v_u_38 then
                local v48 = p_u_36.GetPart("Round")
                if v48 then
                    v48.Transparency = 0
                end
                local v49 = p_u_36
                v_u_4.SetJoint(v49, "Round", "RoundJoint", CFrame.new(Vector3.new(0, 0, 1.5) * v_u_4.CopyScale(v49) * 1))
                v_u_19:Play("round", 0.2999999999999998, function(p50)
                    -- upvalues: (ref) p_u_36, (ref) v_u_10, (ref) v_u_4
                    local v51 = p_u_36
                    local v52 = 1 - v_u_10.quadIn(p50)
                    v_u_4.SetJoint(v51, "Round", "RoundJoint", CFrame.new(Vector3.new(0, 0, 1.5) * v_u_4.CopyScale(v51) * v52))
                end)
            end
        end)
        task.delay(2.4, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (copy) p_u_36
            if v_u_20 == v_u_38 then
                p_u_36.Kick(Vector3.new(0.4, 0, 0.03))
            end
        end)
        task.delay(2.4499999999999997, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (ref) v_u_19, (copy) p_u_36, (ref) v_u_10, (ref) v_u_4, (ref) v_u_17, (ref) v_u_11
            if v_u_20 == v_u_38 then
                v_u_19:Play("venturi", 0.2, function(p53)
                    -- upvalues: (ref) p_u_36, (ref) v_u_10, (ref) v_u_4, (ref) v_u_17, (ref) v_u_11
                    local v54 = p_u_36
                    local v55 = 1 - v_u_10.quadIn(p53)
                    local v56 = v_u_4.CopyScale(v54)
                    v_u_4.SetJoint(v54, "Venturi", "VenturiJoint", v_u_4.About(v_u_17 * v56, CFrame.Angles(0, 0, (v_u_11(v55 * -135)))))
                end)
            end
        end)
        task.delay(2.65, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (copy) p_u_36
            if v_u_20 == v_u_38 then
                p_u_36.Kick(Vector3.new(0.7, 0, 0.05))
            end
        end)
        task.delay(v_u_14, function()
            -- upvalues: (ref) v_u_20, (copy) v_u_38, (copy) p_u_36, (ref) v_u_4, (ref) v_u_17
            if v_u_20 == v_u_38 then
                local v57 = p_u_36
                local v58 = v_u_4.CopyScale(v57)
                v_u_4.SetJoint(v57, "Venturi", "VenturiJoint", v_u_4.About(v_u_17 * v58, CFrame.Angles(0, 0, -0)))
                local v59 = p_u_36
                v_u_4.SetJoint(v59, "Round", "RoundJoint", CFrame.new(Vector3.new(0, 0, 1.5) * v_u_4.CopyScale(v59) * 0))
                local v60 = p_u_36.GetPart("Round")
                if v60 then
                    v60.Transparency = 0
                end
            end
        end)
    end
end
return {
    ["Hints"] = nil,
    ["Id"] = "RecoillessRifle",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.5,
    ["RightShoulder"] = Vector3.new(3.4, -4.4, 0.6),
    ["LeftShoulder"] = Vector3.new(0.8, -5.8, -0.8),
    ["HandInset"] = 0.25,
    ["AimOffset"] = nil,
    ["AimFov"] = 26,
    ["Scope"] = nil,
    ["Cooldown"] = nil,
    ["BobScale"] = 1.3,
    ["SwayScale"] = 1.3,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["Hints"] = {
        {
            ["Keys"] = nil,
            ["Text"] = "While loaded: swap the round",
            ["Keys"] = {
                ["KeyboardAndMouse"] = "R",
                ["Gamepad"] = "X"
            }
        }
    },
    ["HoldOffset"] = CFrame.new(1.05, -1, -3.4) * CFrame.Angles(0.008726646259971648, 0.04363323129985824, -0.05235987755982989),
    ["AimOffset"] = CFrame.new(0.38, -0.95, -1.5),
    ["Scope"] = {
        ["Style"] = "Optic"
    },
    ["Cooldown"] = v13.Interval,
    ["Clips"] = {
        ["Idle"] = v35,
        ["Equip"] = v34,
        ["Use"] = v33,
        ["Reload"] = v32
    },
    ["OnEquip"] = function(p_u_62) -- name: OnEquip
        -- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_17, (copy) v_u_7
        v_u_5.Play("RecoillessRifle.Equip")
        task.defer(function()
            -- upvalues: (copy) p_u_62, (ref) v_u_4, (ref) v_u_17, (ref) v_u_7
            local v63 = p_u_62
            local v64 = v_u_4.CopyScale(v63)
            v_u_4.SetJoint(v63, "Venturi", "VenturiJoint", v_u_4.About(v_u_17 * v64, CFrame.Angles(0, 0, -0)))
            local v65 = p_u_62
            v_u_4.SetJoint(v65, "Round", "RoundJoint", CFrame.new(Vector3.new(0, 0, 1.5) * v_u_4.CopyScale(v65) * 0))
            local v66 = p_u_62.GetPart("Round")
            if v66 then
                v66.Transparency = v_u_7.Get("RecoillessRifle") >= 1 and 0 or 1
            end
        end)
    end,
    ["OnUse"] = function(p67) -- name: OnUse
        -- upvalues: (copy) v_u_7, (copy) v_u_61, (copy) v_u_5, (copy) v_u_9, (copy) v_u_4, (copy) v_u_12, (copy) v_u_3
        local v68, v69, v70 = v_u_7.Get("RecoillessRifle")
        if v69 then
            return
        elseif v68 < 1 then
            v_u_61(p67)
            return
        else
            local v71 = p67.GetAimRay()
            local v72 = v71.Origin
            local v73 = v71.Direction.Unit
            local v74 = v_u_7.Use("RecoillessRifle", v72, v73, v70)
            if v74 ~= nil then
                local v75 = p67.GetAttachment("Muzzle")
                local v76 = p67.GetEffectPart("Handle")
                if v70 == 1 then
                    local v77 = v_u_7.FireRocket
                    local v78 = "RecoillessRifle"
                    local v79
                    if v75 then
                        v79 = v75.Position
                    else
                        v79 = nil
                    end
                    v77(v78, v74, v72, v73, v79)
                end
                v_u_5.Play("RecoillessRifle.Fire")
                if v76 and v75 then
                    v_u_9.Play("Muzzle", v75, {
                        ["Scale"] = v_u_4.EffectScale(p67),
                        ["Parent"] = v76
                    })
                end
                if v76 then
                    v76 = v76:FindFirstChild("BackBlast")
                end
                if v76 and v75 then
                    local v80 = (v76.WorldPosition - v75.Position).Unit
                    v_u_9.Play("Backblast", CFrame.lookAt(v76.WorldPosition, v76.WorldPosition + v80))
                end
                p67.PlayClip("Use")
                local v81 = p67.Kick
                local v82 = v_u_12:NextNumber(-0.8, 0.8)
                v81((Vector3.new(4.5, v82, 0.35)))
                v_u_3.Impulse(1, 0.27, 16)
            end
        end
    end,
    ["OnReload"] = v_u_61,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_21, (ref) v_u_20, (copy) v_u_19, (copy) v_u_7
        v_u_21()
        v_u_20 = v_u_20 + 1
        v_u_19:Stop()
        v_u_7.CancelReload("RecoillessRifle")
    end
}
