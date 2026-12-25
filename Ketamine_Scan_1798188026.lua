local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("Lighting")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("TweenService")
local v6 = v3:WaitForChild("Services")
local v7 = v6:WaitForChild("CombatService")
local v_u_8 = require(v7:WaitForChild("VFX"))
local v_u_9 = require(v6:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_10 = require(v6:WaitForChild("SettingsService"):WaitForChild("ClientSettings"))
local v_u_11 = require(v6:WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v12 = {}
local v_u_13 = { require(v7:WaitForChild("Nuke" .. 1)).Blast, require(v7:WaitForChild("Nuke" .. 2)).Blast, require(v7:WaitForChild("Nuke" .. 3)).Blast }
local v_u_14 = Random.new()
local v_u_15 = RaycastParams.new()
v_u_15.FilterType = Enum.RaycastFilterType.Include
local function v_u_20(p16, p17, p18, p19) -- name: sfx
    -- upvalues: (copy) v_u_9
    if v_u_9.Has(p16) then
        v_u_9.Play(p16, p17, p18, p19)
    end
end
local v_u_21 = nil
local v_u_22 = nil
local function v_u_33(p23, p24, p25) -- name: flash
    -- upvalues: (copy) v_u_10, (ref) v_u_21, (copy) v_u_2, (ref) v_u_22, (copy) v_u_5
    local v26 = p24 * (1 - (workspace.CurrentCamera.CFrame.Position - p23).Magnitude / p25)
    if v26 > 0.02 and v_u_10.Flashes() then
        local v_u_27 = v_u_21
        if v_u_27 == nil then
            v_u_27 = Instance.new("ColorCorrectionEffect")
            v_u_27.Name = "NukeFlash"
            v_u_27.Enabled = false
            v_u_27.Parent = v_u_2
            v_u_21 = v_u_27
        end
        if v_u_22 then
            v_u_22:Cancel()
        end
        v_u_27.Enabled = true
        local v28 = 0.42 * v26
        local v29 = 0.3 * v26
        local v30 = Color3.fromRGB(255, 232, 196)
        v_u_27.Brightness = v28
        v_u_27.Contrast = v29
        v_u_27.TintColor = v30
        local v31 = v_u_5:Create(v_u_27, TweenInfo.new(0.35 + 0.5 * v26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ["Brightness"] = 0,
            ["Contrast"] = 0,
            ["TintColor"] = nil,
            ["TintColor"] = Color3.new(1, 1, 1)
        })
        v_u_22 = v31
        v31.Completed:Once(function(p32)
            -- upvalues: (copy) v_u_27
            if p32 == Enum.PlaybackState.Completed then
                v_u_27.Enabled = false
            end
        end)
        v31:Play()
    end
end
local v_u_34 = {}
local v_u_35 = {}
local v_u_36 = nil
local function v_u_42() -- name: newComet
    -- upvalues: (copy) v_u_8
    local v37 = Instance.new("Attachment")
    local v38 = Instance.new("Attachment")
    v37.Name = "NukeComet"
    v38.Name = "NukeComet"
    local v39 = Instance.new("Trail")
    v39.Attachment0 = v37
    v39.Attachment1 = v38
    v39.FaceCamera = true
    v39.Lifetime = 0.75
    v39.MinLength = 0.6
    v39.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 226, 130)),
        ColorSequenceKeypoint.new(0.1, Color3.fromRGB(255, 140, 48)),
        ColorSequenceKeypoint.new(0.24, Color3.fromRGB(150, 62, 42)),
        ColorSequenceKeypoint.new(0.42, Color3.fromRGB(88, 80, 80)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 134, 132))
    })
    v39.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0.25), NumberSequenceKeypoint.new(1, 1) })
    v39.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(0.07, 0.75),
        NumberSequenceKeypoint.new(0.45, 1),
        NumberSequenceKeypoint.new(1, 0.25)
    })
    v39.Enabled = false
    v39.Parent = v37
    local v40 = workspace.Terrain
    local v41 = workspace.Terrain
    v37.Parent = v40
    v38.Parent = v41
    return {
        ["A0"] = nil,
        ["A1"] = nil,
        ["Trail"] = nil,
        ["Head"] = nil,
        ["From"] = Vector3.new(0, 0, 0),
        ["V"] = Vector3.new(0, 0, 0),
        ["T"] = 0,
        ["Life"] = 1,
        ["Half"] = 1,
        ["Off"] = 0,
        ["A0"] = v37,
        ["A1"] = v38,
        ["Trail"] = v39,
        ["Head"] = v_u_8.Attach("NukeCometHead", workspace.Terrain, CFrame.new(0, -500, 0))
    }
