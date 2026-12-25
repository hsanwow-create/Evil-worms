local v_u_1 = {
    ["Buttons"] = {
        "Fire",
        "Aim",
        "Reload",
        "Sprint",
        "Jump",
        "Gadget",
        "View"
    },
    ["Slots"] = 5,
    ["MinSize"] = 0.5,
    ["MaxSize"] = 2,
    ["MaxLength"] = 200
}
local v_u_2 = {}
for _, v3 in v_u_1.Buttons do
    v_u_2[v3] = true
end
function v_u_1.SlotAttribute(p4) -- name: SlotAttribute
    return "TouchLayout_" .. p4
end
v_u_1.ActiveAttribute = "TouchLayout_Active"
function v_u_1.Encode(p5) -- name: Encode
    -- upvalues: (copy) v_u_1
    if p5 == nil then
        return ""
    end
    local v6 = {}
    for _, v7 in v_u_1.Buttons do
        local v8 = p5[v7]
        if v8 then
            local v9 = v8.X
            local v10 = v8.Y
            local v11 = v8.S
            if v9 == v9 and (v10 == v10 and v11 == v11) then
                v8 = {
                    ["X"] = math.clamp(v9, 0, 1),
                    ["Y"] = math.clamp(v10, 0, 1)
                }
                local v12 = v_u_1.MinSize
                local v13 = v_u_1.MaxSize
                v8.S = math.clamp(v11, v12, v13)
            else
                v8 = nil
            end
        end
        if not v8 then
            continue
        end
        local v14 = string.format
        local v15 = v8.X * 1000 + 0.5
        local v16 = math.floor(v15)
        local v17 = v8.Y * 1000 + 0.5
        local v18 = math.floor(v17)
        local v19 = v8.S * 100 + 0.5
        local v20 = math.floor(v19)
        table.insert(v6, v14("%s:%d,%d,%d", v7, v16, v18, v20))
    end
    return table.concat(v6, ";")
end
function v_u_1.Decode(p21) -- name: Decode
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v22 = {}
    if type(p21) ~= "string" or #p21 > v_u_1.MaxLength then
        return v22
    end
    for v23, v24, v25, v26 in string.gmatch(p21, "(%a+):(%d+),(%d+),(%d+)") do
        if not v_u_2[v23] or v22[v23] ~= nil then
            continue
        end
        local v27 = tonumber(v24) / 1000
        local v28 = tonumber(v25) / 1000
        local v29 = tonumber(v26) / 100
        local v30
        if v27 == v27 and (v28 == v28 and v29 == v29) then
            v30 = {
                ["X"] = math.clamp(v27, 0, 1),
                ["Y"] = math.clamp(v28, 0, 1)
            }
            local v31 = v_u_1.MinSize
            local v32 = v_u_1.MaxSize
            v30.S = math.clamp(v29, v31, v32)
        else
            v30 = nil
        end
        if not v30 then
            continue
        end
        v22[v23] = v30
    end
    return v22
end
function v_u_1.Clean(p33) -- name: Clean
    -- upvalues: (copy) v_u_1
    return v_u_1.Encode(v_u_1.Decode(p33))
end
return table.freeze(v_u_1)
