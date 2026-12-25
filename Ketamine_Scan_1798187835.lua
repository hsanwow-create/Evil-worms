local v1 = require(script.Parent:WaitForChild("NukeShared"))
local v2 = Color3.fromRGB
local v3 = v1.F
local v4 = v1.cloud
local v5 = v1.disc
local v6 = v1.flatRing
local v7 = v1.flames
local v8 = v1.layer
local v9 = {
    { 0, v2(255, 236, 160) },
    { 0.08, v2(255, 176, 70) },
    { 0.2, v2(236, 98, 40) },
    { 0.36, v2(154, 60, 42) },
    { 0.52, v2(98, 68, 64) },
    { 1, v2(132, 124, 122) }
}
local v10 = {
    { 0, v2(240, 120, 50) },
    { 0.1, v2(130, 62, 46) },
    { 0.25, v2(74, 56, 56) },
    { 0.6, v2(88, 80, 82) },
    { 1, v2(146, 140, 140) }
}
local v11 = {
    { 0, v2(255, 250, 205) },
    { 0.12, v2(255, 216, 108) },
    { 0.27, v2(255, 166, 58) },
    { 0.42, v2(238, 108, 42) },
    { 0.54, v2(196, 76, 40) },
    { 0.66, v2(120, 62, 52) },
    { 0.8, v2(98, 82, 80) },
    { 1, v2(120, 112, 110) }
}
local v12 = {
    { 0, v2(255, 190, 100) },
    { 0.1, v2(190, 110, 76) },
    { 0.3, v2(150, 130, 122) },
    { 1, v2(186, 180, 178) }
}
local v13 = {
    { 0, v2(255, 178, 84) },
    { 0.08, v2(206, 88, 44) },
    { 0.2, v2(104, 62, 54) },
    { 0.45, v2(80, 70, 70) },
    { 1, v2(140, 134, 132) }
}
local v14 = {
    { 0, v2(255, 206, 140) },
    { 0.1, v2(206, 162, 116) },
    { 0.35, v2(166, 140, 114) },
    { 1, v2(176, 166, 154) }
}
local v15 = {
    { 0, v2(232, 150, 84) },
    { 0.15, v2(150, 112, 86) },
    { 0.5, v2(122, 104, 92) },
    { 1, v2(160, 150, 142) }
}
local v16 = {
    { 0, v2(255, 170, 70) },
    { 0.3, v2(240, 96, 36) },
    { 0.7, v2(150, 44, 30) },
    { 1, v2(80, 50, 48) }
}
local v17 = {
    { 0, v2(255, 226, 130) },
    { 0.12, v2(255, 160, 56) },
    { 0.3, v2(230, 86, 36) },
    { 0.5, v2(140, 52, 38) },
    { 1, v2(84, 62, 60) }
}
local v18 = {
    { 0, v2(255, 252, 220) },
    { 0.2, v2(255, 224, 110) },
    { 0.42, v2(255, 158, 54) },
    { 0.65, v2(214, 78, 36) },
    { 1, v2(96, 58, 54) }
}
local v19 = {
    { 0, v2(255, 236, 160) },
    { 0.15, v2(255, 176, 70) },
    { 0.35, v2(238, 114, 44) },
    { 0.55, v2(172, 70, 44) },
    { 0.8, v2(108, 74, 66) },
    { 1, v2(128, 118, 116) }
}
local v20 = {}
local v21, v22 = v1.star(84)
v20.Nuke3Flash = {
    ["Emitters"] = { v21, v22, v8(v1.streaks(18, { 130, 280 }, 20), {
            ["Spread"] = 115
        }) }
}
local v23 = {
    ["Light"] = {
        ["Range"] = 60,
        ["Brightness"] = 6,
        ["Color"] = nil,
        ["Time"] = 2.4,
        ["Color"] = v2(255, 176, 100)
    }
}
local v24 = {}
local v25 = v6(v3.ShockRing, 0.8, 10, 100, {
    { 0, v2(255, 242, 210) },
    { 1, v2(255, 126, 50) }
}, {
    ["LightEmission"] = 0.8,
    ["Brightness"] = 2,
    ["Flipbook"] = nil,
    ["Flipbook"] = v3.ONE
})
local v26 = v6(v1.THIN, 1.1, 10, 190, v2(255, 244, 226), {
    ["Delay"] = 0.1,
    ["Transparency"] = nil,
    ["Transparency"] = {
        { 0, 0.2 },
        { 1, 1 }
    }
})
local v27 = v4(11, { 1.7, 2.3 }, { 56, 88 }, 74, 14, 30, v17, {
    ["Drag"] = 3,
    ["ZOffset"] = 1
})
local v28 = v4(11, { 1.7, 2.3 }, { 20, 48 }, 86, 12, 26, v18, {
    ["Drag"] = 3,
    ["ZOffset"] = 2
})
local v29 = v7(v3.Curl, 7, { 0.9, 1.5 }, { 30, 90 }, 78, 24, v3.FO, {
    ["ZOffset"] = 3
})
__set_list(v24, 1, {v25, v26, v27, v28, v4(12, { 1.8, 2.6 }, { 84, 124 }, 72, 7, 18, v10, {
    ["Drag"] = 3,
    ["ZOffset"] = 1.5
}), v29, v1.rocks(14, { 55, 95 }, 4.2, { 1.8, 2.6 }), v1.sparks(24, { 130, 240 }, 2.6, { 1, 1.9 })})
v23.Emitters = v24
v20.Nuke3Burst = v23
v20.Nuke3Wall = {
    ["Emitters"] = { v5(26, { 5.4, 6.8 }, { 54, 66 }, 4, 12, 25, v14, {
            ["LightInfluence"] = 0.4
        }), v5(18, { 5.2, 6.6 }, { 36, 64 }, 0, 8, 18, v15, {
            ["LightInfluence"] = 0.4,
            ["ZOffset"] = 1
        }) }
}
local v30 = {}
local v31 = {}
local v32 = v4(24, { 5.8, 7.2 }, { 6, 62 }, 6, 16, 28, v13, {
    ["Drag"] = 1.7,
    ["ZOffset"] = -0.4,
    ["Acceleration"] = Vector3.new(0, 2, 0)
})
local v33 = v7(v3.Curl, 12, { 1.6, 2.6 }, { 8, 70 }, 5, 20, v3.FO, {
    ["Drag"] = 1.7
})
local v34 = v7(v3.Curl, 10, { 1.4, 2.4 }, { 10, 60 }, 9, 15, v16, {
    ["Drag"] = 1.7,
    ["Delay"] = 1.3,
    ["ZOffset"] = 3
})
__set_list(v31, 1, {v32, v4(12, { 5.4, 6.6 }, { 14, 26 }, 66, 16, 28, v13, {
    ["Drag"] = 2,
    ["ZOffset"] = 0.2
}), v33, v34, v4(8, { 4, 5 }, { 66, 78 }, 9, 16, 34, v9, {
    ["Drag"] = 1.7,
    ["ZOffset"] = 0.4
})})
v30.Emitters = v31
v20.Nuke3Stem = v30
local v35 = {}
local v36 = {}
local v37 = v4(15, { 6, 7 }, { 28, 40 }, 54, 18, 38, v10, {
    ["ZOffset"] = 22,
    ["Acceleration"] = Vector3.new(0, 4, 0)
})
local v38 = v4(12, { 6, 7 }, { 42, 52 }, 46, 10, 22, v12, {
    ["ZOffset"] = 23,
    ["Acceleration"] = Vector3.new(0, 4, 0)
})
local v39 = v7(v3.Curl, 12, { 1.6, 2.6 }, { 24, 46 }, { 14, 180 }, 22, v3.FO, {
    ["Direction"] = "Front",
    ["Drag"] = 2,
    ["ZOffset"] = 26
})
__set_list(v36, 1, {v37, v38, v5(22, { 5.6, 6.8 }, { 38, 46 }, 10, 16, 32, v9, {
    ["Drag"] = 2.3,
    ["ZOffset"] = 25,
    ["Acceleration"] = Vector3.new(0, 4, 0)
}), v39, v4(9, { 6, 7 }, { 20, 34 }, 88, 14, 28, v10, {
    ["ZOffset"] = 25.5,
    ["Acceleration"] = Vector3.new(0, 4, 0)
}), v7(v3.Curl, 9, { 1.4, 2.2 }, { 26, 48 }, { 16, 180 }, 17, v16, {
    ["Direction"] = "Front",
    ["Drag"] = 2,
    ["Delay"] = 1.5,
    ["ZOffset"] = 27,
    ["Acceleration"] = Vector3.new(0, 4, 0)
})})
v35.Emitters = v36
v20.Nuke3Cap = v35
local v40 = {
    ["Light"] = {
        ["Range"] = 60,
        ["Brightness"] = 5,
        ["Color"] = nil,
        ["Time"] = 3.5,
        ["Color"] = v2(255, 140, 70)
    },
    ["Emitters"] = { v5(11, { 5.4, 6.6 }, { 16, 36 }, 6, 12, 22, v11, {
            ["ZOffset"] = 24,
            ["Acceleration"] = Vector3.new(0, 4, 0),
            ["LightEmission"] = 0.15
        }), v5(7, { 5, 6.4 }, { 28, 50 }, 10, 8, 14, v19, {
            ["ZOffset"] = 24.4,
            ["Acceleration"] = Vector3.new(0, 4, 0)
        }) }
}
v20.Nuke3Under = v40
local v41 = {
    ["Emitters"] = { v5(20, { 3, 4 }, { 54, 58 }, 2, 6, 14, v1.VAPOUR, {
            ["ZOffset"] = 20,
            ["Transparency"] = nil,
            ["Transparency"] = {
                { 0, 0.1 },
                { 0.5, 0.3 },
                { 1, 1 }
            }
        }) }
}
v20.Nuke3Collar = v41
local v42 = {
    ["Emitters"] = {
        {
            ["Texture"] = nil,
            ["Emit"] = 26,
            ["Lifetime"] = nil,
            ["Speed"] = nil,
            ["Spread"] = nil,
            ["Direction"] = "Front",
            ["Drag"] = 1.6,
            ["Acceleration"] = Vector3.new(0, -9, 0),
            ["Size"] = nil,
            ["Color"] = nil,
            ["LightEmission"] = 0.7,
            ["Brightness"] = 2.2,
            ["Rotation"] = nil,
            ["RotSpeed"] = nil,
            ["ZOffset"] = 28,
            ["Texture"] = v1.PETAL,
            ["Lifetime"] = { 3.6, 5.4 },
            ["Speed"] = { 30, 100 },
            ["Spread"] = { 40, 180 },
            ["Size"] = {
                { 0, 0 },
                { 0.1, 1.7 },
                { 0.8, 1.2 },
                { 1, 0 }
            },
            ["Color"] = {
                { 0, v2(255, 224, 130) },
                { 0.5, v2(255, 130, 46) },
                { 1, v2(170, 48, 30) }
            },
            ["Rotation"] = { 0, 360 },
            ["RotSpeed"] = { -200, 200 }
        },
        {
            ["Texture"] = nil,
            ["Emit"] = 14,
            ["Lifetime"] = nil,
            ["Speed"] = nil,
            ["Spread"] = nil,
            ["Direction"] = "Front",
            ["Drag"] = 2,
            ["Acceleration"] = Vector3.new(0, -13, 0),
            ["Size"] = nil,
            ["Color"] = nil,
            ["Rotation"] = nil,
            ["RotSpeed"] = nil,
            ["ZOffset"] = 28,
            ["Texture"] = v1.PETAL,
            ["Lifetime"] = { 3.6, 4.6 },
            ["Speed"] = { 30, 90 },
            ["Spread"] = { 20, 180 },
            ["Size"] = {
                { 0, 0 },
                { 0.15, 2.4 },
                { 0.8, 2 },
                { 1, 0 }
            },
            ["Color"] = v2(96, 88, 86),
            ["Rotation"] = { 0, 360 },
            ["RotSpeed"] = { -160, 160 }
        }
    }
}
v20.Nuke3Ash = v42
local v43 = {
    ["Emitters"] = {
        {
            ["Texture"] = nil,
            ["Emit"] = 1,
            ["Lifetime"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 90,
            ["Size"] = nil,
            ["Transparency"] = nil,
            ["Color"] = nil,
            ["LightEmission"] = 1,
            ["Brightness"] = 0.8,
            ["Rotation"] = nil,
            ["ZOffset"] = 23.5,
            ["Flipbook"] = nil,
            ["Texture"] = v1.CLOUD,
            ["Lifetime"] = { 0.12, 0.24 },
            ["Speed"] = { 10, 50 },
            ["Size"] = {
                { 0, 26 },
                { 1, 22 }
            },
            ["Transparency"] = {
                { 0, 0.75 },
                { 1, 1 }
            },
            ["Color"] = v2(140, 146, 235),
            ["Rotation"] = { 0, 360 },
            ["Flipbook"] = v3.ONE
        }
    }
}
v20.Nuke3Flicker = v43
local v44 = {
    ["Time"] = 0.24,
    ["Pool"] = 20,
    ["Beams"] = nil,
    ["Beams"] = {
        {
            ["Texture"] = nil,
            ["Width"] = 0.9,
            ["Color"] = nil,
            ["Brightness"] = 6,
            ["LightEmission"] = 1,
            ["ZOffset"] = 30.2,
            ["Fade"] = 0.7,
            ["Texture"] = v1.CORE,
            ["Color"] = v2(255, 255, 255)
        },
        {
            ["Texture"] = nil,
            ["Stretch"] = true,
            ["TextureLength"] = 1,
            ["Speed"] = 3,
            ["Width"] = 6,
            ["Color"] = nil,
            ["Brightness"] = 5,
            ["LightEmission"] = 1,
            ["ZOffset"] = 30.1,
            ["Fade"] = 1,
            ["Texture"] = v1.BOLT,
            ["Color"] = v2(170, 206, 255)
        }
    }
}
v20.NukeBolt = v44
local v_u_45 = Random.new()
local function v_u_66(p46, p47, p48) -- name: strike
    -- upvalues: (copy) v_u_45
    local v49 = workspace.CurrentCamera.CFrame.Position - p46
    local v50 = v49.X
    local v51 = v49.Z
    local v52 = Vector3.new(v50, 0, v51)
    local v53 = v52.Magnitude <= 1 and Vector3.new(0, 0, 1) or v52.Unit
    local v54 = v53:Cross(Vector3.new(0, 1, 0)) * (p48 % 2 == 0 and 1 or -1)
    local v55 = p46 + v53 * 14 + v54 * v_u_45:NextNumber(2, 14)
    local v56 = v_u_45:NextNumber(62, 74)
    local v57 = v55 + Vector3.new(0, v56, 0)
    local v58
    if p48 % 3 == 0 then
        local v59 = p46 + v53 * 10 + v54 * v_u_45:NextNumber(0, 6)
        local v60 = v_u_45:NextNumber(16, 28)
        v58 = v59 + Vector3.new(0, v60, 0)
    else
        local v61 = v57 - v54 * v_u_45:NextNumber(16, 28)
        local v62 = v_u_45:NextNumber(8, 24)
        v58 = v61 - Vector3.new(0, v62, 0)
    end
    p47.Play("Nuke3Flicker", CFrame.new(v57))
    local v63 = v57
    for v64 = 1, 5 do
        local v65
        if v64 == 5 then
            v65 = v58
        else
            v65 = v57:Lerp(v58, v64 / 5) + v_u_45:NextUnitVector() * 4
        end
        p47.Laser("NukeBolt", v63, v65)
        v63 = v65
    end
end
return {
    ["Effects"] = v20,
    ["Blast"] = {
        ["Radius"] = 40,
        ["Stages"] = nil,
        ["Comets"] = 11,
        ["CometSpeed"] = 80,
        ["CometWidth"] = 3.6,
        ["Fires"] = 8,
        ["FireFor"] = 5,
        ["Flash"] = 0.85,
        ["FlashRange"] = 320,
        ["Shake"] = 2,
        ["ShakeRange"] = 340,
        ["ShakeFor"] = 1.9,
        ["Thump"] = 2.2,
        ["Pitch"] = 0.5,
        ["Rumbles"] = 3,
        ["Extra"] = nil,
        ["Stages"] = {
            {
                ["At"] = 0,
                ["Name"] = "Nuke3Flash",
                ["Up"] = 12
            },
            {
                ["At"] = 0,
                ["Name"] = "Nuke3Burst",
                ["Up"] = 2
            },
            {
                ["At"] = 0.1,
                ["Name"] = "Nuke3Wall",
                ["Up"] = 5
            },
            {
                ["At"] = 0.12,
                ["Name"] = "Nuke3Stem",
                ["Up"] = 3
            },
            {
                ["At"] = 0.9,
                ["Name"] = "Nuke3Cap",
                ["Up"] = 53
            },
            {
                ["At"] = 0.95,
                ["Name"] = "Nuke3Under",
                ["Up"] = 43
            },
            {
                ["At"] = 0.95,
                ["Name"] = "Nuke3Collar",
                ["Up"] = 35
            },
            {
                ["At"] = 1.4,
                ["Name"] = "Nuke3Ash",
                ["Up"] = 58
            },
            {
                ["At"] = 1.5,
                ["Name"] = "Nuke3Flicker",
                ["Up"] = 60
            }
        },
        ["Extra"] = function(p67, p68) -- name: Extra
            -- upvalues: (copy) v_u_45, (copy) v_u_66
            for v69 = 1, 8 do
                task.delay(v69 * 0.36 + 1.3 + v_u_45:NextNumber(0, 0.22), v_u_66, p67, p68, v69)
            end
        end
    }
}
