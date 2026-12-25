local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v_u_3 = {
    ["Kinds"] = {
        {
            ["Id"] = "worms",
            ["Label"] = "Swarm worms (wave batches, ambushes)"
        },
        {
            ["Id"] = "thick",
            ["Label"] = "Thick worms"
        },
        {
            ["Id"] = "spider",
            ["Label"] = "Spider worms"
        },
        {
            ["Id"] = "flyer",
            ["Label"] = "Flying worms"
        },
        {
            ["Id"] = "spitter",
            ["Label"] = "Spitters"
        },
        {
            ["Id"] = "burrower",
            ["Label"] = "Burrowers"
        },
        {
            ["Id"] = "copter",
            ["Label"] = "Worm copters"
        },
        {
            ["Id"] = "ball",
            ["Label"] = "Worm balls"
        },
        {
            ["Id"] = "snake",
            ["Label"] = "Worm snakes"
        }
    }
}
local v_u_4 = {}
for _, v5 in v_u_3.Kinds do
    v_u_4[v5.Id] = true
end
local v_u_6 = nil
local v_u_7 = nil
local function v15()
    -- upvalues: (copy) v_u_2, (copy) v_u_1, (ref) v_u_6, (ref) v_u_7, (copy) v_u_4, (copy) v_u_3
    if v_u_2:IsRunning() then
        if v_u_2:IsServer() then
            local v8 = v_u_1:FindFirstChild("SpawnGate")
            if v8 == nil then
                v8 = Instance.new("Folder")
                v8.Name = "SpawnGate"
                local v9 = Instance.new("RemoteEvent")
                v9.Name = "Set"
                v9.Parent = v8
                v8.Parent = v_u_1
            end
            v_u_6 = v8
            local v10 = v8:WaitForChild("Set")
            v_u_7 = v10
            v10.OnServerEvent:Connect(function(p11, p12, p13)
                -- upvalues: (ref) v_u_4, (ref) v_u_3
                if typeof(p12) == "string" and (v_u_4[p12] and typeof(p13) == "boolean") then
                    if require(script.Parent:WaitForChild("AdminConfig")).IsOwner(p11) then
                        v_u_3.Set(p12, p13)
                    end
                else
                    return
                end
            end)
        else
            local v14 = v_u_1:WaitForChild("SpawnGate", 10)
            if v14 then
                v_u_6 = v14
                v_u_7 = v14:WaitForChild("Set", 5)
            end
        end
    else
        return
    end
end
local v16, v17 = pcall(v15)
if not v16 then
    v_u_6 = nil
    v_u_7 = nil
    warn("[SpawnGate] setup failed, spawn switches are off (everything spawns as normal): " .. tostring(v17))
end
function v_u_3.Allowed(p18) -- name: Allowed
    -- upvalues: (ref) v_u_6
    local v19 = v_u_6
    if v19 == nil then
        return true
    end
    local v20 = v19.GetAttribute
    local v21, v22 = pcall(v20, v19, p18)
    return not v21 or v22 ~= false
end
function v_u_3.Set(p23, p24) -- name: Set
    -- upvalues: (copy) v_u_4, (ref) v_u_6, (copy) v_u_2, (copy) v_u_3, (ref) v_u_7
    if v_u_4[p23] and v_u_6 ~= nil then
        if v_u_2:IsServer() then
            if v_u_3.Allowed(p23) ~= p24 then
                local v25 = v_u_6
                local v26
                if p24 then
                    v26 = nil
                else
                    v26 = false
                end
                v25:SetAttribute(p23, v26)
                print(("[SpawnGate] %s spawning %s"):format(p23, p24 and "on" or "off"))
                return
            end
        elseif v_u_7 then
            v_u_7:FireServer(p23, p24)
        end
    end
end
function v_u_3.AllOn() -- name: AllOn
    -- upvalues: (copy) v_u_3
    for _, v27 in v_u_3.Kinds do
        v_u_3.Set(v27.Id, true)
    end
end
return v_u_3
