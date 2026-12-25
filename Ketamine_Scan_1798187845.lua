local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("TweenService")
local v4 = v2:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_5 = require(v4:WaitForChild("VFX"))
local v_u_6 = require(v4:WaitForChild("VFXLibrary")).Textures
local v_u_7 = {}
local v_u_8 = {
    ["Goo"] = {
        ["Rim"] = nil,
        ["Body"] = nil,
        ["Shine"] = nil,
        ["Fx"] = "GooPuddle",
        ["Droplets"] = 5,
        ["Rim"] = Color3.fromRGB(48, 112, 34),
        ["Body"] = Color3.fromRGB(128, 208, 60),
        ["Shine"] = Color3.fromRGB(206, 250, 120)
    },
    ["Acid"] = {
        ["Rim"] = nil,
        ["Body"] = nil,
        ["Shine"] = nil,
        ["Fx"] = "AcidPuddle",
        ["Droplets"] = 5,
        ["Rim"] = Color3.fromRGB(86, 104, 12),
        ["Body"] = Color3.fromRGB(196, 232, 40),
        ["Shine"] = Color3.fromRGB(246, 255, 160)
    },
    ["Fire"] = {
        ["Rim"] = nil,
        ["Body"] = nil,
        ["Shine"] = nil,
        ["Fx"] = "MolotovFire",
        ["Droplets"] = 4,
        ["Rim"] = Color3.fromRGB(34, 26, 24),
        ["Body"] = Color3.fromRGB(70, 46, 30),
        ["Shine"] = Color3.fromRGB(255, 150, 60)
    },
    ["Tar"] = {
        ["Rim"] = nil,
        ["Body"] = nil,
        ["Shine"] = nil,
        ["Fx"] = "TarBubbles",
        ["Droplets"] = 5,
        ["Rim"] = Color3.fromRGB(18, 15, 14),
        ["Body"] = Color3.fromRGB(30, 25, 23),
        ["Shine"] = Color3.fromRGB(150, 142, 132)
    }
}
local v_u_9 = CFrame.new(0, -5000, 0)
local v_u_10 = Random.new()
local v_u_11 = nil
local v_u_12 = {}
v_u_7.GrowBatch = {}
function v_u_7.GroundFrame(p13) -- name: GroundFrame
    -- upvalues: (ref) v_u_11, (copy) v_u_1
    local v14 = RaycastParams.new()
    v14.FilterType = Enum.RaycastFilterType.Exclude
    local v15 = {}
    if v_u_11 == nil or v_u_11.Parent == nil then
        local v16 = Instance.new("Folder")
        v16.Name = "Puddles_Local"
        v16.Parent = workspace
        v_u_11 = v16
    end
    __set_list(v15, 1, {v_u_11})
    for _, v17 in v_u_1:GetPlayers() do
        if not v17.Character then
            continue
        end
        local v18 = v17.Character
        table.insert(v15, v18)
    end
    v14.FilterDescendantsInstances = v15
    local v19 = workspace:Raycast(p13 + Vector3.new(0, 3, 0), Vector3.new(0, -8, 0), v14)
    local v20
    if v19 then
        p13 = v19.Position
        v20 = v19.Normal
    else
        v20 = Vector3.new(0, 1, 0)
    end
    local v21 = (v20 + Vector3.new(0, 0.5, 0)).Unit
    local v22 = v21:Cross(Vector3.new(0, 0, 1))
    local v23 = v22.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or v22.Unit
    return CFrame.fromMatrix(p13, v23, v21)
