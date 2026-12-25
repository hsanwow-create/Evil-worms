local v_u_1 = Color3.fromRGB
local v_u_2 = {
    ["Lick"] = "rbxassetid://11534281007",
    ["Curl"] = "rbxassetid://16676544947",
    ["Tongue"] = "rbxassetid://93312079157280",
    ["ShockRing"] = "rbxassetid://17155981368",
    ["Rocks"] = "rbxassetid://12111686783",
    ["ONE"] = nil,
    ["RND2"] = nil,
    ["FY"] = nil,
    ["FO"] = nil,
    ["FR"] = nil,
    ["ONE"] = {
        ["Layout"] = "Grid4x4",
        ["Mode"] = "OneShot"
    },
    ["RND2"] = {
        ["Layout"] = "Grid2x2",
        ["Random"] = true
    },
    ["FY"] = {
        { 0, v_u_1(255, 250, 215) },
        { 0.3, v_u_1(255, 228, 120) },
        { 0.7, v_u_1(255, 192, 64) },
        { 1, v_u_1(244, 142, 44) }
    },
    ["FO"] = {
        { 0, v_u_1(255, 196, 90) },
        { 0.25, v_u_1(255, 150, 48) },
        { 0.6, v_u_1(232, 88, 32) },
        { 0.85, v_u_1(150, 50, 34) },
        { 1, v_u_1(90, 56, 52) }
    },
    ["FR"] = {
        { 0, v_u_1(250, 110, 48) },
        { 0.4, v_u_1(218, 52, 30) },
        { 0.75, v_u_1(140, 30, 26) },
        { 1, v_u_1(74, 44, 44) }
    }
}
local v_u_3 = {
    { 0, v_u_1(255, 250, 225) },
    { 0.35, v_u_1(255, 214, 110) },
    { 1, v_u_1(255, 120, 40) }
}
local v4 = {
    { 0, v_u_1(255, 240, 170) },
    { 0.1, v_u_1(255, 190, 78) },
    { 0.24, v_u_1(240, 104, 40) },
    { 0.4, v_u_1(150, 58, 42) },
    { 0.58, v_u_1(92, 74, 72) },
    { 1, v_u_1(136, 130, 128) }
}
local v5 = {
    { 0, v_u_1(255, 178, 84) },
    { 0.08, v_u_1(206, 88, 44) },
    { 0.2, v_u_1(112, 70, 60) },
    { 0.45, v_u_1(84, 76, 76) },
    { 1, v_u_1(140, 134, 132) }
}
local v6 = {
    { 0, v_u_1(210, 178, 138) },
    { 0.3, v_u_1(164, 142, 116) },
    { 1, v_u_1(150, 142, 132) }
}
local v7 = v_u_1(240, 240, 238)
local v_u_8 = {
    { 0, 0 },
    { 0.7, 0.1 },
    { 1, 1 }
}
local function v_u_20(p9, p10, p11, p12, p13, p14, p15, p16) -- name: cloud
    -- upvalues: (copy) v_u_8, (copy) v_u_2
    local v17 = {
        ["Texture"] = "rbxassetid://17077939650",
        ["Emit"] = nil,
        ["Lifetime"] = nil,
        ["Speed"] = nil,
        ["Spread"] = nil,
        ["Direction"] = "Top",
        ["Drag"] = 2,
        ["Size"] = nil,
        ["Transparency"] = nil,
        ["Color"] = nil,
        ["Rotation"] = nil,
        ["RotSpeed"] = nil,
        ["Flipbook"] = nil,
        ["Emit"] = p9,
        ["Lifetime"] = p10,
        ["Speed"] = p11,
        ["Spread"] = p12,
        ["Size"] = {
            { 0, p13 },
            { 0.25, p13 + (p14 - p13) * 0.7 },
            { 1, p14 }
        },
        ["Transparency"] = v_u_8,
        ["Color"] = p15,
        ["Rotation"] = { -28, 28 },
        ["RotSpeed"] = { -14, 14 },
        ["Flipbook"] = v_u_2.ONE
    }
    for v18, v19 in p16 or {} do
        v17[v18] = v19
    end
    return v17
