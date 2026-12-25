local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = script.Parent:WaitForChild("Shared")
local v5 = require(v4:WaitForChild("CombatConfig"))
local v_u_6 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_7 = require(v4:WaitForChild("CombatPackets"))
local v_u_8 = require(v4:WaitForChild("PlayBounds"))
local v_u_9 = require(script.Parent:WaitForChild("VFX"))
local v_u_10 = require(v_u_2:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_11 = v5.RPG
local v12 = {}
local v_u_13 = nil
local v_u_14 = nil
local v_u_15 = {}
local v_u_16 = {}
local v_u_17 = RaycastParams.new()
v_u_17.FilterType = Enum.RaycastFilterType.Exclude
v_u_17.IgnoreWater = true
local function v_u_26() -- name: newRocketModel
    -- upvalues: (ref) v_u_14, (copy) v_u_9
    local v18 = v_u_14:Clone()
    for _, v19 in v18:GetDescendants() do
        if not v19:IsA("BasePart") then
            continue
        end
        v19.Anchored = true
        v19.CanCollide = false
        v19.CanQuery = false
        v19.CanTouch = false
        v19.CastShadow = false
    end
    local v20 = v18.PrimaryPart
    if v20 == nil then
        return v18, nil, nil, nil
    end
    local v21 = v18:FindFirstChild("Nozzle", true)
    local v22 = v18:GetPivot()
    local v23
    if v21 then
        v23 = v21.WorldPosition
    else
        v23 = v22.Position
    end
    local v24 = v_u_9.Attach("RocketTrail", v20, v20.CFrame:ToObjectSpace(CFrame.new(v23) * v22.Rotation))
    local v25 = Instance.new("PointLight")
    v25.Color = Color3.fromRGB(255, 170, 80)
    v25.Brightness = 2
    v25.Range = 12
    v25.Shadows = false
    v25.Parent = v24.Attachment
    return v18, v24, v_u_9.Ribbon("RocketRibbon", v20, v20.CFrame:ToObjectSpace(CFrame.new(v23) * v22.Rotation)), v25
end
local function v_u_38() -- name: buildPooled
    -- upvalues: (copy) v_u_26, (ref) v_u_13, (copy) v_u_16
    local v27, v28, v29, v30 = v_u_26()
    local v31 = {}
    local v32 = {}
    for _, v33 in v27:GetDescendants() do
        if not v33:IsA("BasePart") then
            continue
        end
        table.insert(v31, v33)
        local v34 = v33.Transparency
        table.insert(v32, v34)
    end
    local v35 = {
        ["Model"] = nil,
        ["Parts"] = nil,
        ["Rest"] = nil,
        ["Trail"] = nil,
        ["Ribbon"] = nil,
        ["Light"] = nil,
        ["FreeAt"] = 0,
        ["Busy"] = false,
        ["Model"] = v27,
        ["Parts"] = v31,
        ["Rest"] = v32,
        ["Trail"] = v28,
        ["Ribbon"] = v29,
        ["Light"] = v30
    }
    if v28 then
        v28:SetEnabled(false)
    end
    if v30 then
        v30.Enabled = false
    end
    if v29 then
        v29.Enabled = false
    end
    for _, v36 in v35.Parts do
        v36.Transparency = 1
    end
    v27:PivotTo(CFrame.new(0, -400, 0))
    v27.Parent = v_u_13.GetEffectsFolder()
    local v37 = v_u_16
    table.insert(v37, v35)
    return v35
end
local function v_u_41() -- name: acquire
    -- upvalues: (copy) v_u_16, (copy) v_u_38
    local v39 = os.clock()
    for _, v40 in v_u_16 do
        if v40.Busy or v40.FreeAt > v39 then
            continue
        end
        return v40
    end
    return v_u_38()
end
local function v_u_46(p42) -- name: dropTrail
    local v43 = p42.Pooled
    if p42.Trail ~= nil or p42.Ribbon ~= nil then
        p42.Trail = nil
        p42.Ribbon = nil
        if v43.Trail then
            v43.Trail:SetEnabled(false)
        end
        if v43.Light then
            v43.Light.Enabled = false
        end
        local v44 = 1.5
        if v43.Ribbon then
            local v45 = v43.Ribbon.Lifetime + 0.1
            v44 = math.max(v44, v45)
        end
        v43.FreeAt = os.clock() + v44
    end
end
local function v_u_60(p47, p48, p49, p50, p51, p52) -- name: spawn
    -- upvalues: (copy) v_u_15, (copy) v_u_46, (copy) v_u_41, (copy) v_u_11
    local v53 = v_u_15[p47]
    if v53 then
        v_u_46(v53)
        for _, v54 in v53.Pooled.Parts do
            v54.Transparency = 1
        end
        v53.Pooled.Busy = false
    end
    local v55 = v_u_41()
    v55.Busy = true
    local v56 = v55.Model
    local v57 = not p50 and Vector3.new(0, 0, 0) or p50 - p48
    if v55.Ribbon then
        v55.Ribbon.Enabled = false
    end
    v56:PivotTo(CFrame.lookAt(p48 + v57, p48 + v57 + p49))
    if v55.Ribbon then
        v55.Ribbon:Clear()
        v55.Ribbon.Enabled = true
    end
    if v55.Trail then
        v55.Trail:SetEnabled(true)
    end
    if v55.Light then
        v55.Light.Enabled = true
    end
    for v58, v59 in v55.Parts do
        v59.Transparency = v55.Rest[v58]
    end
    v_u_15[p47] = {
        ["Model"] = nil,
        ["Pooled"] = nil,
        ["Pos"] = nil,
        ["Vel"] = nil,
        ["Age"] = 0,
        ["Offset"] = nil,
        ["Stopped"] = false,
        ["Gravity"] = nil,
        ["Trail"] = nil,
        ["Ribbon"] = nil,
        ["Model"] = v56,
        ["Pooled"] = v55,
        ["Pos"] = p48,
        ["Vel"] = p49 * (p51 or v_u_11.Speed),
        ["Offset"] = v57,
        ["Gravity"] = p52 or v_u_11.Gravity,
        ["Trail"] = v55.Trail,
        ["Ribbon"] = v55.Ribbon
    }
end
local function v_u_63(p61) -- name: explosionEffect
    -- upvalues: (copy) v_u_10, (copy) v_u_9, (copy) v_u_6
    local v62 = (workspace.CurrentCamera.CFrame.Position - p61).Magnitude > 160
    v_u_10.Play(v62 and "Explosion.Distant" or "Explosion", p61)
    v_u_9.Play("Explosion", CFrame.lookAt(p61, p61 + Vector3.new(0, 1, 0)))
    v_u_6.Blast(p61, 1.3, 45, 0.45)
end
local function v_u_83(p64) -- name: step
    -- upvalues: (copy) v_u_15, (ref) v_u_13, (copy) v_u_1, (copy) v_u_8, (copy) v_u_17, (copy) v_u_11, (copy) v_u_46
    if next(v_u_15) ~= nil then
        local v65 = { v_u_13.GetEffectsFolder(), workspace.CurrentCamera }
        for _, v66 in v_u_1:GetPlayers() do
            if not v66.Character then
                continue
            end
            local v67 = v66.Character
            table.insert(v65, v67)
        end
        local v68 = workspace:FindFirstChild("WormSwarm_Local")
        if v68 then
            table.insert(v65, v68)
        end
        local v69 = v_u_8.Border()
        if v69 then
            table.insert(v65, v69)
        end
        v_u_17.FilterDescendantsInstances = v65
        local v70 = p64 / 0.15
        local v71 = math.clamp(v70, 0, 1)
        for v72, v73 in v_u_15 do
            v73.Age = v73.Age + p64
            if v73.Age > v_u_11.MaxLifetime + 1.5 then
                v_u_46(v73)
                for _, v74 in v73.Pooled.Parts do
                    v74.Transparency = 1
                end
                v73.Pooled.Busy = false
                v_u_15[v72] = nil
            else
                if v73.Stopped then
                    continue
                end
                local v75 = v73.Vel
                local v76 = -v73.Gravity
                v73.Vel = v75 + Vector3.new(0, v76, 0) * p64
                local v77 = v73.Vel * p64
                local v78 = workspace:Raycast(v73.Pos, v77, v_u_17)
                local _, v79 = v_u_13.RaycastWorms(v73.Pos, v77.Unit, v77.Magnitude)
                if v79 then
                    v78 = v79
                elseif v78 then
                    v78 = v78.Position
                end
                if v78 then
                    v73.Pos = v78
                    v73.Stopped = true
                    for _, v80 in v73.Pooled.Parts do
                        v80.Transparency = 1
                    end
                    v_u_46(v73)
                else
                    v73.Pos = v73.Pos + v77
                end
                v73.Offset = v73.Offset * (1 - v71)
                local v81 = v73.Pos + v73.Offset
                local v82 = v73.Model:GetPivot().Position
                v73.Model:PivotTo(CFrame.lookAt(v81, v81 + v73.Vel))
                if not v73.Trail then
                    continue
                end
                v73.Trail:Travel((v81 - v82).Magnitude)
            end
        end
    end
end
function v12.Init(p84) -- name: Init
    -- upvalues: (ref) v_u_13, (ref) v_u_14, (copy) v_u_2, (copy) v_u_38, (copy) v_u_7, (copy) v_u_1, (copy) v_u_60, (copy) v_u_9, (copy) v_u_10, (copy) v_u_15, (copy) v_u_46, (copy) v_u_63, (copy) v_u_3, (copy) v_u_83
    v_u_13 = p84
    v_u_14 = v_u_2:WaitForChild("Assets"):WaitForChild("Rocket")
    v_u_38()
    v_u_38()
    v_u_38()
    v_u_7.RocketFired.OnClientEvent:Connect(function(p85, p86, p87, p88)
        -- upvalues: (ref) v_u_1, (ref) v_u_13, (ref) v_u_60, (ref) v_u_9, (ref) v_u_10
        local v89 = v_u_1:GetPlayerByUserId(p85)
        if v89 and v89 ~= v_u_1.LocalPlayer then
            v_u_13.OtherFired:Fire(v89, "RPG")
        end
        v_u_60(("%*:%*"):format(p85, p86), p87, p88, nil)
        local v90 = p87 - p88 * 2.5
        v_u_9.Play("Backblast", CFrame.lookAt(v90, v90 - p88))
        v_u_10.Play("RPG.Fire", p87)
    end)
    v_u_7.RocketExploded.OnClientEvent:Connect(function(p91, p92, p93)
        -- upvalues: (ref) v_u_15, (ref) v_u_46, (ref) v_u_63
        local v94 = ("%*:%*"):format(p91, p92)
        local v95 = v_u_15[v94]
        if v95 then
            v_u_46(v95)
            for _, v96 in v95.Pooled.Parts do
                v96.Transparency = 1
            end
            v95.Pooled.Busy = false
            v_u_15[v94] = nil
        end
        v_u_63(p93)
    end)
    v_u_3.RenderStepped:Connect(v_u_83)
end
function v12.FireLocal(p97, p98, p99, p100) -- name: FireLocal
    -- upvalues: (copy) v_u_60, (copy) v_u_1, (copy) v_u_9, (copy) v_u_10
    v_u_60(("%*:%*"):format(v_u_1.LocalPlayer.UserId, p97), p98, p99, p100)
    local v101 = p98 - p99 * 2.5
    v_u_9.Play("Backblast", CFrame.lookAt(v101, v101 - p99))
    v_u_10.Play("RPG.Fire")
end
function v12.Launch(p102, p103, p104, p105, p106, p107, p108) -- name: Launch
    -- upvalues: (copy) v_u_60
    v_u_60("A" .. ("%*:%*"):format(p102, p103), p104, p105, p108, p106, p107)
end
function v12.Boom(p109, p110, p111) -- name: Boom
    -- upvalues: (copy) v_u_15, (copy) v_u_46, (copy) v_u_63
    local v112 = "A" .. ("%*:%*"):format(p109, p110)
    local v113 = v_u_15[v112]
    if v113 then
        v_u_46(v113)
        for _, v114 in v113.Pooled.Parts do
            v114.Transparency = 1
        end
        v113.Pooled.Busy = false
        v_u_15[v112] = nil
    end
    v_u_63(p111)
end
return v12
