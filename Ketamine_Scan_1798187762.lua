local v_u_1 = {
    ["List"] = {
        {
            ["Id"] = "Mouse",
            ["Min"] = 0.1,
            ["Max"] = 3,
            ["Step"] = 0.05,
            ["Default"] = 1
        },
        {
            ["Id"] = "Scope",
            ["Min"] = 0.1,
            ["Max"] = 2,
            ["Step"] = 0.05,
            ["Default"] = 0.6
        },
        {
            ["Id"] = "Fov",
            ["Min"] = 60,
            ["Max"] = 100,
            ["Step"] = 1,
            ["Default"] = 70
        },
        {
            ["Id"] = "Shake",
            ["Min"] = 0,
            ["Max"] = 100,
            ["Step"] = 5,
            ["Default"] = 100
        },
        {
            ["Id"] = "Effects",
            ["Min"] = 0,
            ["Max"] = 100,
            ["Step"] = 5,
            ["Default"] = 100
        },
        {
            ["Id"] = "Menu",
            ["Min"] = 0,
            ["Max"] = 100,
            ["Step"] = 5,
            ["Default"] = 100
        },
        {
            ["Id"] = "Music",
            ["Min"] = 0,
            ["Max"] = 100,
            ["Step"] = 5,
            ["Default"] = 100
        },
        {
            ["Id"] = "Border",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 0,
            ["Toggle"] = true
        },
        {
            ["Id"] = "Pad",
            ["Min"] = 0.2,
            ["Max"] = 4,
            ["Step"] = 0.05,
            ["Default"] = 1.8
        },
        {
            ["Id"] = "Keys",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 1,
            ["Toggle"] = true
        },
        {
            ["Id"] = "Bars",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 1,
            ["Toggle"] = true
        },
        {
            ["Id"] = "Detail",
            ["Min"] = 0,
            ["Max"] = 4,
            ["Step"] = 1,
            ["Default"] = 0
        },
        {
            ["Id"] = "AimToggle",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 0,
            ["Toggle"] = true
        },
        {
            ["Id"] = "TouchLabels",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 1,
            ["Toggle"] = true
        },
        {
            ["Id"] = "AimAssist",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 1,
            ["Toggle"] = true
        },
        {
            ["Id"] = "Flashes",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 1,
            ["Toggle"] = true
        },
        {
            ["Id"] = "FireToggle",
            ["Min"] = 0,
            ["Max"] = 1,
            ["Step"] = 1,
            ["Default"] = 0,
            ["Toggle"] = true
        }
    },
    ["DetailNames"] = {
        "Auto",
        "Minimum",
        "Low",
        "Medium",
        "High"
    },
    ["ById"] = {},
    ["IndexOf"] = {}
}
for v2, v3 in v_u_1.List do
    v_u_1.ById[v3.Id] = v3
    v_u_1.IndexOf[v3.Id] = v2
end
function v_u_1.Clean(p4, p5) -- name: Clean
    -- upvalues: (copy) v_u_1
    local v6 = v_u_1.ById[p4]
    if v6 == nil or p5 ~= p5 then
        return 0
    end
    local v7 = v6.Min
    local v8 = v6.Max
    local v9 = math.clamp(p5, v7, v8)
    local v10 = v6.Min
    local v11 = (v9 - v6.Min) / v6.Step + 0.5
    local v12 = (v10 + math.floor(v11) * v6.Step) * 1000 + 0.5
    local v13 = math.floor(v12) / 1000
    local v14 = v6.Min
    local v15 = v6.Max
    return math.clamp(v13, v14, v15)
end
function v_u_1.Encode(p16) -- name: Encode
    local v17 = p16 * 100 + 0.5
    local v18 = math.floor(v17)
    return math.clamp(v18, 0, 65535)
end
function v_u_1.Decode(p19) -- name: Decode
    return p19 / 100
end
function v_u_1.Attribute(p20) -- name: Attribute
    return "Setting_" .. p20
end
return table.freeze(v_u_1)