end
local function v_u_52(p43) -- name: stepComets
    -- upvalues: (copy) v_u_35, (copy) v_u_34, (ref) v_u_36
    for v44 = #v_u_35, 1, -1 do
        local v45 = v_u_35[v44]
        v45.T = v45.T + p43
        if v45.T < v45.Life then
            local v46 = v45.From + v45.V * v45.T + Vector3.new(0, -62, 0) * (v45.T * v45.T / 2)
            local v47 = v45.A0
            local v48 = v45.A1
            local v49 = v46 + Vector3.new(0, 1, 0) * v45.Half
            local v50 = v46 - Vector3.new(0, 1, 0) * v45.Half
            v47.WorldPosition = v49
            v48.WorldPosition = v50
            v45.Head.Attachment.WorldPosition = v46
        elseif v45.Trail.Enabled then
            v45.Trail.Enabled = false
            v45.Head:SetEnabled(false)
            v45.Off = v45.T
        else
            if v45.T <= v45.Off + 1 then
                continue
            end
            table.remove(v_u_35, v44)
            local v51 = v_u_34
            table.insert(v51, v45)
        end
    end
    if #v_u_35 == 0 and v_u_36 then
        v_u_36:Disconnect()
        v_u_36 = nil
    end
end
local function v_u_76(p53, p54) -- name: throw
    -- upvalues: (copy) v_u_34, (copy) v_u_42, (copy) v_u_14, (copy) v_u_35, (ref) v_u_36, (copy) v_u_4, (copy) v_u_52
    local v55 = workspace.CurrentCamera.CFrame.Position - p53
    local v56 = v55.Z
    local v57 = v55.X
    local v58 = math.atan2(v56, v57)
    for v59 = 1, p54.Comets do
        local v60 = table.remove(v_u_34) or v_u_42()
        local v61 = (v59 + v_u_14:NextNumber(-0.3, 0.3)) / p54.Comets * 2 * 3.141592653589793
        local v62 = (v61 - v58 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        if math.abs(v62) < 0.4 then
            v61 = v58 + (v62 < 0 and -0.4 or 0.4)
        end
        local v63 = v_u_14:NextNumber(24, 50)
        local v64 = math.rad(v63)
        local v65 = math.cos(v61)
        local v66 = math.sin(v61)
        local v67 = Vector3.new(v65, 0, v66)
        local v68 = Vector3.new(0, 1, 0) * math.cos(v64) + v67 * math.sin(v64)
        v60.From = p53 + Vector3.new(0, 2, 0) + v68 * p54.Radius * 0.3
        v60.V = v68 * p54.CometSpeed * v_u_14:NextNumber(0.75, 1.1)
        local v69 = 2 * v60.V.Y / 62
        v60.T = 0
        v60.Life = v69
        v60.Off = 0
        v60.Half = p54.CometWidth / 2 * v_u_14:NextNumber(0.75, 1.15)
        local v70 = v60.From + v60.V * v60.T + Vector3.new(0, -62, 0) * (v60.T * v60.T / 2)
        local v71 = v60.A0
        local v72 = v60.A1
        local v73 = v70 + Vector3.new(0, 1, 0) * v60.Half
        local v74 = v70 - Vector3.new(0, 1, 0) * v60.Half
        v71.WorldPosition = v73
        v72.WorldPosition = v74
        v60.Head.Attachment.WorldPosition = v70
        v60.Trail:Clear()
        v60.Trail.Enabled = true
        v60.Head:SetScale(v60.Half)
        v60.Head:SetEnabled(true)
        local v75 = v_u_35
        table.insert(v75, v60)
    end
    if v_u_36 == nil then
        v_u_36 = v_u_4.RenderStepped:Connect(v_u_52)
    end
end
local function v_u_92(p77, p78) -- name: burn
    -- upvalues: (copy) v_u_15, (copy) v_u_14, (copy) v_u_8
    local v79 = { workspace.Terrain }
    local v80 = workspace:FindFirstChild("Map")
    if v80 then
        table.insert(v79, v80)
    end
    v_u_15.FilterDescendantsInstances = v79
    for v81 = 1, p78.Fires do
        local v82 = v81 * 2.4
        local v83 = math.cos(v82)
        local v84 = math.sin(v82)
        local v85 = Vector3.new(v83, 0, v84) * p78.Radius * 0.85
        local v86 = v81 / p78.Fires
        local v87 = p77 + v85 * math.sqrt(v86)
        local v_u_88 = workspace:Raycast(v87 + Vector3.new(0, 12, 0), Vector3.new(0, -30, 0), v_u_15)
        if not v_u_88 then
            continue
        end
        local v_u_89 = v_u_14:NextNumber(0.8, 1.3) > 1.05 and 1.25 or 1
        local v90 = v81 * 0.06 + 0.7
        while v90 < p78.FireFor + 0.7 do
            task.delay(v90, function()
                -- upvalues: (ref) v_u_8, (copy) v_u_88, (copy) v_u_89
                if workspace:GetAttribute("RoundState") ~= "Over" then
                    local v91 = {
                        ["Scale"] = v_u_89
                    }
                    v_u_8.Play("NukeGroundFire", CFrame.new(v_u_88.Position), v91)
                end
            end)
            v90 = v90 + 0.75
        end
    end
end
function v12.Reserve(p93) -- name: Reserve
    -- upvalues: (copy) v_u_13, (copy) v_u_8, (copy) v_u_1, (copy) v_u_34, (copy) v_u_35, (copy) v_u_42
    local v94 = v_u_13[p93]
    if v94 ~= nil then
        for _, v95 in v94.Stages do
            v_u_8.Reserve(v95.Name, 1)
        end
        v_u_8.Reserve("NukeGroundFire", 4)
        v_u_8.Reserve("NukeGroundFire", 4, 1.25)
        if p93 == 3 then
            v_u_8.Reserve("Nuke3Flicker", 2)
            v_u_8.ReserveLaser("NukeBolt")
        end
        local v96 = { "NukeGroundFire" }
        local v97 = {}
        local v_u_98 = {}
        for _, v99 in v94.Stages do
            local v100 = v99.Name
            table.insert(v96, v100)
        end
        for _, v101 in v96 do
            local v102 = v_u_8.Spec(v101)
            for _, v103 in not v102 and {} or v102.Emitters do
                if v97[v103.Texture] then
                    continue
                end
                v97[v103.Texture] = true
                local v104 = Instance.new("Decal")
                v104.Texture = v103.Texture
                table.insert(v_u_98, v104)
            end
        end
        task.spawn(function()
            -- upvalues: (ref) v_u_1, (copy) v_u_98
            v_u_1:PreloadAsync(v_u_98)
        end)
        while #v_u_34 + #v_u_35 < v94.Comets do
            local v105 = v_u_34
            local v106 = v_u_42()
            table.insert(v105, v106)
        end
    end
end
function v12.Play(p107, p108) -- name: Play
    -- upvalues: (copy) v_u_13, (copy) v_u_8, (copy) v_u_33, (copy) v_u_11, (copy) v_u_9, (copy) v_u_20, (copy) v_u_76, (copy) v_u_92
    local v109 = v_u_13
    local v110 = #v_u_13
    local v111 = v109[math.clamp(p108, 1, v110)]
    for _, v112 in v111.Stages do
        local v113 = CFrame.new(p107 + Vector3.new(0, 1, 0) * v112.Up)
        if v112.At <= 0 then
            v_u_8.Play(v112.Name, v113)
        else
            task.delay(v112.At, v_u_8.Play, v112.Name, v113)
        end
    end
    v_u_33(p107, v111.Flash, v111.FlashRange)
    v_u_11.At(p107, v111.Shake, v111.ShakeRange, v111.ShakeFor)
    local v114 = 1 - (workspace.CurrentCamera.CFrame.Position - p107).Magnitude / v111.ShakeRange
    if v111.Thump > 0 and v114 > 0 then
        v_u_11.Thump(v111.Thump * v114, 1.1)
    end
    local v115 = v111.Pitch
    if v_u_9.Has("Explosion") then
        v_u_9.Play("Explosion", p107, 1.4, v115)
    end
    local v116 = v111.Pitch + 0.08
    if v_u_9.Has("Explosion.Distant") then
        v_u_9.Play("Explosion.Distant", p107, 1.3, v116)
    end
    for v117 = 1, v111.Rumbles do
        task.delay(v117 * 0.55, v_u_20, "Explosion.Distant", p107, 0.9 - v117 * 0.18, v111.Pitch * 0.85)
    end
    if (workspace.CurrentCamera.CFrame.Position - p107).Magnitude < 420 then
        task.delay(0.1, v_u_76, p107, v111)
        v_u_92(p107, v111)
        if v111.Extra then
            v111.Extra(p107, v_u_8)
        end
    end
end
return v12
