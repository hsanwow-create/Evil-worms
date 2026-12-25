local v_u_1 = game:GetService("ReplicatedStorage")
local v2 = require(v_u_1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.ToolTypes)
local v_u_3 = require(script.Parent.WeaponKit)
local v_u_4 = require(v_u_1:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_5 = require(v_u_1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v6 = v_u_1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_7 = require(v6:WaitForChild("CombatController"))
local v_u_8 = require(v6:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_9 = v2.easing
local v_u_10 = math.rad
local v11 = {}
local v_u_12 = {
    ["Present"] = 0.083,
    ["Grab"] = 0.15,
    ["Unhook"] = 0.208,
    ["Out"] = 0.26,
    ["Drop"] = 0.325,
    ["Pouch"] = 0.417,
    ["Up"] = 0.517,
    ["Hook"] = 0.575,
    ["Seat"] = 0.642,
    ["Tug"] = 0.69,
    ["Back"] = 0.8,
    ["Under"] = 0.75,
    ["Pull"] = 0.825,
    ["LetGo"] = 0.846
}
local function v_u_21(p13, p14) -- name: aimedHold
    -- upvalues: (copy) v_u_10
    local v15 = p13.Hold
    local v16 = v15.Z + 60
    local v17 = v15.X / v16
    local v18 = math.atan(v17)
    local v19 = -(v15.Y + p14 * p13.Scale) / v16
    local v20 = math.atan(v19)
    return CFrame.new(v15) * CFrame.Angles(0, v18, 0) * CFrame.Angles(v20, 0, (v_u_10(p13.Roll or -4)))
end
function v11.Build(p_u_22) -- name: Build
    -- upvalues: (copy) v_u_8, (copy) v_u_12, (copy) v_u_1, (copy) v_u_3, (copy) v_u_9, (copy) v_u_10, (copy) v_u_7, (copy) v_u_5, (copy) v_u_21, (copy) v_u_4
    local v_u_23 = p_u_22.Id
    local v_u_24 = v_u_8.Guns[v_u_23]
    local v25 = "GunTemplate: no CombatConfig.Guns." .. v_u_23
    assert(v_u_24, v25)
    local v26 = p_u_22.Weight or 1
    local v27 = p_u_22.Scale
    local v_u_28 = v_u_24.ReloadTime
    local v_u_29 = table.clone(v_u_12)
    for v30, v31 in p_u_22.ReloadMarks or {} do
        v_u_29[v30] = v31
    end
    local v32 = v_u_1:WaitForChild("Weapons"):WaitForChild(v_u_23, 5) or Instance.new("Tool")
    local v33 = v32:FindFirstChild("Handle") or Instance.new("Part")
    local v34 = v33:FindFirstChild("Muzzle")
    local v35 = v33:FindFirstChild("LeftGrip")
    local v36 = not v34 and 0.2 or v34.Position.Y
    local v37 = not v35 and Vector3.new(0, 0, -1) or v35.Position
    local v_u_38 = p_u_22.Mag
    local v39 = Vector3.new(0, -0.3, -0.5)
    local v40 = Vector3.new(0.1, 0.5, 0.3)
    if v_u_38 then
        local v41 = v32:FindFirstChild(v_u_38.Part or "Magazine")
        v41 = v41
        local v42
        if v41 then
            v42 = v41:FindFirstChild(v_u_38.Joint or "MagazineJoint")
        else
            v42 = v41
        end
        if v41 and v42 then
            v39 = v42.C0.Position
            v40 = v41.Size
        end
    end
    local v_u_43 = v_u_3.NewAnimator()
    local v_u_44 = 0
    local v_u_45 = false
    local function v_u_46() end
    local v_u_47 = Random.new()
    local v48 = {
        ["Looped"] = true,
        ["Keyframes"] = nil,
        ["Keyframes"] = {
            {
                ["Time"] = 1.9 * v26,
                ["Pose"] = {
                    ["Root"] = CFrame.new(0, 0.035 * v26, 0.012) * CFrame.Angles(0.009599310885968814, 0.002617993877991494, -0.006108652381980153)
                },
                ["Easing"] = v_u_9.sineInOut
            },
            {
                ["Time"] = 3.8 * v26,
                ["Pose"] = {},
                ["Easing"] = v_u_9.sineInOut
            }
        }
    }
    local v49 = 0.55 + 0.15 * v26
    local v50 = {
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
                ["Time"] = v49 * 0.45,
                ["Pose"] = {
                    ["Root"] = CFrame.new(0, 0.12, 0.05) * CFrame.Angles(0.06981317007977318, 0.017453292519943295, -0.03490658503988659),
                    ["LeftHand"] = CFrame.new(0, -0.05, 0.04)
                },
                ["Easing"] = v_u_9.cubicOut
            },
            {
                ["Time"] = v49 * 0.62,
                ["Pose"] = {
                    ["Root"] = CFrame.new(0, -0.02, 0.07) * CFrame.Angles(-0.010471975511965976, 0, 0.006981317007977318)
                },
                ["Easing"] = v_u_9.quadOut
            },
            {
                ["Time"] = v49,
                ["Pose"] = {},
                ["Easing"] = v_u_9.sineInOut
            }
        }
    }
    local v51 = p_u_22.Climb or 3
    local v52 = p_u_22.Push or 0.15
    local v53 = {
        ["Keyframes"] = {
            {
                ["Time"] = 0.028 * v26,
                ["Pose"] = {
                    ["Root"] = CFrame.new(0, 0.012, v52 * 0.5),
                    ["Tool"] = CFrame.new(0.005, 0.03, v52) * CFrame.Angles(v_u_10(v51), -0.010471975511965976, -0.024434609527920613)
                },
                ["Easing"] = v_u_9.quadOut
            },
            {
                ["Time"] = 0.07 * v26,
                ["Pose"] = {
                    ["Tool"] = CFrame.new(0, -0.006, v52 * 0.15) * CFrame.Angles(v_u_10(-v51 * 0.15), 0.0017453292519943296, 0.006108652381980153)
                },
                ["Easing"] = v_u_9.quadInOut
            },
            {
                ["Time"] = 0.1 * v26,
                ["Pose"] = {},
                ["Easing"] = v_u_9.sineOut
            }
        }
    }
    local v_u_54
    if p_u_22.Pistol then
        v_u_54 = CFrame.new(-0.5, 0.45, 0.5) * CFrame.Angles(0.20943951023931956, 0.3141592653589793, -0.5235987755982988)
    else
        v_u_54 = CFrame.new(-0.8, 0.7, 0.6) * CFrame.Angles(0.13962634015954636, 0.4188790204786391, -0.4886921905584123)
    end
    local v_u_55
    if p_u_22.Pistol then
        v_u_55 = CFrame.new(-0.4, 0.4, 0.45) * CFrame.Angles(0.13962634015954636, 0.24434609527920614, 0.3490658503988659)
    else
        v_u_55 = CFrame.new(-0.7, 0.6, 0.55) * CFrame.Angles(0.13962634015954636, 0.3490658503988659, 0.6283185307179586)
    end
    local v56 = -v40.Y * 0.32
    local v57 = v39 + Vector3.new(0, v56, 0)
    local v58 = not v_u_38 and Vector3.new(0, -0.5, 0) or v_u_38.Out
    local v_u_59 = CFrame.new((v57 - v37) * v27)
    local v60 = v57 + v58 * 1.15
    local v_u_61 = CFrame.new((v60 - v37) * v27)
    local v_u_62 = v_u_61 * CFrame.new(-0.55, -0.8, 0.45)
    local v_u_63 = v_u_61 * CFrame.new(-0.7, -1.2, 0.8)
    local v64 = v57 + v58 * 0.9
    local v_u_65 = CFrame.new((v64 - v37) * v27)
    local v66 = v57 + v58 * 0.25
    local v_u_67 = CFrame.new((v66 - v37) * v27)
    local v_u_68 = v_u_59 * CFrame.new(0, -0.12, 0)
    local v_u_69 = p_u_22.Bolt
    local v70 = Vector3.new(0, 0, 0)
    if v_u_69 then
        local v71 = v32:FindFirstChild(v_u_69.Part)
        if v71 then
            v71 = v71:FindFirstChild(v_u_69.Joint)
        end
        if v71 then
            v70 = v71.C0.Position
        end
    end
    local v_u_72 = CFrame.new((v70 - v37) * v27)
    local v73 = v70 + (not v_u_69 and Vector3.new(0, 0, 0) or v_u_69.Travel)
    local v_u_74 = CFrame.new((v73 - v37) * v27)
    local v_u_75 = CFrame.new(0.1, v40.Y * 0.32 * v27, 0.04)
    local v_u_76
    if p_u_22.Pistol then
        v_u_76 = CFrame.new(-1.6, 1.4, 0)
    else
        v_u_76 = CFrame.new(-2.8, 3.4, 0)
    end
    local function v96(p77) -- name: reloadKeyframes
        -- upvalues: (copy) v_u_29, (copy) v_u_28, (copy) v_u_54, (copy) v_u_59, (ref) v_u_9, (copy) v_u_61, (copy) v_u_62, (copy) v_u_63, (copy) v_u_65, (copy) v_u_67, (copy) v_u_68, (copy) v_u_55, (copy) v_u_72, (copy) v_u_74, (copy) v_u_76
        local v78 = {}
        local v79 = {
            ["Time"] = v_u_29.Present * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54,
                ["LeftHand"] = v_u_59 * CFrame.new(0, 0.3, 0.2)
            },
            ["Easing"] = v_u_9.cubicOut
        }
        local v80 = {
            ["Time"] = v_u_29.Grab * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54,
                ["LeftHand"] = v_u_59
            },
            ["Easing"] = v_u_9.sineOut
        }
        local v81 = {
            ["Time"] = v_u_29.Unhook * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54 * CFrame.new(0, -0.02, -0.02) * CFrame.Angles(-0.026179938779914945, 0, -0.017453292519943295),
                ["LeftHand"] = v_u_59 * CFrame.new(0, -0.08, 0)
            },
            ["Easing"] = v_u_9.quadInOut
        }
        local v82 = {
            ["Time"] = v_u_29.Out * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54,
                ["LeftHand"] = v_u_61
            },
            ["Easing"] = v_u_9.quadOut
        }
        local v83 = {
            ["Time"] = v_u_29.Drop * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54 * CFrame.Angles(-0.008726646259971648, 0, 0),
                ["LeftHand"] = v_u_62
            },
            ["Easing"] = v_u_9.sineInOut
        }
        local v84 = {
            ["Time"] = v_u_29.Pouch * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54 * CFrame.Angles(-0.017453292519943295, 0, 0),
                ["LeftHand"] = v_u_63
            },
            ["Easing"] = v_u_9.sineInOut
        }
        local v85 = {
            ["Time"] = v_u_29.Up * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54,
                ["LeftHand"] = v_u_65
            },
            ["Easing"] = v_u_9.cubicOut
        }
        local v86 = {
            ["Time"] = v_u_29.Hook * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54,
                ["LeftHand"] = v_u_67
            },
            ["Easing"] = v_u_9.sineInOut
        }
        local v87 = {
            ["Time"] = v_u_29.Seat * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54 * CFrame.new(0, 0.05, 0) * CFrame.Angles(0.05235987755982989, 0, 0.017453292519943295),
                ["LeftHand"] = v_u_59
            },
            ["Easing"] = v_u_9.quadIn
        }
        local v88 = {
            ["Time"] = v_u_29.Tug * v_u_28,
            ["Pose"] = {
                ["Tool"] = v_u_54 * CFrame.new(0, -0.025, 0),
                ["LeftHand"] = v_u_68
            },
            ["Easing"] = v_u_9.quadOut
        }
        __set_list(v78, 1, {v79, v80, v81, v82, v83, v84, v85, v86, v87, v88})
        if p77 then
            local v89 = {
                ["Time"] = v_u_29.Under * v_u_28,
                ["Pose"] = {
                    ["Tool"] = v_u_55,
                    ["LeftHand"] = v_u_72
                },
                ["Easing"] = v_u_9.cubicInOut
            }
            table.insert(v78, v89)
            local v90 = {
                ["Time"] = v_u_29.Pull * v_u_28,
                ["Pose"] = {
                    ["Tool"] = v_u_55 * CFrame.new(0, 0, 0.03),
                    ["LeftHand"] = v_u_74
                },
                ["Easing"] = v_u_9.quadIn
            }
            table.insert(v78, v90)
            local v91 = {
                ["Time"] = v_u_29.LetGo * v_u_28,
                ["Pose"] = {
                    ["Tool"] = v_u_55 * CFrame.new(0, 0.02, -0.05) * CFrame.Angles(0.03490658503988659, 0, 0),
                    ["LeftHand"] = v_u_74 * CFrame.new(0.15, 0.15, 0.05)
                },
                ["Easing"] = v_u_9.quadOut
            }
            table.insert(v78, v91)
        else
            local v92 = {
                ["Time"] = v_u_29.Back * v_u_28,
                ["Pose"] = {
                    ["Tool"] = v_u_54 * CFrame.Angles(-0.03490658503988659, 0, 0.13962634015954636),
                    ["LeftHand"] = CFrame.new(0, -0.15, 0.1)
                },
                ["Easing"] = v_u_9.sineInOut
            }
            table.insert(v78, v92)
        end
        for _, v93 in v78 do
            v93.Pose.LeftShoulder = v_u_76
        end
        local v94 = {
            ["Time"] = v_u_28 - 0.14,
            ["Pose"] = {
                ["Root"] = CFrame.new(0, -0.02, 0.04) * CFrame.Angles(-0.013962634015954637, 0, 0)
            },
            ["Easing"] = v_u_9.cubicOut
        }
        table.insert(v78, v94)
        local v95 = {
            ["Time"] = v_u_28,
            ["Pose"] = {},
            ["Easing"] = v_u_9.sineInOut
        }
        table.insert(v78, v95)
        return v78
    end
    local v_u_97 = v_u_38 and (v_u_38.Part or "Magazine") or "Magazine"
    local v_u_98 = v_u_38 and (v_u_38.Joint or "MagazineJoint") or "MagazineJoint"
    local function v_u_110(p99, p100) -- name: magOffset
        -- upvalues: (ref) v_u_3, (copy) v_u_38, (ref) v_u_10
        local v101 = v_u_3.CopyScale(p99)
        local v102 = v_u_38
        local v103 = CFrame.identity
        if v102.Rock and v102.Pivot then
            local v104 = v102.RockAxis or Vector3.new(1, 0, 0)
            local v105 = v_u_3.About
            local v106 = v102.Pivot * v101
            local v107 = CFrame.fromAxisAngle
            local v108 = v102.Rock
            local v109 = p100 * 3
            v103 = v105(v106, v107(v104, (v_u_10(v108 * math.min(v109, 1)))))
        end
        return CFrame.new(v102.Out * v101 * p100) * v103
    end
    local function v_u_116(p111, p112) -- name: setBolt
        -- upvalues: (copy) v_u_69, (ref) v_u_3, (ref) v_u_10
        if v_u_69 ~= nil then
            local v113 = v_u_3.CopyScale(p111)
            v_u_3.SetJoint(p111, v_u_69.Part, v_u_69.Joint, CFrame.new(v_u_69.Travel * v113 * p112))
            local v114 = v_u_69.Hammer
            if v114 then
                local v115 = CFrame.fromAxisAngle(v114.Axis or Vector3.new(1, 0, 0), (v_u_10(v114.Angle * p112)))
                v_u_3.SetJoint(p111, v114.Part, v114.Joint, v_u_3.About(v114.Pivot * v113, v115))
            end
        end
    end
    local function v_u_156(p_u_117) -- name: startReload
        -- upvalues: (ref) v_u_7, (copy) v_u_23, (ref) v_u_44, (ref) v_u_45, (copy) p_u_22, (copy) v_u_69, (ref) v_u_46, (ref) v_u_5, (copy) v_u_29, (copy) v_u_28, (copy) v_u_38, (copy) v_u_97, (copy) v_u_43, (ref) v_u_9, (ref) v_u_3, (copy) v_u_98, (copy) v_u_110, (copy) v_u_75, (copy) v_u_116
        if v_u_7.Reload(v_u_23) then
            v_u_44 = v_u_44 + 1
            local v_u_118 = v_u_44
            local v119 = v_u_45
            if v119 then
                if p_u_22.ChargeOnEmpty == true then
                    v119 = v_u_69 ~= nil
                else
                    v119 = false
                end
            end
            v_u_46()
            v_u_46 = v_u_5.Timeline({
                { p_u_22.Sounds and p_u_22.Sounds.Out or v_u_23 .. ".MagOut", v_u_29.Unhook * v_u_28 },
                { p_u_22.Sounds and p_u_22.Sounds.In or v_u_23 .. ".MagIn", v_u_29.Seat * v_u_28 },
                v119 and { p_u_22.Sounds and p_u_22.Sounds.Charge or v_u_23 .. ".Cock", v_u_29.LetGo * v_u_28 } or nil
            })
            p_u_117.PlayClip(v119 and "ReloadEmpty" or "Reload")
            if v_u_38 ~= nil then
                task.delay(v_u_29.Grab * v_u_28, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_43, (ref) v_u_29, (ref) v_u_28, (ref) v_u_9, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110
                    local v120
                    if v_u_44 == v_u_118 then
                        v120 = p_u_117.GetPart(v_u_97) ~= nil
                    else
                        v120 = false
                    end
                    if v120 then
                        v_u_43:Play("mag", v_u_29.Unhook * v_u_28 - v_u_29.Grab * v_u_28, function(p121)
                            -- upvalues: (ref) p_u_117, (ref) v_u_97, (ref) v_u_9, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110
                            local v122 = p_u_117
                            local v123 = v_u_97
                            local v124 = 0.12 * v_u_9.quadIn(p121)
                            if v_u_38 ~= nil then
                                v_u_3.SetJoint(v122, v123, v_u_98, (v_u_110(v122, v124)))
                            end
                        end)
                    end
                end)
                task.delay(v_u_29.Unhook * v_u_28, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_3, (ref) v_u_98, (ref) v_u_38, (ref) v_u_110, (ref) v_u_43, (ref) v_u_29, (ref) v_u_28, (ref) v_u_9
                    local v125
                    if v_u_44 == v_u_118 then
                        v125 = p_u_117.GetPart(v_u_97) ~= nil
                    else
                        v125 = false
                    end
                    if v125 then
                        local v126 = p_u_117.GetPart(v_u_97)
                        if v126 then
                            v_u_3.Spare(p_u_117, v_u_97, v_u_98, "MagazineOld")
                            local v127 = p_u_117
                            if v_u_38 ~= nil then
                                v_u_3.SetJoint(v127, "MagazineOld", v_u_98, (v_u_110(v127, 0.12)))
                            end
                            v_u_43:Stop("mag")
                            v_u_43:Play("old", v_u_29.Out * v_u_28 - v_u_29.Unhook * v_u_28, function(p128)
                                -- upvalues: (ref) p_u_117, (ref) v_u_9, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110
                                local v129 = p_u_117
                                local v130 = 0.12 + 0.88 * v_u_9.quadOut(p128)
                                if v_u_38 ~= nil then
                                    v_u_3.SetJoint(v129, "MagazineOld", v_u_98, (v_u_110(v129, v130)))
                                end
                            end)
                            local v131 = p_u_117
                            local v132 = v_u_97
                            if v_u_38 ~= nil then
                                v_u_3.SetJoint(v131, v132, v_u_98, (v_u_110(v131, 0)))
                            end
                            v_u_3.SetShown(v126, false)
                        end
                    else
                        return
                    end
                end)
                task.delay(v_u_29.Out * v_u_28, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_43, (ref) v_u_75
                    local v133
                    if v_u_44 == v_u_118 then
                        v133 = p_u_117.GetPart(v_u_97) ~= nil
                    else
                        v133 = false
                    end
                    if v133 then
                        v_u_43:Stop("old")
                        p_u_117.HoldPart("MagazineOld", "Left", v_u_75)
                    end
                end)
                task.delay(v_u_29.Drop * v_u_28, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_3
                    local v134
                    if v_u_44 == v_u_118 then
                        v134 = p_u_117.GetPart(v_u_97) ~= nil
                    else
                        v134 = false
                    end
                    if v134 then
                        p_u_117.ReleasePart("MagazineOld")
                        local v135 = p_u_117.GetPart("MagazineOld")
                        if v135 then
                            v_u_3.DropCopy(v135, v135.CFrame.UpVector * -6 + v135.CFrame.RightVector * -2, v135.CFrame.RightVector * 4)
                            v135:Destroy()
                        end
                    end
                end)
                task.delay(v_u_29.Pouch * v_u_28 - 0.04, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_3, (ref) v_u_98, (ref) v_u_75
                    local v136
                    if v_u_44 == v_u_118 then
                        v136 = p_u_117.GetPart(v_u_97) ~= nil
                    else
                        v136 = false
                    end
                    if v136 then
                        v_u_3.Spare(p_u_117, v_u_97, v_u_98, "MagazineNew")
                        p_u_117.HoldPart("MagazineNew", "Left", v_u_75)
                    end
                end)
                task.delay(v_u_29.Hook * v_u_28 - 0.08, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_3, (ref) v_u_43, (ref) v_u_98, (ref) v_u_110, (ref) v_u_9
                    local v137
                    if v_u_44 == v_u_118 then
                        v137 = p_u_117.GetPart(v_u_97) ~= nil
                    else
                        v137 = false
                    end
                    if v137 then
                        p_u_117.ReleasePart("MagazineNew")
                        v_u_3.BlendJoint(v_u_43, "new", p_u_117, "MagazineNew", v_u_98, v_u_110(p_u_117, 0.3), 0.08, v_u_9.sineOut)
                    end
                end)
                task.delay(v_u_29.Hook * v_u_28, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_43, (ref) v_u_29, (ref) v_u_28, (ref) v_u_9, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110
                    local v138
                    if v_u_44 == v_u_118 then
                        v138 = p_u_117.GetPart(v_u_97) ~= nil
                    else
                        v138 = false
                    end
                    if v138 then
                        v_u_43:Play("new", v_u_29.Seat * v_u_28 - v_u_29.Hook * v_u_28, function(p139)
                            -- upvalues: (ref) p_u_117, (ref) v_u_9, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110
                            local v140 = p_u_117
                            local v141 = 0.3 * (1 - v_u_9.quadIn(p139))
                            if v_u_38 ~= nil then
                                v_u_3.SetJoint(v140, "MagazineNew", v_u_98, (v_u_110(v140, v141)))
                            end
                        end)
                        task.delay(v_u_29.Seat * v_u_28 - v_u_29.Hook * v_u_28, function()
                            -- upvalues: (ref) v_u_44, (ref) v_u_118, (ref) p_u_117, (ref) v_u_97, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110, (ref) v_u_43
                            local v142
                            if v_u_44 == v_u_118 then
                                v142 = p_u_117.GetPart(v_u_97) ~= nil
                            else
                                v142 = false
                            end
                            if v142 then
                                local v143 = p_u_117.GetPart(v_u_97)
                                if v143 then
                                    local v144 = p_u_117
                                    local v145 = v_u_97
                                    if v_u_38 ~= nil then
                                        v_u_3.SetJoint(v144, v145, v_u_98, (v_u_110(v144, 0)))
                                    end
                                    v_u_3.SetShown(v143, true)
                                end
                                v_u_43:Stop("new")
                                local v146 = p_u_117.GetPart("MagazineNew")
                                if v146 then
                                    v146:Destroy()
                                end
                                p_u_117.Kick(Vector3.new(0.5, 0, 0.02))
                            end
                        end)
                    end
                end)
                if v119 then
                    task.delay(v_u_29.Under * v_u_28, function()
                        -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_43, (ref) v_u_29, (ref) v_u_28, (ref) v_u_116, (ref) v_u_9
                        local v147
                        if v_u_44 == v_u_118 then
                            v147 = p_u_117.GetPart(v_u_97) ~= nil
                        else
                            v147 = false
                        end
                        if v147 then
                            v_u_43:Play("bolt", v_u_29.Pull * v_u_28 - v_u_29.Under * v_u_28, function(p148)
                                -- upvalues: (ref) v_u_116, (ref) p_u_117, (ref) v_u_9
                                v_u_116(p_u_117, v_u_9.quadIn(p148))
                            end)
                        end
                    end)
                    task.delay(v_u_29.Pull * v_u_28 + 0.01, function()
                        -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_45, (ref) v_u_43, (ref) v_u_116, (ref) v_u_9
                        local v149
                        if v_u_44 == v_u_118 then
                            v149 = p_u_117.GetPart(v_u_97) ~= nil
                        else
                            v149 = false
                        end
                        if v149 then
                            v_u_45 = false
                            v_u_43:Play("bolt", 0.045, function(p150)
                                -- upvalues: (ref) v_u_116, (ref) p_u_117, (ref) v_u_9
                                v_u_116(p_u_117, 1 - v_u_9.quadIn(p150))
                            end)
                            p_u_117.Kick(Vector3.new(0.9, -0.2, 0.06))
                        end
                    end)
                end
                task.delay(v_u_28, function()
                    -- upvalues: (ref) v_u_44, (copy) v_u_118, (copy) p_u_117, (ref) v_u_97, (ref) v_u_43, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110, (ref) v_u_45
                    if v_u_44 == v_u_118 then
                        for _, v151 in { "MagazineNew", "MagazineOld" } do
                            p_u_117.ReleasePart(v151)
                            local v152 = p_u_117.GetPart(v151)
                            if not v152 then
                                continue
                            end
                            v152:Destroy()
                        end
                        local v153 = p_u_117.GetPart(v_u_97)
                        if v153 then
                            v_u_43:Stop("mag")
                            local v154 = p_u_117
                            local v155 = v_u_97
                            if v_u_38 ~= nil then
                                v_u_3.SetJoint(v154, v155, v_u_98, (v_u_110(v154, 0)))
                            end
                            v_u_3.SetShown(v153, true)
                        end
                        v_u_45 = false
                    end
                end)
            end
        else
            return
        end
    end
    return {
        ["Id"] = v_u_23,
        ["HoldOffset"] = v_u_21(p_u_22, v36),
        ["ViewmodelScale"] = v27,
        ["RightShoulder"] = p_u_22.RightShoulder,
        ["LeftShoulder"] = p_u_22.LeftShoulder,
        ["HandInset"] = p_u_22.HandInset or 0.12,
        ["AimOffset"] = p_u_22.Aim,
        ["AimFov"] = p_u_22.AimFov or 50,
        ["Scope"] = p_u_22.Scope,
        ["Cooldown"] = v_u_24.FireInterval,
        ["Automatic"] = p_u_22.Automatic,
        ["BobScale"] = 0.9 + 0.2 * v26,
        ["SwayScale"] = 0.95 + 0.2 * v26,
        ["Clips"] = {
            ["Idle"] = v48,
            ["Equip"] = v50,
            ["Use"] = v53,
            ["Reload"] = {
                ["Keyframes"] = v96(false)
            },
            ["ReloadEmpty"] = {
                ["Keyframes"] = v96(true)
            }
        },
        ["OnEquip"] = function(p_u_157) -- name: OnEquip
            -- upvalues: (ref) v_u_44, (ref) v_u_3, (ref) v_u_5, (copy) v_u_23, (ref) v_u_7, (ref) v_u_45, (copy) v_u_97, (copy) v_u_38, (copy) v_u_98, (copy) v_u_110, (copy) v_u_116, (copy) p_u_22
            local v_u_158 = v_u_44
            v_u_3.AfterDraw(p_u_157, 0, function()
                -- upvalues: (ref) v_u_44, (copy) v_u_158
                return v_u_44 == v_u_158
            end, function()
                -- upvalues: (ref) v_u_5, (ref) v_u_23
                v_u_5.Play(v_u_23 .. ".Equip")
            end)
            local v159, v160 = v_u_7.GetAmmo(v_u_23)
            local v161
            if v159 == 0 then
                v161 = not v160
            else
                v161 = false
            end
            v_u_45 = v161
            task.defer(function()
                -- upvalues: (copy) p_u_157, (ref) v_u_97, (ref) v_u_38, (ref) v_u_3, (ref) v_u_98, (ref) v_u_110, (ref) v_u_116
                local v162 = p_u_157
                local v163 = v_u_97
                if v_u_38 ~= nil then
                    v_u_3.SetJoint(v162, v163, v_u_98, (v_u_110(v162, 0)))
                end
                v_u_116(p_u_157, 0)
            end)
            if p_u_22.OnEquip then
                p_u_22.OnEquip(p_u_157)
            end
        end,
        ["OnUse"] = function(p_u_164) -- name: OnUse
            -- upvalues: (ref) v_u_7, (copy) v_u_23, (copy) v_u_24, (ref) v_u_5, (copy) v_u_156, (ref) v_u_3, (copy) p_u_22, (copy) v_u_47, (ref) v_u_4, (copy) v_u_69, (copy) v_u_43, (copy) v_u_116, (ref) v_u_45
            local v165, v166 = v_u_7.GetAmmo(v_u_23)
            if v166 and (not v_u_24.ReloadPerRound or v165 <= 0) then
                return
            elseif v165 <= 0 then
                if not v_u_24.Heat then
                    v_u_5.Play(v_u_23 .. ".Dry")
                    v_u_156(p_u_164)
                end
            elseif v_u_3.FireBullet(p_u_164, v_u_23, p_u_22.FlashSize or 1, p_u_22.FlashEffect) then
                p_u_164.PlayClip("Use")
                local v167 = p_u_22.Kick
                local v168 = p_u_164.Kick
                local v169 = v167.Pitch
                local v170 = v_u_47:NextNumber(v167.YawMin, v167.YawMax)
                local v171 = v167.Back
                v168((Vector3.new(v169, v170, v171)))
                if p_u_22.Shake then
                    v_u_4.Impulse(p_u_22.Shake, 0.12 + p_u_22.Shake * 0.12, 16)
                end
                if v_u_69 and v_u_69.CycleOnFire then
                    v_u_43:Play("bolt", 0.07, function(p172)
                        -- upvalues: (ref) v_u_116, (copy) p_u_164
                        local v173 = v_u_116
                        local v174 = p_u_164
                        local v175
                        if p172 < 0.4 then
                            v175 = p172 / 0.4 * 0.9
                        else
                            v175 = 0.9 * (1 - (p172 - 0.4) / 0.6)
                        end
                        v173(v174, v175)
                    end)
                end
                if v_u_7.GetAmmo(v_u_23) == 0 then
                    v_u_45 = true
                end
                if p_u_22.OnFire then
                    p_u_22.OnFire(p_u_164)
                end
            end
        end,
        ["OnReload"] = v_u_156,
        ["OnUnequip"] = function() -- name: OnUnequip
            -- upvalues: (ref) v_u_46, (ref) v_u_44, (copy) v_u_43, (ref) v_u_7, (copy) v_u_23, (copy) p_u_22
            v_u_46()
            v_u_44 = v_u_44 + 1
            v_u_43:Stop()
            v_u_7.CancelReload(v_u_23)
            if p_u_22.OnUnequip then
                p_u_22.OnUnequip()
            end
        end
    }
end
return v11
