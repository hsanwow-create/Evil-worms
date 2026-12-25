local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v_u_5 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v6 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_7 = require(v6:WaitForChild("CombatController"))
local v_u_8 = require(v6:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_9 = v2.easing
local _ = math.rad
local v_u_10 = Random.new()
local v_u_11 = v_u_8.PumpShotgun
local v_u_12 = v_u_4.NewAnimator()
local v_u_13 = 0
local v_u_14 = false
local v15 = v1:WaitForChild("Weapons"):WaitForChild("PumpShotgun", 5)
if v15 then
    v15 = v15:FindFirstChild("Handle")
end
local v16
if v15 then
    v16 = v15:FindFirstChild("LeftGrip")
else
    v16 = v15
end
if v15 then
    v15 = v15:FindFirstChild("Port")
end
local v17 = not v16 and Vector3.new(0, -0.09, -1.55) or v16.Position
local v18 = not v15 and Vector3.new(0, -0.13, -0.6) or v15.Position
local v19 = CFrame.new((v18 - v17) * 1.6 + Vector3.new(0, -0.25, 0))
local v20 = {
    ["Looped"] = true,
    ["Keyframes"] = nil,
    ["Keyframes"] = {
        {
            ["Time"] = 2.1,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.035, 0.012) * CFrame.Angles(0.009599310885968814, 0.002617993877991494, -0.006108652381980153)
            },
            ["Easing"] = v_u_9.sineInOut
        },
        {
            ["Time"] = 4.2,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_9.sineInOut
        }
    }
}
local v21 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0.35, -1.7, 0.7) * CFrame.Angles(-0.6632251157578453, -0.20943951023931956, 0.3490658503988659),
                ["LeftHand"] = CFrame.new(-0.2, -0.9, 0.5)
            }
        },
        {
            ["Time"] = 0.32,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.12, 0.05) * CFrame.Angles(0.06981317007977318, 0.017453292519943295, -0.03490658503988659)
            },
            ["Easing"] = v_u_9.cubicOut
        },
        {
            ["Time"] = 0.55,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_9.sineInOut
        }
    }
}
local v22 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.035,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, 0.03, 0.22),
                ["Tool"] = CFrame.new(0, 0.06, 0.25) * CFrame.Angles(0.15707963267948966, -0.017453292519943295, -0.03490658503988659)
            },
            ["Easing"] = v_u_9.quadOut
        },
        {
            ["Time"] = 0.2,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = CFrame.new(0, -0.01, 0.03) * CFrame.Angles(-0.017453292519943295, 0, 0)
            },
            ["Easing"] = v_u_9.quadInOut
        },
        {
            ["Time"] = 0.36,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = CFrame.new(0, 0, 0.05) * CFrame.Angles(0.017453292519943295, 0, 0.03490658503988659),
                ["LeftHand"] = CFrame.new(0, 0, 0.5440000057220459)
            },
            ["Easing"] = v_u_9.quadIn
        },
        {
            ["Time"] = 0.5,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = CFrame.new(0, 0, -0.03),
                ["LeftHand"] = CFrame.new()
            },
            ["Easing"] = v_u_9.quadOut
        },
        {
            ["Time"] = 0.7,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_9.sineOut
        }
    }
}
local v23 = CFrame.new(-0.6, 0.55, 0.5) * CFrame.Angles(0.17453292519943295, 0.3490658503988659, -0.6108652381980153)
local v24 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0.25,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {
                ["Tool"] = v23,
                ["LeftHand"] = v19 * CFrame.new(-0.5, -0.8, 0.4)
            },
            ["Easing"] = v_u_9.cubicOut
        }
    }
}
local v25 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Tool"] = v23,
                ["LeftHand"] = v19 * CFrame.new(-0.5, -0.8, 0.4)
            }
        },
        {
            ["Time"] = v_u_11.ReloadTime * 0.45,
            ["Pose"] = {
                ["Tool"] = v23,
                ["LeftHand"] = v19 * CFrame.new(0, -0.15, 0.1)
            },
            ["Easing"] = v_u_9.cubicOut
        },
        {
            ["Time"] = v_u_11.ReloadTime * 0.75,
            ["Pose"] = {
                ["Tool"] = v23 * CFrame.new(0, 0.02, 0),
                ["LeftHand"] = v19 * CFrame.new(0, 0.05, -0.35)
            },
            ["Easing"] = v_u_9.quadIn
        },
        {
            ["Time"] = v_u_11.ReloadTime,
            ["Pose"] = {
                ["Tool"] = v23,
                ["LeftHand"] = v19 * CFrame.new(-0.5, -0.8, 0.4)
            },
            ["Easing"] = v_u_9.sineInOut
        }
    }
}
local v26 = {
    ["Keyframes"] = {
        {
            ["Time"] = 0,
            ["Pose"] = nil,
            ["Pose"] = {
                ["Tool"] = v23
            }
        },
        {
            ["Time"] = 0.3,
            ["Pose"] = nil,
            ["Easing"] = nil,
            ["Pose"] = {},
            ["Easing"] = v_u_9.cubicOut
        }
    }
}
local function v_u_30(p27, p28) -- name: setPump
    -- upvalues: (copy) v_u_4
    local v29 = v_u_4.CopyScale(p27)
    v_u_4.SetJoint(p27, "Forend", "ForendJoint", CFrame.new(Vector3.new(0, 0, 0.34) * v29 * p28))
    v_u_4.SetJoint(p27, "Bolt", "BoltJoint", CFrame.new(Vector3.new(0, 0, 0.34) * v29 * p28))
