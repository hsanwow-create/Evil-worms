local v1 = require(script.Parent:WaitForChild("NukeShared"))
local v2 = Color3.fromRGB
local v3 = v1.F
local v4 = v1.cloud
local v5 = v1.disc
local v6 = v1.flatRing
local v7 = v1.flames
local v8 = {
    { 0, v2(255, 214, 110) },
    { 0.07, v2(246, 128, 44) },
    { 0.15, v2(164, 58, 36) },
    { 0.27, v2(82, 50, 46) },
    { 0.5, v2(70, 60, 60) },
    { 1, v2(132, 126, 124) }
}
local v9 = {
    { 0, v2(255, 240, 170) },
    { 0.12, v2(255, 196, 80) },
    { 0.28, v2(255, 138, 44) },
    { 0.5, v2(214, 72, 34) },
    { 0.68, v2(116, 48, 38) },
    { 1, v2(92, 76, 74) }
}
local v10 = {
    { 0, v2(255, 196, 96) },
    { 0.12, v2(232, 104, 42) },
    { 0.3, v2(140, 62, 44) },
    { 0.5, v2(92, 68, 62) },
    { 1, v2(134, 126, 122) }
}
local v11 = {
    { 0, v2(255, 226, 180) },
    { 0.15, v2(226, 200, 164) },
    { 0.5, v2(196, 176, 150) },
    { 1, v2(176, 166, 154) }
}
local v12 = {
    { 0, v2(255, 246, 190) },
    { 0.2, v2(255, 198, 80) },
    { 0.45, v2(250, 126, 42) },
    { 0.7, v2(196, 62, 34) },
    { 1, v2(86, 50, 46) }
}
local v13 = {
    { 0, v2(255, 190, 120) },
    { 0.12, v2(176, 142, 108) },
    { 0.5, v2(148, 124, 100) },
    { 1, v2(158, 146, 132) }
}
local v14 = {
    { 0, v2(255, 190, 80) },
    { 0.35, v2(255, 214, 104) },
    { 0.7, v2(255, 158, 52) },
    { 1, v2(214, 84, 36) }
}
local v15 = {
    { 0, 0 },
    { 0.6, 0.05 },
    { 1, 1 }
}
local v16 = {}
local v17, v18 = v1.star(40)
local v19 = {
    ["Light"] = {
        ["Range"] = 60,
        ["Brightness"] = 4.5,
        ["Color"] = nil,
        ["Time"] = 1.8,
        ["Color"] = v2(255, 160, 80)
    },
    ["Emitters"] = {
        v17,
        v18,
        v1.streaks(14, { 130, 220 }, 16),
        v6(v3.ShockRing, 0.6, 8, 58, {
            { 0, v2(255, 236, 190) },
            { 1, v2(255, 120, 48) }
        }, {
            ["LightEmission"] = 0.8,
            ["Brightness"] = 2,
            ["Flipbook"] = nil,
            ["Flipbook"] = v3.ONE
        }),
        v6(v1.DUSTRING, 1.3, 10, 60, v2(222, 204, 176), {
            ["Delay"] = 0.1
        }),
        v7(v1.PUFF, 8, { 0.7, 1.1 }, { 30, 66 }, 62, 20, v3.FY, {
            ["LightEmission"] = 0.4
        }),
        v4(12, { 0.9, 1.5 }, { 14, 54 }, 72, 10, 21, v12, {
            ["Drag"] = 3,
            ["ZOffset"] = 1,
            ["LightEmission"] = 0.15,
            ["Brightness"] = 1.35,
            ["RotSpeed"] = nil,
            ["RotSpeed"] = { -50, 50 }
        }),
        v7(v3.Tongue, 8, { 0.6, 1 }, { 40, 72 }, 60, 20, v3.FR, {
            ["ZOffset"] = 0.5,
            ["Rotation"] = nil,
            ["Rotation"] = { -30, 30 }
        }),
        v1.rocks(14, { 60, 105 }, 2.4, { 1.3, 2.2 }),
        v1.sparks(20, { 90, 170 }, 1.7, { 0.8, 1.5 })
    }
}
v16.Nuke2Burst = v19
local v20 = {
    ["Emitters"] = { v5(26, { 3.2, 4 }, { 37, 42 }, 3, 6, 15, v11, {
            ["LightInfluence"] = 0.35,
            ["Transparency"] = nil,
            ["ZOffset"] = 2,
            ["Transparency"] = v15
        }), v5(12, { 2.9, 3.7 }, { 14, 34 }, 9, 6, 15, v13, {
            ["LightInfluence"] = 0.35,
            ["ZOffset"] = 3
        }) }
}
v16.Nuke2Dust = v20
local v21 = {
    ["Emitters"] = {
        v4(15, { 3.4, 4.2 }, { 3, 42 }, 4, 9, 18, v10, {
            ["Drag"] = 2.6,
            ["Transparency"] = nil,
            ["Acceleration"] = Vector3.new(0, 3, 0),
            ["Transparency"] = v15
        }),
        v4(7, { 2.2, 3 }, { 10, 40 }, 5, 7, 14, v9, {
            ["Drag"] = 2.6,
            ["ZOffset"] = 1,
            ["LightEmission"] = 0.15,
            ["Brightness"] = 1.3
        }),
        v7(v3.Tongue, 8, { 0.8, 1.2 }, { 14, 32 }, 13, 13, v3.FO, {
            ["Delay"] = 0.5,
            ["Drag"] = 0.4,
            ["ZOffset"] = 2,
            ["Rotation"] = nil,
            ["RotSpeed"] = nil,
            ["Rotation"] = { -12, 12 },
            ["RotSpeed"] = { -10, 10 }
        }),
        v7(v3.Lick, 9, { 0.9, 1.3 }, { 16, 32 }, 7, 10, v3.FY, {
            ["Delay"] = 0.95,
            ["Drag"] = 0.4,
            ["ZOffset"] = 2.5
        }),
        v1.embers(14, { 2.4, 4 }, 60, { 20, 50 }, 0.4)
    }
}
v16.Nuke2Stem = v21
local v22 = {
    ["Emitters"] = {
        v4(22, { 3.6, 4.5 }, { 25, 29 }, 88, 10, 22, v8, {
            ["Drag"] = 2.4,
            ["ZOffset"] = 3,
            ["Transparency"] = nil,
            ["Acceleration"] = Vector3.new(0, 3, 0),
            ["Transparency"] = v15
        }),
        v5(17, { 2.6, 4.1 }, { 22, 39 }, 7, 9, 18, v9, {
            ["Drag"] = 2.4,
            ["ZOffset"] = 4,
            ["LightEmission"] = 0.15,
            ["Brightness"] = 1.35,
            ["Acceleration"] = Vector3.new(0, 2, 0)
        }),
        v5(5, { 2.8, 3.6 }, { 28, 40 }, 14, 4, 9, v8, {
            ["Drag"] = 2.4,
            ["ZOffset"] = 6,
            ["Transparency"] = nil,
            ["Acceleration"] = Vector3.new(0, 2, 0),
            ["Transparency"] = v15
        }),
        v7(v3.Lick, 10, { 0.9, 1.4 }, { 30, 40 }, { 12, 180 }, 12, v3.FO, {
            ["Direction"] = "Front",
            ["Delay"] = 0.15,
            ["Drag"] = 2,
            ["Acceleration"] = Vector3.new(0, 16, 0),
            ["ZOffset"] = 5
        }),
        v7(v3.Lick, 9, { 1, 1.6 }, { 26, 38 }, { 14, 180 }, 12, v3.FR, {
            ["Direction"] = "Front",
            ["Delay"] = 1.1,
            ["Drag"] = 2,
            ["Acceleration"] = Vector3.new(0, 14, 0),
            ["ZOffset"] = 5
        }),
        v7(v3.Lick, 8, { 1, 1.7 }, { 22, 30 }, { 60, 180 }, 9, v14, {
            ["Direction"] = "Front",
            ["Delay"] = 0.55,
            ["Drag"] = 2.4,
            ["ZOffset"] = 7,
            ["LightEmission"] = 0,
            ["Brightness"] = 1.25
        })
    }
}
v16.Nuke2Cap = v22
local v23 = {
    ["Emitters"] = { v5(18, { 1.4, 1.9 }, { 29, 32 }, 1.5, 3, 7.5, v1.VAPOUR, {
            ["ZOffset"] = 14,
            ["Transparency"] = nil,
            ["Transparency"] = {
                { 0, 1 },
                { 0.12, 0.3 },
                { 0.5, 0.35 },
                { 1, 1 }
            }
        }) }
}
v16.Nuke2Collar = v23
return {
    ["Effects"] = v16,
    ["Blast"] = {
        ["Radius"] = 28,
        ["Stages"] = nil,
        ["Comets"] = 7,
        ["CometSpeed"] = 72,
        ["CometWidth"] = 1.8,
        ["Fires"] = 5,
        ["FireFor"] = 3,
        ["Flash"] = 0.55,
        ["FlashRange"] = 200,
        ["Shake"] = 1.5,
        ["ShakeRange"] = 220,
        ["ShakeFor"] = 1.2,
        ["Thump"] = 0,
        ["Pitch"] = 0.62,
        ["Rumbles"] = 1,
        ["Stages"] = {
            {
                ["At"] = 0,
                ["Name"] = "Nuke2Burst",
                ["Up"] = 1.5
            },
            {
                ["At"] = 0.06,
                ["Name"] = "Nuke2Dust",
                ["Up"] = 3
            },
            {
                ["At"] = 0.08,
                ["Name"] = "Nuke2Stem",
                ["Up"] = 2
            },
            {
                ["At"] = 0.38,
                ["Name"] = "Nuke2Cap",
                ["Up"] = 30
            },
            {
                ["At"] = 0.95,
                ["Name"] = "Nuke2Collar",
                ["Up"] = 20
            }
        }
    }
}