end
local function v_u_38(p24) -- name: make
    -- upvalues: (copy) v_u_8, (ref) v_u_11, (copy) v_u_9, (copy) v_u_6, (copy) v_u_5
    local v25 = v_u_8[p24]
    local v_u_26 = Instance.new("Folder")
    v_u_26.Name = p24 .. "Puddle"
    if v_u_11 == nil or v_u_11.Parent == nil then
        local v27 = Instance.new("Folder")
        v27.Name = "Puddles_Local"
        v27.Parent = workspace
        v_u_11 = v27
    end
    v_u_26.Parent = v_u_11
    local v_u_28 = {}
    local function v36(p29, p30, p31) -- name: layer
        -- upvalues: (copy) v_u_26, (ref) v_u_9, (copy) v_u_28
        local v32 = v_u_26
        local v33 = Instance.new("Part")
        v33.Name = "Layer"
        v33.Anchored = true
        v33.CanCollide = false
        v33.CanQuery = false
        v33.CanTouch = false
        v33.CastShadow = false
        v33.Transparency = 1
        v33.Size = Vector3.new(1, 0.05, 1)
        v33.CFrame = v_u_9
        v33.Parent = v32
        local v34 = Instance.new("Decal")
        v34.Face = Enum.NormalId.Top
        v34.Texture = p29
        v34.Color3 = p30
        v34.Transparency = 1
        v34.Parent = v33
        local v35 = v_u_28
        table.insert(v35, {
            ["Part"] = nil,
            ["Decal"] = nil,
            ["Size"] = 1,
            ["Delay"] = 0,
            ["Alpha"] = nil,
            ["Part"] = v33,
            ["Decal"] = v34,
            ["Alpha"] = p31
        })
    end
    v36(v_u_6.SplatHair, v25.Rim, 0.05)
    v36(v_u_6.SplatBlob, v25.Body, 0)
    v36(v_u_6.SplatBlob, v25.Shine, 0.35)
    for _ = 1, v25.Droplets do
        v36(v_u_6.SplatBlob, v25.Body, 0)
    end
    local v37 = Instance.new("Part")
    v37.Name = "Bubbles"
    v37.Anchored = true
    v37.CanCollide = false
    v37.CanQuery = false
    v37.CanTouch = false
    v37.CastShadow = false
    v37.Transparency = 1
    v37.Size = Vector3.new(1, 0.05, 1)
    v37.CFrame = v_u_9
    v37.Parent = v_u_26
    return {
        ["Kind"] = nil,
        ["Model"] = nil,
        ["Layers"] = nil,
        ["Area"] = nil,
        ["Fx"] = nil,
        ["Token"] = 0,
        ["Glisten"] = nil,
        ["Kind"] = p24,
        ["Model"] = v_u_26,
        ["Layers"] = v_u_28,
        ["Area"] = v37,
        ["Fx"] = v_u_5.Attach(v25.Fx, v37)
    }
end
local function v_u_41(p39) -- name: hide
    -- upvalues: (copy) v_u_9
    p39.Fx:SetEnabled(false)
    if p39.Glisten then
        p39.Glisten:Cancel()
        p39.Glisten = nil
    end
    for _, v40 in p39.Layers do
        v40.Decal.Transparency = 1
        v40.Part.CFrame = v_u_9
    end
    p39.Area.CFrame = v_u_9
end
function v_u_7.Prewarm(p42, p43) -- name: Prewarm
    -- upvalues: (copy) v_u_12, (copy) v_u_38, (copy) v_u_41
    local v44 = v_u_12[p42]
    if v44 == nil then
        v44 = {}
        v_u_12[p42] = v44
    end
    while #v44 < p43 do
        local v45 = v_u_38(p42)
        v_u_41(v45)
        table.insert(v44, v45)
    end