end
local function v_u_37(p31, p32, p33) -- name: setShell
    -- upvalues: (copy) v_u_4
    local v34 = v_u_4.CopyScale(p31)
    v_u_4.SetJoint(p31, "Shell", "ShellJoint", CFrame.new(Vector3.new(0, -0.35, 0.15) * v34 * (1 - p32) + Vector3.new(0, 0.12, -0.45) * v34 * p32))
    for _, v35 in { "Shell", "ShellHead" } do
        local v36 = p31.GetPart(v35)
        if not v36 then
            continue
        end
        v36.Transparency = p33 and 0 or 1
    end
end
local v_u_38 = 0
local function v_u_44(p_u_39) -- name: startReload
    -- upvalues: (copy) v_u_7, (ref) v_u_13, (copy) v_u_37, (copy) v_u_11, (copy) v_u_12, (copy) v_u_9, (copy) v_u_5, (copy) v_u_8
    if v_u_7.Reload("PumpShotgun") then
        v_u_13 = v_u_13 + 1
        local v_u_40 = v_u_13
        p_u_39.PlayClip("LoadStart")
        task.spawn(function()
            -- upvalues: (ref) v_u_13, (copy) v_u_40, (ref) v_u_7, (copy) p_u_39, (ref) v_u_37, (ref) v_u_11, (ref) v_u_12, (ref) v_u_9, (ref) v_u_5, (ref) v_u_8
            task.wait(0.25)
            if v_u_13 == v_u_40 then
                local v41, v42 = v_u_7.GetAmmo("PumpShotgun")
                if v42 then
                    p_u_39.PlayClip("Shell")
                    v_u_37(p_u_39, 0, true)
                    task.delay(v_u_11.ReloadTime * 0.45, function()
                        -- upvalues: (ref) v_u_13, (ref) v_u_40, (ref) v_u_12, (ref) v_u_11, (ref) v_u_37, (ref) p_u_39, (ref) v_u_9
                        if v_u_13 == v_u_40 then
                            v_u_12:Play("shell", v_u_11.ReloadTime * 0.3, function(p43)
                                -- upvalues: (ref) v_u_37, (ref) p_u_39, (ref) v_u_9
                                v_u_37(p_u_39, v_u_9.quadIn(p43), true)
                            end)
                        end
                    end)
                    task.delay(v_u_11.ReloadTime * 0.75, function()
                        -- upvalues: (ref) v_u_13, (ref) v_u_40, (ref) v_u_37, (ref) p_u_39, (ref) v_u_5
                        if v_u_13 == v_u_40 then
                            v_u_37(p_u_39, 0, false)
                            v_u_5.Play("PumpShotgun.ShellIn")
                            p_u_39.Kick(Vector3.new(0.3, 0, 0.02))
                        end
                    end)
                    task.wait(v_u_11.ReloadTime)
                    if v41 + 1 < v_u_8.MagSize(game:GetService("Players").LocalPlayer, "PumpShotgun") then
                        continue
                    end
                end
            end
            if v_u_13 == v_u_40 then
                v_u_37(p_u_39, 0, false)
                p_u_39.PlayClip("LoadEnd")
            end
        end)
    end
