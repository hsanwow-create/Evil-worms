local v_u_1 = game:GetService("Workspace")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(v2:WaitForChild("WormSwarm"):WaitForChild("Config"))
local v4 = {}
local v_u_5 = {
    ["colliders"] = {
        ["label"] = "Prop colliders (worms + players)",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(255, 140, 40)
    },
    ["blockers"] = {
        ["label"] = "Player-only blockers",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(60, 150, 255)
    },
    ["other"] = {
        ["label"] = "Other invisible walls",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(190, 190, 190)
    }
}
v4.Order = { "colliders", "blockers", "other" }
v4.Kinds = v_u_5
local v_u_6 = {
    ["colliders"] = false,
    ["blockers"] = false,
    ["other"] = false
}
local v_u_7 = {}
local v_u_8 = {
    ["colliders"] = 0,
    ["blockers"] = 0,
    ["other"] = 0
}
local v_u_9 = nil
local v_u_10 = nil
local function v_u_13(p11) -- name: kindOf
    -- upvalues: (copy) v_u_1
    if not p11.CanCollide then
        return nil
    end
    if p11.CollisionGroup == "PlayerBlock" then
        return "blockers"
    end
    local v12 = p11.Parent
    while v12 and v12 ~= v_u_1 do
        if v12.Name == "Collision" then
            return "colliders"
        end
        v12 = v12.Parent
    end
    return p11.Transparency >= 0.99 and "other" or nil
end
local function v_u_17(p14, p15) -- name: show
    -- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_5
    if not v_u_7[p14] then
        v_u_7[p14] = {
            ["kind"] = p15,
            ["t"] = p14.Transparency,
            ["c"] = p14.Color,
            ["m"] = p14.Material
        }
        local v16 = v_u_8
        v16[p15] = v16[p15] + 1
        p14.Transparency = 0.55
        p14.Color = v_u_5[p15].color
        p14.Material = Enum.Material.SmoothPlastic
    end
end
local function v_u_20(p18) -- name: consider
    -- upvalues: (copy) v_u_7, (copy) v_u_13, (copy) v_u_6, (copy) v_u_17
    if p18:IsA("BasePart") then
        local v19 = v_u_7[p18] and v_u_7[p18].kind or v_u_13(p18)
        if v19 and v_u_6[v19] then
            v_u_17(p18, v19)
        end
    end
end
local function v_u_32() -- name: refresh
    -- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_1, (copy) v_u_8, (ref) v_u_9, (ref) v_u_10, (copy) v_u_3, (copy) v_u_13, (copy) v_u_17, (copy) v_u_20
    for v21, v22 in v_u_7 do
        if v_u_6[v22.kind] and v21:IsDescendantOf(v_u_1) then
            continue
        end
        local v23 = v_u_7[v21]
        if not v23 then
            continue
        end
        v_u_7[v21] = nil
        local v24 = v_u_8
        local v25 = v23.kind
        v24[v25] = v24[v25] - 1
        if not v21.Parent then
            continue
        end
        local v26 = v23.t
        local v27 = v23.c
        local v28 = v23.m
        v21.Transparency = v26
        v21.Color = v27
        v21.Material = v28
    end
    if v_u_9 then
        v_u_9:Disconnect()
        v_u_9 = nil
    end
    if v_u_6.colliders or (v_u_6.blockers or v_u_6.other) then
        local v29 = v_u_1:FindFirstChild(v_u_3.MapFolderName) or v_u_1
        v_u_10 = v29
        for _, v30 in v29:GetDescendants() do
            if not v30:IsA("BasePart") then
                continue
            end
            local v31 = v_u_7[v30] and v_u_7[v30].kind or v_u_13(v30)
            if not (v31 and v_u_6[v31]) then
                continue
            end
            v_u_17(v30, v31)
        end
        v_u_9 = v29.DescendantAdded:Connect(v_u_20)
    else
        v_u_10 = nil
    end
end
function v4.Set(p33, p34) -- name: Set
    -- upvalues: (copy) v_u_6, (copy) v_u_32
    if v_u_6[p33] ~= p34 then
        v_u_6[p33] = p34
        v_u_32()
    end
end
function v4.Get(p35) -- name: Get
    -- upvalues: (copy) v_u_6
    return v_u_6[p35] == true
end
function v4.Count(p36) -- name: Count
    -- upvalues: (copy) v_u_8
    return v_u_8[p36]
end
function v4.Poll() -- name: Poll
    -- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_3, (ref) v_u_10, (copy) v_u_32
    if (v_u_6.colliders or (v_u_6.blockers or v_u_6.other)) and (v_u_1:FindFirstChild(v_u_3.MapFolderName) or v_u_1) ~= v_u_10 then
        v_u_32()
    end
end
return v4
