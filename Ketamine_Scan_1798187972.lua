local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
game:GetService("TweenService")
local v4 = v_u_2:WaitForChild("Services")
local v_u_5 = require(script.Parent:WaitForChild("CopterPackets"))
local v6 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("Config"))
local v_u_7 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("RenderGroup"))
local v_u_8 = require(v4:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_9 = require(v4:WaitForChild("ToolService"):WaitForChild("MoveSpeed"))
local v_u_10 = require(v4:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_11 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_12 = require(v4:WaitForChild("UIService"):WaitForChild("BossBar"))
local v_u_13 = v6.Copter
local v14 = {}
local v_u_15 = Color3.fromRGB(128, 208, 60)
local v_u_16 = require(v4:WaitForChild("CombatService"):WaitForChild("Puddles"))
local v_u_17 = v1.LocalPlayer
local v_u_18 = {}
local v_u_19 = {}
local function v_u_20(_) end
local v_u_21 = nil
local v_u_22 = false
local function v_u_35() -- name: makeModel
    -- upvalues: (copy) v_u_2
    local v23 = v_u_2:FindFirstChild("Assets")
    if v23 then
        v23 = v23:FindFirstChild("WormCopter")
    end
    if v23 and v23:IsA("Model") then
        local v24 = v23:Clone()
        local v25 = v24:FindFirstChild("WormCopterBody", true)
        if v25 then
            for _, v26 in v24:GetDescendants() do
                if not v26:IsA("BasePart") then
                    continue
                end
                v26.Anchored = true
                v26.CanCollide = false
                v26.CanQuery = false
                v26.CanTouch = false
                v26.CastShadow = true
            end
            return v24, v25, v24:FindFirstChild("WormCopterRotor", true), v24:FindFirstChild("WormCopterTailRotor", true)
        end
        v24:Destroy()
    end
    local v_u_27 = Instance.new("Model")
    v_u_27.Name = "WormCopterPlaceholder"
    local function v33(p28, p29, p30, p31) -- name: part
        -- upvalues: (copy) v_u_27
        local v32 = Instance.new("Part")
        v32.Name = p28
        v32.Shape = p29
        v32.Size = p30
        v32.Color = Color3.fromRGB(240, 120, 145)
        v32.Material = Enum.Material.SmoothPlastic
        v32.Position = p31
        v32.Anchored = true
        v32.CanCollide = false
        v32.CanQuery = false
        v32.CanTouch = false
        v32.Parent = v_u_27
        return v32
    end
    local v34 = v33("WormCopterBody", Enum.PartType.Block, Vector3.new(2.4, 3, 14), Vector3.new(0, 0, -1))
    v33("Boom", Enum.PartType.Block, Vector3.new(1.2, 1.2, 10), Vector3.new(0, 0.5, 10.8))
    return v_u_27, v34, v33("WormCopterRotor", Enum.PartType.Block, Vector3.new(21, 0.4, 1.2), Vector3.new(0, 3.7, 0)), v33("WormCopterTailRotor", Enum.PartType.Block, Vector3.new(0.4, 3.6, 0.8), Vector3.new(0.75, 2.6, 15.7))
end
local function v_u_57(p_u_36) -- name: addVisual
    -- upvalues: (copy) v_u_35, (copy) v_u_7, (ref) v_u_21, (copy) v_u_12, (copy) v_u_18
    local v37, v38, v39, v40 = v_u_35()
    local v41
    if v39 then
        v41 = v39.Position - Vector3.new(0, 3.7, 0)
    else
        v41 = v38.Position
    end
    local v42
    if v40 then
        local v43 = v40.Position.X - v41.X
        local v44 = v40.Position.Z - v41.Z
        v42 = Vector3.new(v43, 0, v44)
    else
        v42 = Vector3.new(0, 0, 1)
    end
    local v45 = v42.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v42.Unit
    local v46 = v38.CFrame.LookVector
    local v47 = v46.X
    local v48 = v46.Z
    local v49 = Vector3.new(v47, 0, v48)
    local v50
    if v49.Magnitude > 0.001 then
        v50 = v49.Unit
    else
        v50 = v45
    end
    local v51 = v50:Dot(v45)
    if v51 < -0.9 then
        v45 = -v50
    elseif v51 >= 0.9 then
        v45 = v50
    end
    local v52 = CFrame.lookAt(v41, v41 - v45)
    local v53 = {}
    for _, v54 in v37:GetDescendants() do
        if not v54:IsA("BasePart") then
            continue
        end
        v53[v54] = v52:ToObjectSpace(v54.CFrame)
        v54.LocalTransparencyModifier = 1
    end
    v_u_7.Isolate(v37)
    v37.Parent = v_u_21
    local v55 = v_u_12.Acquire("Copter", true)
    v55.Gui.AlwaysOnTop = true
    v_u_18[p_u_36] = {
        ["Hitbox"] = nil,
        ["Model"] = nil,
        ["Body"] = nil,
        ["Rotor"] = nil,
        ["Tail"] = nil,
        ["Rel"] = nil,
        ["CF"] = nil,
        ["Spin"] = 0,
        ["Shown"] = false,
        ["Bar"] = nil,
        ["MoveParts"] = nil,
        ["MoveCFs"] = nil,
        ["Hitbox"] = p_u_36,
        ["Model"] = v37,
        ["Body"] = v38,
        ["Rotor"] = v39,
        ["Tail"] = v40,
        ["Rel"] = v53,
        ["CF"] = p_u_36.CFrame,
        ["Bar"] = v55,
        ["MoveParts"] = {},
        ["MoveCFs"] = {}
    }
    p_u_36.Destroying:Once(function()
        -- upvalues: (ref) v_u_18, (copy) p_u_36, (ref) v_u_12
        local v56 = v_u_18[p_u_36]
        if v56 then
            v_u_18[p_u_36] = nil
            if v56.RotorSound then
                v56.RotorSound:Stop(0.3)
                v56.RotorSound = nil
            end
            v56.Model:Destroy()
            v_u_12.Release(v56.Bar)
        end
    end)
end
local function v_u_106(p58) -- name: step
    -- upvalues: (copy) v_u_18, (copy) v_u_8, (copy) v_u_10, (copy) v_u_11, (copy) v_u_19, (copy) v_u_13, (ref) v_u_20, (copy) v_u_17, (ref) v_u_22, (copy) v_u_9
    for v59, v60 in v_u_18 do
        local v61 = v59:GetAttribute("State")
        if v61 == "Gathering" then
            if v60.Shown ~= false then
                v60.Shown = false
                for v62 in v60.Rel do
                    v62.LocalTransparencyModifier = 1
                end
                v60.Bar:SetShown(false)
            end
            v60.CF = v59.CFrame
        else
            if not v60.Shown and v61 ~= "Destroyed" then
                if v60.Shown ~= true then
                    v60.Shown = true
                    for v63 in v60.Rel do
                        v63.LocalTransparencyModifier = 0
                    end
                    v60.Bar:SetShown(true)
                end
                v60.CF = v59.CFrame
                v_u_8.Play("BallForm", CFrame.new(v59.Position), {
                    ["Scale"] = 2.2
                })
                if v60.RotorSound == nil and v_u_10.Has("Copter.Rotor") then
                    v60.RotorSound = v_u_10.Loop("Copter.Rotor", v59)
                end
            end
            if v61 == "Destroyed" then
                if not v60.Shown then
                    continue
                end
                v_u_8.Play("BallBurst", CFrame.new(v59.Position), {
                    ["Scale"] = 2.4
                })
                v_u_11.At(v59.Position, 1.3, 80, 0.6)
                v_u_10.Play("Copter.Crash", v59.Position)
                if v60.RotorSound then
                    v60.RotorSound:Stop(0.25)
                    v60.RotorSound = nil
                end
                if v60.Shown == false then
                    continue
                end
                v60.Shown = false
                for v64 in v60.Rel do
                    v64.LocalTransparencyModifier = 1
                end
                v60.Bar:SetShown(false)
            else
                local v65 = CFrame.new(v59.Position)
                local v66 = v60.CF.Rotation
                local v67 = v59.CFrame.Rotation
                local v68 = p58 * 30
                v60.CF = v65 * v66:Lerp(v67, (math.min(1, v68)))
                local v69 = v61 == "Rising" and 10 or (v61 == "Crashing" and 6 or 20)
                if v60.RotorSound then
                    v60.RotorSound:SetPitch(v69 * 0.3 / 20 + 0.7)
                end
                v60.Spin = v60.Spin + p58 * v69
                local v70 = v60.Kick or 0
                local v71 = v60.CF
                if v70 > 0 then
                    local v72 = v70 * 3.141592653589793 * 0.5
                    local v73 = math.sin(v72)
                    v71 = v60.CF * CFrame.new(0, 0, v73 * 0.8) * CFrame.Angles(v73 * 0.06981317007977318, 0, 0)
                    local v74 = v70 - p58 * 3.5
                    v60.Kick = math.max(0, v74)
                end
                local v75 = v60.MoveCFs
                local v76 = v60.MoveParts
                table.clear(v75)
                table.clear(v76)
                for v77, v78 in v60.Rel do
                    local v79 = v71 * v78
                    if v77 == v60.Rotor then
                        v79 = v71 * v78 * CFrame.Angles(0, v60.Spin, 0)
                    elseif v77 == v60.Tail then
                        v79 = v71 * v78 * CFrame.Angles(v60.Spin * 1.7, 0, 0)
                    end
                    table.insert(v76, v77)
                    table.insert(v75, v79)
                end
                workspace:BulkMoveTo(v76, v75, Enum.BulkMoveMode.FireCFrameChanged)
                v60.Model.WorldPivot = v71
                local v80 = (v59.Position - workspace.CurrentCamera.CFrame.Position).Magnitude
                if v80 < 45 then
                    if v60.ShakeKey == nil or v60.ShakeParent ~= v59.Parent then
                        v60.ShakeParent = v59.Parent
                        v60.ShakeKey = "Copter" .. v59:GetFullName()
                    end
                    v_u_11.Rumble(v60.ShakeKey, 0.22 * (1 - v80 / 45), 16)
                end
                local v81 = v59:GetAttribute("Health")
                local v82 = v59:GetAttribute("MaxHealth")
                v60.Bar:SetPosition(v59.Position + Vector3.new(0, 11, 0))
                if typeof(v81) ~= "number" or (typeof(v82) ~= "number" or v82 <= 0) then
                    break
                end
                local v83 = v60.FullHealth or 0
                local v84 = math.max(v83, v82)
                v60.FullHealth = v84
                if v81 == v60.BarHp and v84 == v60.BarFull then
                    break
                end
                v60.BarHp = v81
                v60.BarFull = v84
                local v85 = v59:GetAttribute("Worms")
                local v86 = v60.Bar
                local v87 = v81 / v84
                local v88 = math.ceil(v81)
                local v89 = math.floor(v88)
                local v90 = tostring(v89):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
                local v91 = math.floor(v84)
                v86:Set(v87, ("%s / %s"):format(v90, (tostring(v91):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))), typeof(v85) ~= "number" and "Hits knock worms off" or ("%d worms: hits knock them off"):format(v85))
            end
        end
    end
    for v92, v93 in v_u_19 do
        v93.Age = v93.Age + p58
        local v94 = v93.Vel
        local v95 = v_u_13.Gravity * p58
        local v96 = v94 - Vector3.new(0, v95, 0)
        v93.Pos = v93.Pos + (v93.Vel + v96) * 0.5 * p58
        v93.Vel = v96
        local v97 = v93.Vel.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or v93.Vel.Unit
        local v98 = v93.Mesh
        if v98 then
            local v99 = v93.Age * 16
            local v100 = math.sin(v99) * 0.12
            local v101 = (0.88 - v100) * 2.4
            local v102 = (v100 + 0.88) * 2.4
            local v103 = (v100 + 1.3) * 2.4
            v98.Scale = Vector3.new(v101, v102, v103)
            v93.Part.CFrame = CFrame.lookAt(v93.Pos, v93.Pos + v97)
            if v93.Trail then
                v93.Trail:Travel(v93.Vel.Magnitude * p58)
            end
        else
            v93.Part.CFrame = CFrame.lookAt(v93.Pos, v93.Pos + v97) * CFrame.Angles(0, 0, v93.Age * 9)
            if v93.Trail then
                v93.Trail:Travel(v93.Vel.Magnitude * p58)
            end
        end
        if v93.Age <= 8 and workspace:GetAttribute("RoundState") ~= "Over" then
            continue
        end
        v_u_20(v93)
        v_u_19[v92] = nil
    end
    local v104 = v_u_17:GetAttribute("GooUntil")
    local v105
    if typeof(v104) == "number" then
        v105 = workspace:GetServerTimeNow() < v104
    else
        v105 = false
    end
    if v105 ~= v_u_22 then
        v_u_22 = v105
        if v105 then
            v_u_9.Set("Goo", v_u_13.GooSlow)
            return
        end
        v_u_9.Clear("Goo")
    end
end
local function v_u_110() -- name: wormShotPart
    -- upvalues: (copy) v_u_2
    local v107 = v_u_2:FindFirstChild("WormSwarm")
    if v107 then
        v107 = v107:FindFirstChild("WormTemplate")
    end
    if v107 and not v107:IsA("MeshPart") then
        v107 = v107:FindFirstChildWhichIsA("MeshPart", true)
    end
    local v108
    if v107 then
        v108 = v107:Clone()
        for _, v109 in v108:GetChildren() do
            if v109:IsA("SurfaceAppearance") or v109:IsA("Bone") then
                continue
            end
            v109:Destroy()
        end
    else
        v108 = Instance.new("Part")
        v108.Size = Vector3.new(0.9, 0.9, 6)
        v108.Color = Color3.fromRGB(240, 120, 145)
    end
    v108.Anchored = true
    v108.CanCollide = false
    v108.CanQuery = false
    v108.CanTouch = false
    return v108
end
local function v_u_113() -- name: gooBall
    -- upvalues: (copy) v_u_15
    local v111 = Instance.new("Part")
    v111.Size = Vector3.new(1, 1, 1)
    v111.Color = v_u_15
    v111.Material = Enum.Material.SmoothPlastic
    v111.Reflectance = 0.1
    v111.CastShadow = false
    local v112 = Instance.new("SpecialMesh")
    v112.MeshType = Enum.MeshType.Sphere
    v112.Scale = Vector3.new(2.4, 2.4, 2.4)
    v112.Parent = v111
    v111.Anchored = true
    v111.CanCollide = false
    v111.CanQuery = false
    v111.CanTouch = false
    return v111, v112
end
local function v_u_117(p114, p115, p116) -- name: spawnPuddle
    -- upvalues: (copy) v_u_16
    v_u_16.Spawn("Goo", p114, p115, p116)
end
function v14.Init() -- name: Init
    -- upvalues: (ref) v_u_21, (copy) v_u_57, (copy) v_u_110, (copy) v_u_8, (copy) v_u_113, (ref) v_u_20, (copy) v_u_5, (copy) v_u_18, (copy) v_u_10, (copy) v_u_19, (copy) v_u_16, (copy) v_u_117, (copy) v_u_3, (copy) v_u_106
    v_u_21 = Instance.new("Folder")
    v_u_21.Name = "WormCopterFX"
    v_u_21.Parent = workspace
    task.spawn(function()
        -- upvalues: (ref) v_u_57
        local v118 = workspace:WaitForChild("WormCopters")
        v118.ChildAdded:Connect(function(p119)
            -- upvalues: (ref) v_u_57
            if p119:IsA("BasePart") then
                v_u_57(p119)
            end
        end)
        for _, v120 in v118:GetChildren() do
            if not v120:IsA("BasePart") then
                continue
            end
            v_u_57(v120)
        end
    end)
    local v_u_121 = {
        {},
        {}
    }
    local v_u_122 = CFrame.new(0, -5000, 0)
    local function v_u_128(p123) -- name: takeShot
        -- upvalues: (copy) v_u_121, (ref) v_u_110, (copy) v_u_122, (ref) v_u_21, (ref) v_u_8, (ref) v_u_113
        local v124 = table.remove(v_u_121[p123])
        if v124 then
            v124.Part.Transparency = 0
            return v124
        elseif p123 == 1 then
            local v125 = v_u_110()
            v125.CFrame = v_u_122
            v125.Parent = v_u_21
            return {
                ["Part"] = nil,
                ["Pos"] = Vector3.new(0, 0, 0),
                ["Vel"] = Vector3.new(0, 0, 0),
                ["Kind"] = 1,
                ["Age"] = 0,
                ["Trail"] = nil,
                ["Part"] = v125,
                ["Trail"] = v_u_8.Attach("WormShotTrail", v125)
            }
        else
            local v126, v127 = v_u_113()
            v126.CFrame = v_u_122
            v126.Parent = v_u_21
            return {
                ["Part"] = nil,
                ["Pos"] = Vector3.new(0, 0, 0),
                ["Vel"] = Vector3.new(0, 0, 0),
                ["Kind"] = 2,
                ["Age"] = 0,
                ["Mesh"] = nil,
                ["Trail"] = nil,
                ["Part"] = v126,
                ["Mesh"] = v127,
                ["Trail"] = v_u_8.Attach("GooTrail", v126)
            }
        end
    end
    v_u_20 = function(p_u_129)
        -- upvalues: (copy) v_u_122, (copy) v_u_121
        p_u_129.Part.Transparency = 1
        if p_u_129.Trail then
            p_u_129.Trail:SetEnabled(false)
        end
        task.delay(1, function()
            -- upvalues: (copy) p_u_129, (ref) v_u_122, (ref) v_u_121
            p_u_129.Part.CFrame = v_u_122
            local v130 = v_u_121[p_u_129.Kind]
            local v131 = p_u_129
            table.insert(v130, v131)
        end)
    end
    v_u_5.Shot.OnClientEvent:Connect(function(p132, p133, p134, p135)
        -- upvalues: (ref) v_u_18, (copy) v_u_128, (ref) v_u_8, (ref) v_u_10, (ref) v_u_19
        local v136 = 30
        local v137 = nil
        for v138, v139 in v_u_18 do
            local v140 = (v138.Position - p134).Magnitude
            if v140 >= v136 then
                continue
            end
            v137 = v139
            v136 = v140
        end
        if v137 then
            v137.Kick = 1
        end
        local v141 = v_u_128(p133 == 1 and 1 or 2)
        v141.Pos = p134
        v141.Vel = p135
        v141.Age = 0
        v141.Part.CFrame = CFrame.new(p134)
        if v141.Trail then
            v141.Trail:SetEnabled(true)
        end
        if p133 == 1 then
            v_u_8.Play("CopterMuzzleWorm", CFrame.lookAt(p134, p134 + p135), {
                ["Scale"] = 1
            })
            v_u_10.Play("GL.Fire", p134, 1.2, 0.8)
            v_u_10.Play("Worm.Hit", p134, 1.1, 0.75)
        else
            v_u_8.Play("GooLaunch", CFrame.lookAt(p134, p134 + p135), {
                ["Scale"] = 1.2
            })
            v_u_10.Play("GL.Fire", p134, 1.2, 0.68)
            v_u_10.Play("Ball.Form", p134, 0.8, 1.15)
        end
        v_u_19[p132] = v141
    end)
    v_u_5.Landed.OnClientEvent:Connect(function(p142, p143)
        -- upvalues: (ref) v_u_19, (ref) v_u_20, (ref) v_u_8, (ref) v_u_16, (ref) v_u_10
        local v144 = v_u_19[p142]
        if v144 then
            v_u_19[p142] = nil
            v_u_20(v144)
            if v144.Kind == 2 then
                v_u_8.Play("GooSplash", v_u_16.GroundFrame(p143), {
                    ["Scale"] = 1
                })
                v_u_10.Play("Ball.Burst", p143, 0.8, 1.15)
                return
            end
            v_u_8.Play("GooHit", CFrame.new(p143), {
                ["Scale"] = 1.2
            })
            v_u_10.Play("Worm.Hit", p143, 0.9, 0.9)
        end
    end)
    v_u_5.Puddle.OnClientEvent:Connect(v_u_117)
    v_u_3.RenderStepped:Connect(v_u_106)
end
return v14