end
return {
    ["Id"] = "PumpShotgun",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.6,
    ["RightShoulder"] = Vector3.new(2.4, -3.6, 1.4),
    ["LeftShoulder"] = Vector3.new(-0.6, -6.2, -1.2),
    ["HandInset"] = 0.12,
    ["AimOffset"] = nil,
    ["AimFov"] = 55,
    ["Cooldown"] = nil,
    ["BobScale"] = 1.1,
    ["SwayScale"] = 1.15,
    ["Clips"] = nil,
    ["OnEquip"] = nil,
    ["OnUse"] = nil,
    ["OnReload"] = nil,
    ["OnUnequip"] = nil,
    ["HoldOffset"] = CFrame.new(1.3, -1.6, -3) * CFrame.Angles(0, 0.022689280275926284, 0) * CFrame.Angles(0.02181661564992912, 0, -0.06981317007977318),
    ["AimOffset"] = CFrame.new(0, -0.82, -1.5),
    ["Cooldown"] = v_u_11.FireInterval,
    ["Clips"] = {
        ["Idle"] = v20,
        ["Equip"] = v21,
        ["Use"] = v22,
        ["LoadStart"] = v24,
        ["Shell"] = v25,
        ["LoadEnd"] = v26
    },
    ["OnEquip"] = function(p_u_45) -- name: OnEquip
        -- upvalues: (copy) v_u_5, (ref) v_u_14, (copy) v_u_30, (copy) v_u_37
        v_u_5.Play("PumpShotgun.Equip")
        v_u_14 = false
        task.defer(function()
            -- upvalues: (ref) v_u_30, (copy) p_u_45, (ref) v_u_37
            v_u_30(p_u_45, 0)
            v_u_37(p_u_45, 0, false)
        end)
    end,
    ["OnUse"] = function(p_u_46) -- name: OnUse
        -- upvalues: (ref) v_u_14, (copy) v_u_7, (copy) v_u_5, (copy) v_u_44, (ref) v_u_13, (copy) v_u_37, (copy) v_u_4, (copy) v_u_10, (copy) v_u_3, (ref) v_u_38, (copy) v_u_12, (copy) v_u_30, (copy) v_u_9
        if v_u_14 then
            return
        elseif v_u_7.GetAmmo("PumpShotgun") <= 0 then
            v_u_5.Play("PumpShotgun.Dry")
            v_u_44(p_u_46)
            return
        else
            v_u_13 = v_u_13 + 1
            if p_u_46 then
                v_u_37(p_u_46, 0, false)
            end
            if v_u_4.FireBullet(p_u_46, "PumpShotgun", 1.5) then
                p_u_46.PlayClip("Use")
                local v47 = p_u_46.Kick
                local v48 = v_u_10:NextNumber(-1, 1)
                v47((Vector3.new(7, v48, 0.35)))
                v_u_3.Impulse(0.6, 0.21, 16)
                v_u_14 = true
                v_u_38 = v_u_38 + 1
                local v_u_49 = v_u_38
                task.delay(0.24, function()
                    -- upvalues: (ref) v_u_38, (copy) v_u_49, (ref) v_u_5, (ref) v_u_12, (ref) v_u_30, (copy) p_u_46, (ref) v_u_9
                    if v_u_38 == v_u_49 then
                        v_u_5.Play("PumpShotgun.PumpBack")
                        v_u_12:Play("pump", 0.12, function(p50)
                            -- upvalues: (ref) v_u_30, (ref) p_u_46, (ref) v_u_9
                            v_u_30(p_u_46, v_u_9.quadIn(p50))
                        end)
                    end
                end)
                task.delay(0.38, function()
                    -- upvalues: (ref) v_u_38, (copy) v_u_49, (ref) v_u_5, (ref) v_u_12, (ref) v_u_30, (copy) p_u_46, (ref) v_u_9
                    if v_u_38 == v_u_49 then
                        v_u_5.Play("PumpShotgun.PumpForward")
                        v_u_12:Play("pump", 0.12, function(p51)
                            -- upvalues: (ref) v_u_30, (ref) p_u_46, (ref) v_u_9
                            v_u_30(p_u_46, 1 - v_u_9.quadOut(p51))
                        end)
                    end
                end)
                task.delay(0.5, function()
                    -- upvalues: (ref) v_u_38, (copy) v_u_49, (ref) v_u_14
                    if v_u_38 == v_u_49 then
                        v_u_14 = false
                    end
                end)
            end
        end
    end,
    ["OnReload"] = v_u_44,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_13, (ref) v_u_38, (copy) v_u_12, (ref) v_u_14, (copy) v_u_7
        v_u_13 = v_u_13 + 1
        v_u_38 = v_u_38 + 1
        v_u_12:Stop()
        v_u_14 = false
        v_u_7.CancelReload("PumpShotgun")
    end
}