end
local function v32(p21, p22, p23, p24, p25, p26, p27, p28) -- name: flames
    -- upvalues: (copy) v_u_2
    local v29 = {
        ["Texture"] = nil,
        ["Emit"] = nil,
        ["Lifetime"] = nil,
        ["Speed"] = nil,
        ["Spread"] = nil,
        ["Direction"] = "Top",
        ["Drag"] = 3,
        ["Size"] = nil,
        ["Transparency"] = nil,
        ["Color"] = nil,
        ["LightEmission"] = 0.25,
        ["Brightness"] = 1.6,
        ["ZOffset"] = 1.5,
        ["Rotation"] = nil,
        ["RotSpeed"] = nil,
        ["Flipbook"] = nil,
        ["Texture"] = p21,
        ["Emit"] = p22,
        ["Lifetime"] = p23,
        ["Speed"] = p24,
        ["Spread"] = p25,
        ["Size"] = {
            { 0, p26 * 0.4 },
            { 0.35, p26 },
            { 1, p26 * 0.7 }
        },
        ["Transparency"] = {
            { 0, 0 },
            { 0.7, 0.15 },
            { 1, 1 }
        },
        ["Color"] = p27,
        ["Rotation"] = { 0, 360 },
        ["RotSpeed"] = { -40, 40 },
        ["Flipbook"] = v_u_2.ONE
    }
    for v30, v31 in p28 or {} do
        v29[v30] = v31
    end
    return v29