end
local v_u_46 = {
    ["Low"] = true,
    ["Minimum"] = true
}
local v_u_47 = {}
function v_u_7.Spawn(p48, p49, p50, p51) -- name: Spawn
    -- upvalues: (copy) v_u_12, (copy) v_u_7, (copy) v_u_38, (copy) v_u_41, (copy) v_u_10, (copy) v_u_46, (copy) v_u_3, (copy) v_u_47
    local v_u_52 = v_u_12[p48]
    if v_u_52 == nil then
        v_u_52 = {}
        v_u_12[p48] = v_u_52
    end
    if #v_u_52 == 0 then
        for _ = 1, v_u_7.GrowBatch[p48] or 1 do
            local v53 = v_u_38(p48)
            v_u_41(v53)
            table.insert(v_u_52, v53)
        end
    end
    local v_u_54 = table.remove(v_u_52)
    v_u_54.Token = v_u_54.Token + 1
    local v_u_55 = v_u_54.Token
    local v_u_56 = v_u_7.GroundFrame(p49) * CFrame.Angles(0, v_u_10:NextNumber(0, 6.283185307179586), 0)
    local v57 = p50 * 2
    local function v67(p58, p59, p60, p61, p62, p63) -- name: put
        -- upvalues: (copy) v_u_56, (ref) v_u_10
        p58.Size = p62
        p58.Delay = p63
        local v64 = p58.Part
        local v65 = p62 * 0.25
        local v66 = p62 * 0.25
        v64.Size = Vector3.new(v65, 0.05, v66)
        p58.Part.CFrame = v_u_56 * CFrame.new(p59, p61, p60) * CFrame.Angles(0, v_u_10:NextNumber(0, 6.283185307179586), 0)
        p58.Decal.Transparency = p58.Alpha
    end
    local v_u_68 = v_u_54.Layers
    v67(v_u_68[1], 0, 0, 0.04, v57 * 1.2, 0)
    v67(v_u_68[2], 0, 0, 0.07, v57, 0.03)
    v67(v_u_68[3], -p50 * 0.15, -p50 * 0.15, 0.1, v57 * 0.5, 0.08)
    local v69 = workspace:FindFirstChild("WormSwarm_Local")
    local v70 = v69
    if v70 then
        v70 = v69:GetAttribute("Quality")
    end
    local v71
    if type(v70) == "string" then
        v71 = v_u_46[v70] == true
    else
        v71 = false
    end
    local v_u_72 = v71 and 3 or #v_u_68
    for v73 = 4, v_u_72 do
        local v74 = v_u_10:NextNumber(0, 6.283185307179586)
        local v75 = p50 * v_u_10:NextNumber(0.85, 1.25)
        v67(v_u_68[v73], math.cos(v74) * v75, math.sin(v74) * v75, 0.06, v57 * v_u_10:NextNumber(0.1, 0.2), v_u_10:NextNumber(0.08, 0.22))
    end
    for v76 = 1, v_u_72 do
        local v_u_77 = v_u_68[v76]
        task.delay(v_u_77.Delay, function()
            -- upvalues: (copy) v_u_54, (copy) v_u_55, (ref) v_u_3, (copy) v_u_77
            if v_u_54.Token == v_u_55 then
                local v78 = v_u_3
                local v79 = v_u_77.Part
                local v80 = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                local v81 = {}
                local v82 = v_u_77.Size
                local v83 = v_u_77.Size
                v81.Size = Vector3.new(v82, 0.05, v83)
                v78:Create(v79, v80, v81):Play()
            end
        end)
    end
    local v_u_84 = v_u_3:Create(v_u_68[3].Decal, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        ["Transparency"] = 0.6
    })
    v_u_84:Play()
    v_u_54.Glisten = v_u_84
    local v85 = v_u_54.Area
    local v86 = v57 * 0.75
    local v87 = v57 * 0.75
    v85.Size = Vector3.new(v86, 0.2, v87)
    v_u_54.Area.CFrame = v_u_56 * CFrame.new(0, 0.15, 0)
    v_u_54.Fx:SetEnabled(true)
    local v88 = p51 * 0.3
    local v_u_89 = math.min(1.5, v88)
    local v_u_90 = {}
    v_u_47[v_u_90] = true
    local v_u_91 = os.clock() + p51
    local v_u_92 = false
    local function v_u_104() -- name: dryUp
        -- upvalues: (copy) v_u_54, (copy) v_u_55, (ref) v_u_92, (ref) v_u_91, (copy) v_u_89, (copy) v_u_104, (ref) v_u_47, (copy) v_u_90, (copy) v_u_84, (copy) v_u_72, (copy) v_u_68, (ref) v_u_3, (ref) v_u_41, (ref) v_u_52
        if v_u_54.Token == v_u_55 and not v_u_92 then
            local v93 = v_u_91 - os.clock()
            if v_u_89 + 0.05 < v93 then
                task.delay(v93 - v_u_89, v_u_104)
            else
                v_u_92 = true
                v_u_47[v_u_90] = nil
                v_u_54.Fx:SetEnabled(false)
                v_u_84:Cancel()
                for v94 = 1, v_u_72 do
                    local v95 = v_u_68[v94]
                    v_u_3:Create(v95.Decal, TweenInfo.new(v_u_89, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        ["Transparency"] = 1
                    }):Play()
                    local v96 = v_u_3
                    local v97 = v95.Part
                    local v98 = TweenInfo.new(v_u_89, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                    local v99 = {}
                    local v100 = v95.Size * 0.85
                    local v101 = v95.Size * 0.85
                    v99.Size = Vector3.new(v100, 0.05, v101)
                    v96:Create(v97, v98, v99):Play()
                end
                task.delay(v_u_89 + 1, function()
                    -- upvalues: (ref) v_u_54, (ref) v_u_55, (ref) v_u_41, (ref) v_u_52
                    if v_u_54.Token == v_u_55 then
                        v_u_41(v_u_54)
                        local v102 = v_u_52
                        local v103 = v_u_54
                        table.insert(v102, v103)
                    end
                end)
            end
        else
            return
        end
    end
    local v105 = task.delay
    local v106 = p51 - v_u_89
    v105(math.max(0, v106), v_u_104)
    function v_u_90.Extend(_, p107) -- name: Extend
        -- upvalues: (ref) v_u_92, (copy) v_u_54, (copy) v_u_55, (ref) v_u_91
        if not v_u_92 and v_u_54.Token == v_u_55 then
            local v108 = v_u_91
            local v109 = os.clock() + p107
            v_u_91 = math.max(v108, v109)
        end
    end
    function v_u_90.Stop(_) -- name: Stop
        -- upvalues: (ref) v_u_92, (copy) v_u_54, (copy) v_u_55, (ref) v_u_91, (copy) v_u_89, (copy) v_u_104
        if not v_u_92 and v_u_54.Token == v_u_55 then
            v_u_91 = os.clock() + v_u_89
            v_u_104()
        end
    end
    return v_u_90
end
workspace:GetAttributeChangedSignal("RoundState"):Connect(function()
    -- upvalues: (copy) v_u_47
    if workspace:GetAttribute("RoundState") == "Over" then
        for v110 in table.clone(v_u_47) do
            v110:Stop()
        end
    end
end)
function v_u_7.Spare(p111) -- name: Spare
    -- upvalues: (copy) v_u_12
    local v112 = v_u_12[p111]
    return v112 and #v112 or 0
end
return v_u_7