end
local v33 = {}
local v34 = {
    ["Emitters"] = { v32(v_u_2.Lick, 5, { 0.5, 0.9 }, { 5, 12 }, 30, 5, v_u_2.FO, {
            ["Rotation"] = nil,
            ["Drag"] = 1.5,
            ["Brightness"] = 1.3,
            ["Rotation"] = { -20, 20 }
        }), v32(v_u_2.Tongue, 5, { 0.6, 1.1 }, { 4, 9 }, 35, 6.5, v_u_2.FR, {
            ["Rotation"] = nil,
            ["ZOffset"] = 0.8,
            ["Drag"] = 1.5,
            ["Rotation"] = { -15, 15 }
        }), (v_u_20(2, { 1.4, 2 }, { 8, 12 }, 12, 2.5, 6, v5, {
            ["Delay"] = 0.2,
            ["ZOffset"] = -0.5,
            ["Drag"] = 0.8
        })) }
}
v33.NukeGroundFire = v34
local v35 = {
    ["Emitters"] = {
        {
            ["Texture"] = nil,
            ["Rate"] = 26,
            ["Lifetime"] = nil,
            ["Speed"] = 0.5,
            ["Spread"] = 180,
            ["Direction"] = "Top",
            ["Size"] = nil,
            ["Color"] = nil,
            ["LightEmission"] = 0.3,
            ["Brightness"] = 1.8,
            ["ZOffset"] = 0.5,
            ["Rotation"] = nil,
            ["Flipbook"] = nil,
            ["Texture"] = v_u_2.Curl,
            ["Lifetime"] = { 0.16, 0.26 },
            ["Size"] = {
                { 0, 1.6 },
                { 0.4, 2.6 },
                { 1, 1 }
            },
            ["Color"] = v_u_2.FO,
            ["Rotation"] = { 0, 360 },
            ["Flipbook"] = v_u_2.ONE
        },
        {
            ["Texture"] = nil,
            ["Rate"] = 14,
            ["Lifetime"] = 0.09,
            ["Size"] = 1.5,
            ["Color"] = nil,
            ["ZOffset"] = 1,
            ["Rotation"] = nil,
            ["Locked"] = true,
            ["Flipbook"] = nil,
            ["Texture"] = v_u_2.Rocks,
            ["Color"] = v_u_1(70, 50, 44),
            ["Rotation"] = { 0, 360 },
            ["Flipbook"] = v_u_2.RND2
        }
    }
}
v33.NukeCometHead = v35
return {
    ["Effects"] = nil,
    ["F"] = nil,
    ["CORE"] = "rbxassetid://457102813",
    ["BOLT"] = "rbxassetid://12781800668",
    ["CLOUD"] = "rbxassetid://17077939650",
    ["KICK"] = "rbxassetid://17430450458",
    ["PUFF"] = "rbxassetid://16428436572",
    ["STREAK"] = "rbxassetid://12363818232",
    ["STAR"] = "rbxassetid://11187665050",
    ["CROSS"] = "rbxassetid://9761807363",
    ["THIN"] = "rbxassetid://7919579655",
    ["DUSTRING"] = "rbxassetid://10372847108",
    ["NEEDLE"] = "rbxassetid://16171607099",
    ["PETAL"] = "rbxassetid://13128514350",
    ["SPARK"] = nil,
    ["HOT"] = nil,
    ["SOOTY"] = nil,
    ["EARTH"] = nil,
    ["VAPOUR"] = nil,
    ["SOLID"] = nil,
    ["layer"] = nil,
    ["cloud"] = nil,
    ["disc"] = nil,
    ["flatRing"] = nil,
    ["flames"] = nil,
    ["star"] = nil,
    ["streaks"] = nil,
    ["rocks"] = nil,
    ["sparks"] = nil,
    ["embers"] = nil,
    ["Effects"] = v33,
    ["F"] = v_u_2,
    ["SPARK"] = v_u_3,
    ["HOT"] = v4,
    ["SOOTY"] = v5,
    ["EARTH"] = v6,
    ["VAPOUR"] = v7,
    ["SOLID"] = v_u_8,
    ["layer"] = function(p36, p37) -- name: layer
        for v38, v39 in p37 do
            p36[v38] = v39
        end
        return p36
    end,
    ["cloud"] = v_u_20,
    ["disc"] = function(p40, p41, p42, p43, p44, p45, p46, p47) -- name: disc
        -- upvalues: (copy) v_u_20
        local v48 = v_u_20
        local v49 = {
            ["Direction"] = "Front",
            ["Drag"] = 2.5
        }
        local v50 = { p43, 180 }
        for v51, v52 in p47 or {} do
            v49[v51] = v52
        end
        return v48(p40, p41, p42, v50, p44, p45, p46, v49)
    end,
    ["flatRing"] = function(p53, p54, p55, p56, p57, p58) -- name: flatRing
        local v59 = {
            ["Texture"] = nil,
            ["Emit"] = 1,
            ["Lifetime"] = nil,
            ["Speed"] = 0.01,
            ["Direction"] = "Top",
            ["Orientation"] = "VelocityPerpendicular",
            ["Size"] = nil,
            ["Transparency"] = nil,
            ["Color"] = nil,
            ["Rotation"] = nil,
            ["Texture"] = p53,
            ["Lifetime"] = p54,
            ["Size"] = {
                { 0, p55 },
                { 0.35, p55 + (p56 - p55) * 0.72 },
                { 1, p56 }
            },
            ["Transparency"] = {
                { 0, 0.1 },
                { 0.5, 0.35 },
                { 1, 1 }
            },
            ["Color"] = p57,
            ["Rotation"] = { 0, 360 }
        }
        for v60, v61 in p58 or {} do
            v59[v60] = v61
        end
        return v59
    end,
    ["flames"] = v32,
    ["star"] = function(p62) -- name: star
        -- upvalues: (copy) v_u_1
        return {
            ["Texture"] = "rbxassetid://11187665050",
            ["Emit"] = 1,
            ["Lifetime"] = 0.14,
            ["Size"] = nil,
            ["Transparency"] = nil,
            ["Color"] = nil,
            ["LightEmission"] = 1,
            ["Brightness"] = 3,
            ["ZOffset"] = 4,
            ["Rotation"] = nil,
            ["Size"] = {
                { 0, p62 * 0.5 },
                { 1, p62 }
            },
            ["Transparency"] = {
                { 0, 0 },
                { 1, 0.6 }
            },
            ["Color"] = {
                { 0, v_u_1(255, 252, 230) },
                { 1, v_u_1(255, 206, 120) }
            },
            ["Rotation"] = { 0, 360 }
        }, {
            ["Texture"] = "rbxassetid://9761807363",
            ["Emit"] = 2,
            ["Lifetime"] = 0.26,
            ["Size"] = nil,
            ["Color"] = nil,
            ["LightEmission"] = 1,
            ["Brightness"] = 2.5,
            ["ZOffset"] = 4,
            ["Rotation"] = nil,
            ["Size"] = {
                { 0, 0 },
                { 0.2, p62 * 1.5 },
                { 1, 0 }
            },
            ["Color"] = v_u_1(255, 232, 180),
            ["Rotation"] = { -12, 12 }
        }
    end,
    ["streaks"] = function(p63, p64, p65) -- name: streaks
        -- upvalues: (copy) v_u_1
        return {
            ["Texture"] = "rbxassetid://12363818232",
            ["Emit"] = nil,
            ["Lifetime"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 88,
            ["Direction"] = "Top",
            ["Drag"] = 7,
            ["Size"] = nil,
            ["Squash"] = 1.4,
            ["Orientation"] = "VelocityParallel",
            ["Color"] = nil,
            ["LightEmission"] = 1,
            ["Brightness"] = 2.5,
            ["ZOffset"] = 2,
            ["Emit"] = p63,
            ["Lifetime"] = { 0.2, 0.36 },
            ["Speed"] = p64,
            ["Size"] = {
                { 0, p65 * 0.2 },
                { 0.3, p65 },
                { 1, 0 }
            },
            ["Color"] = {
                { 0, v_u_1(255, 250, 220) },
                { 0.5, v_u_1(255, 186, 78) },
                { 1, v_u_1(255, 104, 40) }
            }
        }
    end,
    ["rocks"] = function(p66, p67, p68, p69) -- name: rocks
        -- upvalues: (copy) v_u_2, (copy) v_u_1
        return {
            ["Texture"] = nil,
            ["Emit"] = nil,
            ["Lifetime"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 52,
            ["Direction"] = "Top",
            ["Acceleration"] = Vector3.new(0, -85, 0),
            ["Size"] = nil,
            ["Rotation"] = nil,
            ["RotSpeed"] = nil,
            ["Color"] = nil,
            ["LightInfluence"] = 0.6,
            ["Flipbook"] = nil,
            ["Texture"] = v_u_2.Rocks,
            ["Emit"] = p66,
            ["Lifetime"] = p69,
            ["Speed"] = p67,
            ["Size"] = {
                { 0, p68 },
                { 0.85, p68 * 0.8 },
                { 1, 0 }
            },
            ["Rotation"] = { 0, 360 },
            ["RotSpeed"] = { -260, 260 },
            ["Color"] = v_u_1(112, 94, 80),
            ["Flipbook"] = v_u_2.RND2
        }
    end,
    ["sparks"] = function(p70, p71, p72, p73) -- name: sparks
        -- upvalues: (copy) v_u_3
        return {
            ["Texture"] = "rbxassetid://16171607099",
            ["Emit"] = nil,
            ["Lifetime"] = nil,
            ["Speed"] = nil,
            ["Spread"] = 85,
            ["Direction"] = "Top",
            ["Drag"] = 1.6,
            ["Acceleration"] = Vector3.new(0, -46, 0),
            ["Size"] = nil,
            ["Squash"] = 2,
            ["Orientation"] = "VelocityParallel",
            ["Color"] = nil,
            ["LightEmission"] = 1,
            ["Brightness"] = 3,
            ["Emit"] = p70,
            ["Lifetime"] = p73,
            ["Speed"] = p71,
            ["Size"] = {
                { 0, p72 },
                { 1, 0 }
            },
            ["Color"] = v_u_3
        }
    end,
    ["embers"] = function(p74, p75, p76, p77, p78) -- name: embers
        -- upvalues: (copy) v_u_1
        return {
            ["Texture"] = "rbxassetid://13128514350",
            ["Emit"] = nil,
            ["Delay"] = nil,
            ["Lifetime"] = nil,
            ["Speed"] = nil,
            ["Spread"] = nil,
            ["Direction"] = "Top",
            ["Drag"] = 0.9,
            ["Acceleration"] = Vector3.new(0, -3, 0),
            ["Size"] = nil,
            ["Color"] = nil,
            ["LightEmission"] = 0.8,
            ["Brightness"] = 2,
            ["Rotation"] = nil,
            ["RotSpeed"] = nil,
            ["Emit"] = p74,
            ["Delay"] = p78,
            ["Lifetime"] = p75,
            ["Speed"] = p77,
            ["Spread"] = p76,
            ["Size"] = {
                { 0, 0 },
                { 0.1, 0.7 },
                { 0.8, 0.5 },
                { 1, 0 }
            },
            ["Color"] = {
                { 0, v_u_1(255, 214, 120) },
                { 0.6, v_u_1(255, 120, 44) },
                { 1, v_u_1(150, 44, 30) }
            },
            ["Rotation"] = { 0, 360 },
            ["RotSpeed"] = { -200, 200 }
        }
    end
}
