local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v2:WaitForChild("Services")
local v_u_5 = require(script.Parent:WaitForChild("Buildings"))
local v_u_6 = require(script.Parent:WaitForChild("BuildPackets"))
local v_u_7 = require(v2:WaitForChild("WormSwarm"):WaitForChild("BenchHooks"))
local v_u_8 = require(v4:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_9 = require(v4:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_10 = require(v4:WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_11 = require(script.Parent:WaitForChild("NukeFx"))
local v_u_12 = require(script.Parent:WaitForChild("FrostRig"))
local v_u_13 = require(v4:WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("PlayBounds"))
local v14 = {}
local v_u_15 = Color3.fromRGB(255, 70, 48)
local v16 = Color3.fromRGB(255, 190, 110)
local v_u_17 = CFrame.new(0, -400, 0)
local v_u_18 = Random.new()
local v_u_19 = Color3.fromRGB(255, 214, 160)
local v_u_20 = {
    ["AidStation_T1"] = {
        ["Fire"] = Vector3.new(-2.5, 2.4, 0.2)
    },
    ["AidStation_T2"] = {
        ["Fire"] = Vector3.new(-2.7, 2.4, 0.6),
        ["Lamp"] = nil,
        ["LampRange"] = 14,
        ["Lamp"] = v_u_19
    },
    ["AidStation_T3"] = {
        ["Fire"] = Vector3.new(0, 6.6, 0.4),
        ["Lamp"] = nil,
        ["LampRange"] = 14,
        ["Lamp"] = v_u_19
    },
    ["ChargeShed_T1"] = {
        ["Fire"] = Vector3.new(0, 3, 0.6)
    },
    ["ChargeShed_T2"] = {
        ["Fire"] = Vector3.new(0, 3, 0.6),
        ["Lamp"] = nil,
        ["LampRange"] = 12,
        ["Lamp"] = v_u_19
    },
    ["ChargeShed_T3"] = {
        ["Fire"] = Vector3.new(0, 3, 0.6),
        ["Lamp"] = nil,
        ["LampRange"] = 12,
        ["Lamp"] = v_u_19
    },
    ["LandingBeacon_T1"] = {
        ["Fire"] = Vector3.new(0, 2.6, 2.9),
        ["Lamp"] = nil,
        ["LampRange"] = 14,
        ["Lamp"] = v16
    },
    ["LandingBeacon_T2"] = {
        ["Fire"] = Vector3.new(0, 1.6, 2.9),
        ["Lamp"] = nil,
        ["LampRange"] = 14,
        ["Lamp"] = v16
    },
    ["LandingBeacon_T3"] = {
        ["Fire"] = Vector3.new(0, 1.6, 2.9)
    },
    ["NukeCaller_T1"] = {
        ["Fire"] = Vector3.new(0, 1.6, -0.1),
        ["Low"] = -0.45
    },
    ["NukeCaller_T2"] = {
        ["Fire"] = Vector3.new(0, 1.8, 0.4),
        ["Low"] = -0.8
    },
    ["NukeCaller_T3"] = {
        ["Fire"] = Vector3.new(0, 1.6, 0)
    },
    ["FrostVent_T1"] = {
        ["Fire"] = Vector3.new(-2, 1.2, -0.05),
        ["Lamp"] = nil,
        ["LampRange"] = 10,
        ["Lamp"] = v16
    },
    ["FrostVent_T2"] = {
        ["Fire"] = Vector3.new(2.3, 3.7, 0),
        ["Lamp"] = nil,
        ["LampRange"] = 12,
        ["Lamp"] = v16
    },
    ["FrostVent_T3"] = {
        ["Fire"] = Vector3.new(2.5, 4.7, 0),
        ["Lamp"] = nil,
        ["LampRange"] = 14,
        ["Lamp"] = v16
    }
}
local v_u_21 = {}
local v_u_22 = {}
local v_u_23 = nil
local function v_u_25(p24) -- name: up
    return CFrame.lookAt(p24, p24 + Vector3.new(0, 1, 0))
end
local function v_u_63(p26) -- name: make
    -- upvalues: (copy) v_u_5, (copy) v_u_21, (copy) v_u_20, (copy) v_u_8, (copy) v_u_19, (copy) v_u_12, (copy) v_u_22
    local v27 = p26:GetAttribute("Uid")
    local v28 = v_u_5.ById[p26:GetAttribute("Id")]
    local v29
    if v28 then
        v29 = v28.Tiers[p26:GetAttribute("BuildingTier")]
    else
        v29 = v28
    end
    if not v_u_21[p26] and (typeof(v27) == "number" and (v28 ~= nil and (v28.Support ~= nil and v29 ~= nil))) then
        local v30 = p26:GetPivot()
        local v31 = {
            ["Model"] = p26,
            ["Id"] = v28.Id,
            ["Kind"] = v28.Support,
            ["Uid"] = v27,
            ["Tier"] = v29,
            ["Look"] = v_u_20[v29.Model] or {
                ["Fire"] = Vector3.new(0, 2, 0)
            },
            ["Pivot"] = v30,
            ["Movers"] = {},
            ["Points"] = {},
            ["Base"] = nil,
            ["Clock"] = v30.X * 0.31 + v30.Z * 0.17,
            ["Pace"] = 0,
            ["Lamp"] = nil,
            ["LampOn"] = 0,
            ["Mist"] = {},
            ["Sparks"] = {},
            ["Hum"] = nil,
            ["NextArc"] = 0,
            ["Level"] = p26:GetAttribute("Tank") or 1,
            ["Search"] = nil,
            ["Spin"] = 0,
            ["SpinPace"] = 0,
            ["Sink"] = 0,
            ["LeftAt"] = (-1 / 0),
            ["WasReady"] = false,
            ["Wrecked"] = false,
            ["WreckedAt"] = 0,
            ["Down"] = 0,
            ["Paint"] = {},
            ["Scorched"] = 0,
            ["Fire"] = nil,
            ["Smoke"] = nil,
            ["Offset"] = v30.X * 0.3 + v30.Z * 0.17,
            ["Frost"] = nil
        }
        for _, v32 in p26:GetDescendants() do
            if v32:IsA("Attachment") then
                v31.Points[v32.Name] = v32
            else
                if not v32:IsA("SurfaceAppearance") then
                    continue
                end
                local v33 = v31.Paint
                local v34 = { v32, v32.Color }
                table.insert(v33, v34)
            end
        end
        for _, v35 in p26:GetDescendants() do
            if not v35:IsA("BasePart") then
                continue
            end
            local v36 = string.match(v35.Name, "_(%a+)$")
            if v36 == "Base" then
                v31.Base = v35
            end
            local v37 = v35:GetAttribute("Axis")
            local v38
            if v36 then
                v38 = v31.Points[v36 .. "Pivot"]
            else
                v38 = v36
            end
            if not v36 or (not v38 or typeof(v37) ~= "Vector3") then
                continue
            end
            v31.Movers[v36] = {
                ["Part"] = nil,
                ["Rest"] = nil,
                ["Pivot"] = nil,
                ["Axis"] = nil,
                ["Size"] = nil,
                ["At"] = 0,
                ["Part"] = v35,
                ["Rest"] = v30:ToObjectSpace(v35.CFrame),
                ["Pivot"] = v30:PointToObjectSpace(v38.WorldPosition),
                ["Axis"] = v37.Unit,
                ["Size"] = v35.Size
            }
        end
        local v39 = v31.Base
        local v40 = v31.Points.Light or v31.Points.Lamp
        if v40 and v31.Look.Lamp then
            local v41 = Instance.new("PointLight")
            local v42 = v31.Look.Lamp
            local v43 = v31.Look.LampRange or 12
            v41.Color = v42
            v41.Range = v43
            v41.Brightness = 0
            v41.Shadows = false
            v41.Enabled = false
            v41.Parent = v40
            v31.Lamp = v41
        end
        if v31.Kind == "Aid" then
            for v44 = 1, 8 do
                local v45 = v31.Points["Mist" .. v44]
                if not v45 or (not v45.Parent or v29.Model == "AidStation_T2" and v44 % 2 ~= 0) then
                    continue
                end
                local v46 = v31.Mist
                local v47 = v_u_8.Attach
                local v48 = v45.Parent
                local v49 = v45.CFrame
                table.insert(v46, v47("AidMist", v48, v49))
            end
        elseif v31.Kind == "Shed" and (v31.Points.Spark1 and (v31.Points.Spark2 and v39)) then
            local v50 = v31.Sparks
            local v51 = v_u_8.Attach
            local v52 = v31.Points.Spark1.CFrame
            local v53 = v31.Points.Spark2.CFrame
            table.insert(v50, v51("CoilSparks", v39, v52:Lerp(v53, 0.5)))
        elseif v31.Kind == "Beacon" then
            local v54 = v31.Points.CableBase
            local v55 = v31.Points.CableTop
            if v54 and v55 then
                local v56 = Instance.new("Beam")
                v56.Name = "Cable"
                v56.Attachment0 = v54
                v56.Attachment1 = v55
                v56.Width0 = 0.09
                v56.Width1 = 0.09
                v56.FaceCamera = true
                v56.Segments = 1
                v56.Color = ColorSequence.new(Color3.fromRGB(46, 44, 42))
                v56.Transparency = NumberSequence.new(0)
                v56.LightEmission = 0
                v56.LightInfluence = 1
                v56.Parent = v39
            end
            local v57 = v31.Points.SpotLens
            if v57 and v57.Parent then
                local v58 = Instance.new("Attachment")
                v58.Name = "SpotEnd"
                local v59 = v57.Parent.CFrame:VectorToObjectSpace(v30:VectorToWorldSpace(Vector3.new(0, -0.32, -0.95)))
                v58.Position = v57.Position + v59 * 20
                v58.Parent = v57.Parent
                local v60 = Instance.new("Beam")
                v60.Name = "Searchlight"
                v60.Texture = "rbxassetid://2382169232"
                v60.Attachment0 = v57
                v60.Attachment1 = v58
                v60.Width0 = 0.7
                v60.Width1 = 7
                v60.FaceCamera = true
                v60.Segments = 1
                v60.Color = ColorSequence.new(v_u_19)
                v60.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(0.4, 0.8), NumberSequenceKeypoint.new(1, 1) })
                v60.LightEmission = 0.6
                v60.LightInfluence = 0
                v60.Brightness = 1.5
                v60.Parent = v39
                v31.Search = v60
            end
        elseif v31.Kind == "Nuke" then
            local v61 = p26:GetAttribute("ReadyAt")
            local v62
            if typeof(v61) == "number" then
                v62 = v61 <= workspace:GetServerTimeNow()
            else
                v62 = false
            end
            v31.WasReady = v62
        elseif v31.Kind == "Frost" then
            v_u_12.Make(v31)
        end
        v_u_21[p26] = v31
        v_u_22[v27] = v31
    end
end
local function v_u_68(p64, p65, p66) -- name: turn
    local v67 = p64.Movers[p65]
    if v67 then
        v67.Part.CFrame = p64.Pivot * CFrame.new(v67.Pivot) * CFrame.fromAxisAngle(v67.Axis, p66) * CFrame.new(-v67.Pivot) * v67.Rest
    end
end
local function v_u_80(p69, p70) -- name: level
    local v71 = p69.Movers.Level
    if v71 == nil then
        return
    else
        local v72 = math.clamp(p70, 0.04, 1)
        local v73 = v72 - v71.At
        if math.abs(v73) >= 0.004 then
            v71.At = v72
            local v74 = v71.Size.Y * v72
            local v75 = v71.Part
            local v76 = v71.Size.X
            local v77 = v71.Size.Z
            v75.Size = Vector3.new(v76, v74, v77)
            local v78 = v71.Rest.Position
            local v79 = v78.Y - v71.Size.Y / 2
            v71.Part.CFrame = p69.Pivot * CFrame.new(v78.X, v79 + v74 / 2, v78.Z) * v71.Rest.Rotation
        end
    end
end
local v_u_85 = {
    ["Turn"] = v_u_68,
    ["Slide"] = function(p81, p82, p83) -- name: slide
        local v84 = p81.Movers[p82]
        if v84 and v84.At ~= p83 then
            v84.At = p83
            v84.Part.CFrame = p81.Pivot * CFrame.new(v84.Axis * p83) * v84.Rest
        end
    end,
    ["Level"] = v_u_80
}
local function v_u_95(p86, p87, p88) -- name: bolt
    -- upvalues: (copy) v_u_18, (copy) v_u_8
    local v89 = p87 - p86
    local v90 = v89.Magnitude * 0.18
    local v91 = math.clamp(v90, 0.05, 1)
    local v92 = p86
    for v93 = 1, 3 do
        local v94
        if v93 == 3 then
            v94 = p87
        else
            v94 = p86 + v89 * (v93 / 3) + v_u_18:NextUnitVector() * v91
        end
        v_u_8.Laser("CoilArc", v92, v94, p88)
        v92 = v94
    end
end
local function v_u_104(p96) -- name: dock
    -- upvalues: (copy) v_u_18
    local v97 = {}
    local v98 = p96.Points["Dock" .. 1]
    if v98 then
        local v99 = v98.WorldPosition
        table.insert(v97, v99)
    end
    local v100 = p96.Points["Dock" .. 2]
    if v100 then
        local v101 = v100.WorldPosition
        table.insert(v97, v101)
    end
    local v102 = p96.Points["Dock" .. 3]
    if v102 then
        local v103 = v102.WorldPosition
        table.insert(v97, v103)
    end
    if #v97 > 0 then
        return v97[v_u_18:NextInteger(1, #v97)]
    else
        return nil
    end
end
local function v_u_120(p105, p106, p107) -- name: stepArcs
    -- upvalues: (copy) v_u_18, (copy) v_u_95, (copy) v_u_104, (copy) v_u_8, (copy) v_u_25, (copy) v_u_9
    if p106 < p105.NextArc or p107 > 120 then
        return
    else
        local v108 = p105.Points.Spark1
        local v109 = p105.Points.Spark2
        if v108 and v109 then
            p105.NextArc = p106 + v_u_18:NextNumber(0.07, 0.3)
            local v110 = v108.WorldPosition
            local v111 = v109.WorldPosition
            local v112 = Vector3.new(0, 1, 0) * v_u_18:NextNumber(0, 0.35)
            local v113 = (v111 - v110) * 0.15
            v_u_95(v110 - v113 + v112, v111 + v113 + v112, 1.1)
            local v114 = v_u_18:NextNumber() < 0.12 and v_u_104(p105)
            if v114 then
                local v115 = v_u_95
                if v_u_18:NextNumber() < 0.5 then
                    v111 = v110
                end
                v115(v111, v114, 1.2)
                v_u_8.Play("CoilHit", v_u_25(v114))
            end
            if v_u_18:NextNumber() < 0.1 and p107 < 60 and v_u_9.Has("Pylon.Zap") then
                v_u_9.Play("Pylon.Zap", v110, 0.22, 1.3)
            end
        else
            p105.NextArc = p106 + v_u_18:NextNumber(0.9, 2.4)
            local v116 = v_u_104(p105)
            if v116 then
                local v117 = v_u_18:NextNumber(-0.5, 0.5)
                local v118 = v_u_18:NextNumber(0.25, 0.6)
                local v119 = v_u_18
                v_u_95(v116, v116 + Vector3.new(v117, v118, v119:NextNumber(-0.4, 0.4)), 0.8)
                v_u_8.Play("CoilHit", CFrame.lookAt(v116, v116 + Vector3.new(0, 1, 0)), {
                    ["Scale"] = 0.7
                })
                if p107 < 40 and v_u_9.Has("Pylon.Zap") then
                    v_u_9.Play("Pylon.Zap", v116, 0.15, 1.5)
                    return
                end
            end
            return
        end
    end
end
local v_u_121 = {
    ["HealAura"] = {},
    ["RecallAura"] = {}
}
local function v_u_127(p122) -- name: newAura
    -- upvalues: (copy) v_u_17, (ref) v_u_23, (copy) v_u_8, (copy) v_u_121
    local v123 = "Building" .. p122
    local v124 = Instance.new("Part")
    v124.Name = v123
    v124.Transparency = 1
    v124.Anchored = true
    v124.CanCollide = false
    v124.CanQuery = false
    v124.CanTouch = false
    v124.CastShadow = false
    v124.CFrame = v_u_17
    v124.Size = Vector3.new(2, 3, 1.2)
    v124.Parent = v_u_23
    local v125 = {
        ["Part"] = nil,
        ["Looper"] = nil,
        ["Target"] = nil,
        ["Part"] = v124,
        ["Looper"] = v_u_8.Attach(p122, v124)
    }
    local v126 = v_u_121[p122]
    table.insert(v126, v125)
    return v125
end
local v_u_128 = false
local function v_u_142() -- name: stepAuras
    -- upvalues: (copy) v_u_121, (copy) v_u_1, (ref) v_u_128, (copy) v_u_9, (copy) v_u_127
    local v129 = workspace.CurrentCamera.CFrame.Position
    for v130, v131 in v_u_121 do
        for _, v132 in v_u_1:GetPlayers() do
            local v133 = v132.Character
            if v133 then
                v133 = v133:FindFirstChild("HumanoidRootPart")
            end
            local v134
            if v133 == nil then
                v134 = false
            else
                if v130 == "RecallAura" then
                    v134 = v132:GetAttribute("Recalling") == true
                else
                    local v135 = v132:GetAttribute("AidUntil")
                    if typeof(v135) == "number" then
                        v134 = workspace:GetServerTimeNow() < v135
                    else
                        v134 = false
                    end
                end
                if v134 then
                    v134 = (v133.Position - v129).Magnitude < 120
                end
            end
            if v132 == v_u_1.LocalPlayer and (v130 == "HealAura" and v134 ~= v_u_128) then
                v_u_128 = v134
                if v134 and v133 then
                    local v136 = v133.Position
                    if v_u_9.Has("Heal.Hit") then
                        v_u_9.Play("Heal.Hit", v136, 0.5, nil)
                    end
                end
            end
            local v137 = nil
            for _, v138 in v131 do
                if v138.Target ~= v132 then
                    continue
                end
                v137 = v138
            end
            if v134 and v133 then
                if v137 == nil then
                    for _, v139 in v131 do
                        if v139.Target ~= nil then
                            continue
                        end
                        v137 = v139
                    end
                end
                local v140 = v137 or v_u_127(v130)
                v140.Target = v132
                v140.Part.CFrame = v133.CFrame
                v140.Looper:SetEnabled(true)
            else
                if not v137 then
                    break
                end
                v137.Looper:SetEnabled(false)
                v137.Target = nil
            end
        end
        for _, v141 in v131 do
            if not v141.Target or v141.Target.Parent ~= nil then
                continue
            end
            v141.Looper:SetEnabled(false)
            v141.Target = nil
        end
    end
end
local v_u_143 = nil
local v_u_144 = RaycastParams.new()
v_u_144.FilterType = Enum.RaycastFilterType.Include
local function v_u_148() -- name: filterGround
    -- upvalues: (copy) v_u_144
    local v145 = workspace:FindFirstChild("Map")
    local v146 = v_u_144
    local v147
    if v145 then
        v147 = { workspace.Terrain, v145 }
    else
        v147 = { workspace.Terrain }
    end
    v146.FilterDescendantsInstances = v147
end
local function v_u_162() -- name: newRing
    -- upvalues: (copy) v_u_15, (ref) v_u_143
    local v149 = {
        ["Points"] = nil,
        ["Core"] = nil,
        ["Shade"] = nil,
        ["At"] = nil,
        ["Radius"] = 0,
        ["On"] = false,
        ["Colour"] = nil,
        ["Points"] = {},
        ["Core"] = {},
        ["Shade"] = {},
        ["Colour"] = v_u_15
    }
    for v150 = 1, 28 do
        local v151 = Instance.new("Attachment")
        v151.Parent = v_u_143
        v149.Points[v150] = v151
    end
    for v152 = 1, 28 do
        for v153, v154 in { v149.Shade, v149.Core } do
            local v155 = Instance.new("Beam")
            local v156 = v149.Points[v152]
            local v157 = v149.Points[v152 % 28 + 1]
            v155.Attachment0 = v156
            v155.Attachment1 = v157
            v155.Texture = "rbxassetid://457102813"
            v155.FaceCamera = true
            v155.Segments = 1
            v155.LightInfluence = 0
            v155.Enabled = false
            if v153 == 1 then
                local v158 = ColorSequence.new(Color3.new(0, 0, 0))
                local v159 = NumberSequence.new(0.55)
                v155.Width0 = 1.5
                v155.Width1 = 1.5
                v155.Color = v158
                v155.LightEmission = 0
                v155.Transparency = v159
            else
                local v160 = ColorSequence.new(v_u_15)
                local v161 = NumberSequence.new(0.05)
                v155.Width0 = 0.7
                v155.Width1 = 0.7
                v155.Color = v160
                v155.LightEmission = 0.4
                v155.Transparency = v161
                v155.ZOffset = 0.1
                v155.Brightness = 1.6
            end
            v155.Parent = v_u_143
            v154[v152] = v155
        end
    end
    return v149
end
local function v_u_179(p163, p164, p165, p166) -- name: setRing
    -- upvalues: (copy) v_u_148, (copy) v_u_144
    local v167 = p164 ~= nil
    if v167 ~= p163.On then
        p163.On = v167
        for v168 = 1, 28 do
            local v169 = p163.Core[v168]
            local v170 = p163.Shade[v168]
            v169.Enabled = v167
            v170.Enabled = v167
        end
    end
    if p164 == nil then
        p163.At = nil
        return
    else
        if p166 ~= p163.Colour then
            p163.Colour = p166
            for _, v171 in p163.Core do
                v171.Color = ColorSequence.new(p166)
            end
        end
        if not p163.At or ((p163.At - p164).Magnitude >= 0.3 or p163.Radius ~= p165) then
            p163.At = p164
            p163.Radius = p165
            v_u_148()
            for v172, v173 in p163.Points do
                local v174 = v172 / 28 * 2 * 3.141592653589793
                local v175 = math.cos(v174) * p165
                local v176 = math.sin(v174) * p165
                local v177 = p164 + Vector3.new(v175, 0, v176)
                local v178 = workspace:Raycast(v177 + Vector3.new(0, 14, 0), Vector3.new(0, -34, 0), v_u_144)
                if v178 then
                    v177 = v178.Position
                end
                v173.WorldPosition = v177 + Vector3.new(0, 0.35, 0)
            end
        end
    end
end
local v_u_180 = {}
local v_u_181 = {}
local function v_u_183() -- name: newBomb
    -- upvalues: (copy) v_u_17, (ref) v_u_23, (copy) v_u_8, (copy) v_u_162
    local v182 = Instance.new("Part")
    v182.Name = "NukeBomb"
    v182.Transparency = 1
    v182.Anchored = true
    v182.CanCollide = false
    v182.CanQuery = false
    v182.CanTouch = false
    v182.CastShadow = false
    v182.CFrame = v_u_17
    v182.Shape = Enum.PartType.Cylinder
    v182.Size = Vector3.new(4.6, 1.5, 1.5)
    v182.Color = Color3.fromRGB(96, 98, 84)
    v182.Material = Enum.Material.Metal
    v182.Parent = v_u_23
    return {
        ["Part"] = v182,
        ["Trail"] = v_u_8.Attach("RocketTrail", v182, CFrame.new(2.3, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0), 1.6),
        ["Ring"] = v_u_162()
    }
end
local function v_u_209(p184, p185, p186, p187) -- name: launch
    -- upvalues: (copy) v_u_181, (copy) v_u_183, (copy) v_u_180, (copy) v_u_179, (copy) v_u_15, (copy) v_u_8, (copy) v_u_9, (copy) v_u_25, (copy) v_u_10
    local v188 = table.remove(v_u_181) or v_u_183()
    local v189 = {
        ["Rig"] = nil,
        ["From"] = nil,
        ["Mark"] = nil,
        ["T"] = 0,
        ["Radius"] = nil,
        ["Blast"] = nil,
        ["Up"] = nil,
        ["Trail"] = nil,
        ["Bomb"] = nil,
        ["BombTrail"] = nil,
        ["Ring"] = nil,
        ["Siren"] = nil,
        ["Last"] = nil,
        ["Fell"] = false,
        ["Rig"] = p184
    }
    local v190
    if p184 then
        v190 = p184.Pivot.Position
    else
        v190 = p185
    end
    v189.From = v190
    v189.Mark = p185
    v189.Radius = p186
    v189.Blast = p187
    v189.Bomb = v188.Part
    v189.BombTrail = v188.Trail
    v189.Ring = v188.Ring
    local v191 = v_u_180
    table.insert(v191, v189)
    v_u_179(v189.Ring, p185, p186, v_u_15)
    local v192 = v_u_8.Play
    local v193 = p185 + Vector3.new(0, 0.4, 0)
    v192("OrbitalMarker", CFrame.lookAt(v193, v193 + Vector3.new(0, 1, 0)), {
        ["Scale"] = 1.6
    })
    local v194
    if v_u_9.Has("Final.Siren") then
        v194 = v_u_9.Play("Final.Siren", p185, 1, nil)
    else
        v194 = nil
    end
    v189.Siren = v194
    if p184 ~= nil then
        p184.LeftAt = os.clock()
        p184.WasReady = false
        local v195
        if p184.Points.Exhaust then
            v195 = p184.Points.Exhaust.WorldPosition
        else
            v195 = p184.Pivot.Position
        end
        v_u_8.Play("NukeLiftoff", v_u_25(v195))
        if v_u_9.Has("RecoillessRifle.Fire") then
            v_u_9.Play("RecoillessRifle.Fire", v195, 1, 0.55)
        end
        v_u_10.At(v195, 0.6, 60, 0.6)
        for v196 = 1, 4 do
            local v197 = p184.Points["Vent" .. v196]
            if not v197 then
                continue
            end
            local v198 = v197.WorldPosition - p184.Pivot.Position
            local v199 = v_u_8.Play
            local v200 = CFrame.lookAt
            local v201 = v197.WorldPosition
            local v202 = v197.WorldPosition
            local v203 = v198.X
            local v204 = v198.Z
            v199("Backblast", v200(v201, v202 + Vector3.new(v203, 1.2, v204)), {
                ["Scale"] = 0.6
            })
        end
        local v205 = p184.Movers.Rocket
        if v205 then
            local v206 = p184.Movers.Rocket
            if v206 and v206.Part.Transparency ~= 0 then
                v206.Part.Transparency = 0
            end
            v189.Up = v205.Part
            local v207 = p184.Pivot:VectorToWorldSpace(v205.Axis)
            local v208 = v_u_8.AttachOnce("RocketTrail", v205.Part, v205.Part.CFrame:ToObjectSpace(CFrame.lookAt(v195, v195 + v207, Vector3.new(1, 0, 0))), 1.4)
            v208:SetEnabled(true)
            v189.Trail = v208
        end
    end
end
local function v_u_214(p210, p211) -- name: putAway
    -- upvalues: (copy) v_u_180, (copy) v_u_17, (copy) v_u_179, (copy) v_u_15, (copy) v_u_181
    table.remove(v_u_180, p210)
    p211.Bomb.Transparency = 1
    p211.Bomb.CFrame = v_u_17
    p211.BombTrail:SetEnabled(false)
    v_u_179(p211.Ring, nil, 0, v_u_15)
    local v212 = v_u_181
    local v213 = {
        ["Part"] = p211.Bomb,
        ["Trail"] = p211.BombTrail,
        ["Ring"] = p211.Ring
    }
    table.insert(v212, v213)
end
local function v_u_238(p215) -- name: stepFlights
    -- upvalues: (copy) v_u_180, (copy) v_u_9, (copy) v_u_214, (copy) v_u_5, (copy) v_u_11
    local v216
    if #v_u_180 > 0 then
        v216 = workspace:GetAttribute("RoundState") == "Over"
    else
        v216 = false
    end
    for v217 = #v_u_180, 1, -1 do
        local v218 = v_u_180[v217]
        v218.T = v218.T + p215
        local v219 = v218.Rig
        if v216 then
            if v219 and (v218.Up and v218.Up.Parent) then
                local v220 = v219.Movers.Rocket
                if v220 and v220.Part.Transparency ~= 1 then
                    v220.Part.Transparency = 1
                end
            end
            if v218.Trail then
                v218.Trail:SetEnabled(false)
            end
            if v218.Siren then
                v_u_9.Stop(v218.Siren, 0.6)
            end
            v_u_214(v217, v218)
        else
            if v219 and v218.Up then
                local v221 = v219.Movers.Rocket
                if v218.T < 2.2 and v218.Up.Parent then
                    local v222 = v218.T * 3 + v218.T ^ 2.6 * 26
                    local v223 = v221.At
                    local v224 = v219.Movers.Rocket
                    if v224 and v224.At ~= v222 then
                        v224.At = v222
                        v224.Part.CFrame = v219.Pivot * CFrame.new(v224.Axis * v222) * v224.Rest
                    end
                    if v218.Trail then
                        local v225 = v218.Trail
                        local v226 = v222 - v223
                        v225:Travel((math.max(0, v226)))
                    end
                else
                    if v218.Up.Parent then
                        local v227 = v219.Movers.Rocket
                        if v227 and v227.Part.Transparency ~= 1 then
                            v227.Part.Transparency = 1
                        end
                    end
                    if v218.Trail then
                        v218.Trail:SetEnabled(false)
                    end
                    v218.Up = nil
                end
            end
            local v228 = v_u_5.Nuke.Flight - v218.T
            local v229 = v218.T * v218.T * 3.2
            local v230 = math.sin(v229) > -0.25
            if v218.Ring.Core[1].Enabled ~= v230 then
                for _, v231 in v218.Ring.Core do
                    v231.Enabled = v230
                end
            end
            if v228 <= 0 then
                v_u_214(v217, v218)
                v_u_11.Play(v218.Mark, v218.Blast)
                if not v218.Siren then
                    continue
                end
                v_u_9.Stop(v218.Siren, 0.6)
            else
                if v228 >= 1.5 then
                    continue
                end
                if not v218.Fell then
                    v218.Fell = true
                    v218.Bomb.Transparency = 0
                    v218.BombTrail:SetEnabled(true)
                    local v232 = v218.Mark
                    if v_u_9.Has("Jet.Flyby") then
                        v_u_9.Play("Jet.Flyby", v232, 0.7, 1.4)
                    end
                end
                local v233 = v218.Mark.X - v218.From.X
                local v234 = v218.Mark.Z - v218.From.Z
                local v235 = Vector3.new(v233, 0, v234)
                local v236 = Vector3.new(0, 230, 0) - (v235.Magnitude <= 1 and Vector3.new(1, 0, 0) or v235.Unit) * 60
                local v237 = v218.Mark + v236 * (v228 / 1.5)
                v218.Bomb.CFrame = CFrame.lookAt(v237, v237 - v236) * CFrame.Angles(0, 1.5707963267948966, 0)
                v218.BombTrail:Travel(not v218.Last and 0 or (v237 - v218.Last).Magnitude)
                v218.Last = v237
            end
        end
    end
end
local function v_u_274(p239, p240, p241) -- name: stepNuke
    -- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_68, (copy) v_u_180
    local v242 = p239.Model:GetAttribute("ReadyAt")
    local v243 = typeof(v242) ~= "number" and (1 / 0) or v242 - workspace:GetServerTimeNow()
    local v244 = p240 - p239.LeftAt
    local v245 = p239.Look.Low
    if p239.Movers.Plunger then
        local v246
        if v244 < 1.2 then
            local v247 = (v244 - 0.5) / 0.6
            local v248 = math.clamp(v247, 0, 1)
            v246 = (1 - v248 * v248 * (3 - v248 * 2)) * 0.3
        else
            v246 = 0
        end
        local v249 = p239.Movers.Plunger
        if v249 and v249.At ~= v246 then
            v249.At = v246
            v249.Part.CFrame = p239.Pivot * CFrame.new(v249.Axis * v246) * v249.Rest
        end
    end
    if v244 >= 2.3000000000000003 then
        if v243 > 3 then
            local v250 = p239.Movers.Rocket
            if v250 and v250.Part.Transparency ~= 1 then
                v250.Part.Transparency = 1
            end
            local v251 = v245 or 0
            local v252 = p239.Movers.Rocket
            if v252 and v252.At ~= v251 then
                v252.At = v251
                v252.Part.CFrame = p239.Pivot * CFrame.new(v252.Axis * v251) * v252.Rest
            end
            local v253 = v245 or 0
            local v254 = p239.Movers.Lift
            if v254 and v254.At ~= v253 then
                v254.At = v253
                v254.Part.CFrame = p239.Pivot * CFrame.new(v254.Axis * v253) * v254.Rest
            end
        elseif v245 then
            local v255 = 1 - math.max(v243, 0) / 3
            local v256 = math.clamp(v255, 0, 1)
            local v257 = v245 * (1 - v256 * v256 * (3 - v256 * 2))
            local v258 = p239.Movers.Rocket
            if v258 and v258.Part.Transparency ~= 0 then
                v258.Part.Transparency = 0
            end
            local v259 = p239.Movers.Rocket
            if v259 and v259.At ~= v257 then
                v259.At = v257
                v259.Part.CFrame = p239.Pivot * CFrame.new(v259.Axis * v257) * v259.Rest
            end
            local v260 = p239.Movers.Lift
            if v260 and v260.At ~= v257 then
                v260.At = v257
                v260.Part.CFrame = p239.Pivot * CFrame.new(v260.Axis * v257) * v260.Rest
            end
        elseif v243 < 0.6 then
            local v261 = p239.Movers.Rocket
            local v262 = p239.Points.Smoke
            if v261 and (v261.Part.Transparency > 0.5 and v262) then
                for v263 = 1, 5 do
                    local v264 = v_u_8.Play
                    local v265 = v262.WorldPosition + Vector3.new(0, 1, 0) * v263 * 0.9
                    v264("TurretSmoke", CFrame.lookAt(v265, v265 + Vector3.new(0, 1, 0)), {
                        ["Scale"] = 3
                    })
                end
            end
            local v266 = p239.Movers.Rocket
            if v266 and v266.At ~= 0 then
                v266.At = 0
                v266.Part.CFrame = p239.Pivot * CFrame.new(v266.Axis * 0) * v266.Rest
            end
            local v267 = p239.Movers.Rocket
            if v267 and v267.Part.Transparency ~= 0 then
                v267.Part.Transparency = 0
            end
        end
        local v268 = v243 <= 0
        if v268 and (not p239.WasReady and p239.Points.Control) then
            local v269 = p239.Points.Control.WorldPosition
            if v_u_9.Has("OrbitalLaser.Click") then
                v_u_9.Play("OrbitalLaser.Click", v269, 0.8, nil)
            end
        end
        p239.WasReady = v268
    end
    v_u_68(p239, "Dish", p239.Clock * 0.5)
    local v270 = p239.SpinPace
    local v271 = #v_u_180 > 0 and not p239.Wrecked and 7 or 0
    local v272 = -p241 * 2
    local v273 = 1 - math.exp(v272)
    p239.SpinPace = v270 + (v271 - v270) * v273
    p239.Spin = p239.Spin + p239.SpinPace * p241
    v_u_68(p239, "Siren", p239.Spin)
end
local function v_u_280(p275, p276) -- name: scorch
    if p276 ~= p275.Scorched then
        local v277 = p276 - p275.Scorched
        if math.abs(v277) >= 0.02 or (p276 == 0 or p276 == 1) then
            p275.Scorched = p276
            for _, v278 in p275.Paint do
                local v279 = v278[2]
                v278[1].Color = v279:Lerp(Color3.new(v279.R * 0.6, v279.G * 0.57, v279.B * 0.54), p276)
            end
            return
        end
    end
end
local function v_u_284(p281) -- name: burning
    -- upvalues: (copy) v_u_8
    local v282 = p281.Base
    if not p281.Smoke and v282 ~= nil then
        local v283 = v282.CFrame:ToObjectSpace(p281.Pivot * CFrame.new(p281.Look.Fire))
        p281.Fire = v_u_8.Attach("WreckFire", v282, v283)
        p281.Smoke = v_u_8.Attach("WreckSmoke", v282, v283)
    end
end
local function v_u_306(p_u_285, p286, p287, p288) -- name: stepWreck
    -- upvalues: (copy) v_u_284, (copy) v_u_8, (copy) v_u_95, (copy) v_u_18, (copy) v_u_9, (copy) v_u_280
    local v289 = p_u_285.Model:GetAttribute("Wrecked") == true
    if v289 ~= p_u_285.Wrecked then
        p_u_285.Wrecked = v289
        local v_u_290 = p_u_285.Pivot * p_u_285.Look.Fire
        if v289 then
            v_u_284(p_u_285)
            p_u_285.WreckedAt = p287
            if p288 < 300 then
                v_u_8.Play("FragExplosion", CFrame.lookAt(v_u_290, v_u_290 + Vector3.new(0, 1, 0)), {
                    ["Scale"] = 0.6
                })
                v_u_8.Play("ChewMetal", CFrame.lookAt(v_u_290, v_u_290 + Vector3.new(0, 1, 0)), {
                    ["Scale"] = 2.5
                })
                if p_u_285.Kind == "Shed" then
                    for _ = 1, 4 do
                        v_u_95(v_u_290, v_u_290 + v_u_18:NextUnitVector() * v_u_18:NextNumber(1.5, 3), 1.6)
                    end
                end
                if v_u_9.Has("Copter.Crash") then
                    v_u_9.Play("Copter.Crash", v_u_290, 0.5, 1.25)
                end
            end
        elseif p288 < 300 then
            for v_u_291 = 1, 4 do
                task.delay(v_u_291 * 0.25, function()
                    -- upvalues: (copy) p_u_285, (copy) v_u_291, (copy) v_u_290, (ref) v_u_8
                    local v292 = p_u_285.Pivot
                    local v293 = v_u_291 * 1.7
                    local v294 = math.cos(v293)
                    local v295 = v_u_291 * 1.7
                    local v296 = math.sin(v295)
                    local v297 = v292:VectorToWorldSpace((Vector3.new(v294, 0.4, v296)))
                    local v298 = v_u_290 + v297 * 1.2
                    v_u_8.Play("ChewMetal", CFrame.lookAt(v298, v298 + v297), {
                        ["Scale"] = 2
                    })
                end)
            end
            if v_u_9.Has("M2.Deploy") then
                v_u_9.Play("M2.Deploy", v_u_290, 0.8, nil)
            end
        end
    end
    local v299 = p_u_285.Down
    local v300
    if v289 then
        v300 = p286 / 0.9
    else
        v300 = -p286 / 1.2
    end
    local v301 = v299 + v300
    p_u_285.Down = math.clamp(v301, 0, 1)
    local v302 = v_u_280
    local v303
    if v289 then
        v303 = (p287 - p_u_285.WreckedAt - 0.5) / 0.8
    else
        v303 = p_u_285.Down
    end
    v302(p_u_285, (math.clamp(v303, 0, 1)))
    if p_u_285.Smoke and p_u_285.Fire then
        local v304 = p288 < 120
        p_u_285.Smoke:SetEnabled(v289 and v304)
        local v305 = p_u_285.Fire
        if v289 then
            if v304 then
                v304 = p287 - p_u_285.WreckedAt < 8
            end
        else
            v304 = v289
        end
        v305:SetEnabled(v304)
    end
end
local function v_u_350(p307, p308, p309, p310) -- name: stepRig
    -- upvalues: (copy) v_u_18, (copy) v_u_80, (copy) v_u_68, (copy) v_u_120, (copy) v_u_9, (copy) v_u_274, (copy) v_u_12, (copy) v_u_85
    local v311 = p310 < 120
    local v312 = p307.Pace
    local v313 = p307.Wrecked and 0 or 1
    local v314 = -p308 * (p307.Wrecked and 1.2 or 2)
    local v315 = 1 - math.exp(v314)
    p307.Pace = v312 + (v313 - v312) * v315
    p307.Clock = p307.Clock + p308 * p307.Pace
    local v316 = p307.Clock
    local v317 = p307.Lamp
    if v317 then
        local v318 = p307.Pace
        if p307.Wrecked then
            v318 = p309 - p307.WreckedAt < 1.4 and v_u_18:NextNumber() < 0.5 and 1 or 0
        elseif p307.Kind == "Beacon" then
            v318 = v318 * ((p309 + p307.Offset) % 1.6 < 0.8 and 1 or 0.35)
        end
        local v319 = v318 - p307.LampOn
        if math.abs(v319) > 0.02 then
            p307.LampOn = v318
            v317.Brightness = v318 * 1.5
            v317.Enabled = v318 > 0.02
        end
    end
    if p307.Kind == "Aid" then
        local v320
        if p307.Model:GetAttribute("Healing") == true then
            v320 = not p307.Wrecked
        else
            v320 = false
        end
        local v321 = p307.Level
        local v322 = p307.Wrecked and 0 or (p307.Model:GetAttribute("Tank") or 1)
        local v323 = -p308 * 5
        local v324 = 1 - math.exp(v323)
        p307.Level = v321 + (v322 - v321) * v324
        v_u_80(p307, p307.Level)
        local v325 = p307.SpinPace
        local v326 = -p308 * 3
        local v327 = 1 - math.exp(v326)
        p307.SpinPace = v325 + ((v320 and 1 or 0) - v325) * v327
        p307.Spin = p307.Spin + p307.SpinPace * p308
        if p307.SpinPace > 0.01 then
            local v328 = v_u_68
            local v329 = p307.Spin * 5
            local v330 = math.sin(v329) * 21 + -1
            v328(p307, "PumpHandle", (math.rad(v330)))
            v_u_68(p307, "PumpWheel", p307.Spin * 6)
            v_u_68(p307, "SprayHead", p307.Spin * 1.6)
        end
        for _, v331 in p307.Mist do
            v331:SetEnabled(v320 and v311)
        end
    elseif p307.Kind == "Shed" then
        if p307.Pace > 0.01 then
            v_u_68(p307, "Crank", v316 * 2.4)
            v_u_68(p307, "Fan", v316 * 9)
            v_u_68(p307, "Flywheel", v316 * 5)
        end
        for _, v332 in p307.Sparks do
            local v333
            if v311 then
                v333 = not p307.Wrecked
            else
                v333 = v311
            end
            v332:SetEnabled(v333)
        end
        if not p307.Wrecked then
            v_u_120(p307, p309, p310)
        end
        if p307.Tier.Specials then
            local v334 = not p307.Wrecked
            if v334 then
                v334 = p310 < 70
            end
            if v334 and (p307.Hum == nil and v_u_9.Has("Pylon.Hum")) then
                local v335 = v_u_9.Loop("Pylon.Hum", p307.Base)
                v335:SetVolume(0.45)
                p307.Hum = v335
                return
            end
            if not v334 and p307.Hum then
                p307.Hum:Stop(0.5)
                p307.Hum = nil
                return
            end
        end
    elseif p307.Kind == "Beacon" then
        if p307.Pace > 0.01 then
            local v336 = v_u_68
            local v337 = v316 * 0.55 + p307.Offset
            local v338 = math.sin(v337) * 0.6
            local v339 = v316 * 1.3
            v336(p307, "Windsock", v338 + math.sin(v339) * 0.1)
            v_u_68(p307, "Spot", v316 * 0.5)
        end
        if p307.Movers.Balloon then
            local v340 = p307.Sink
            local v341 = p307.Wrecked and 1 or 0
            local v342 = -p308 * 0.9
            local v343 = 1 - math.exp(v342)
            p307.Sink = v340 + (v341 - v340) * v343
            local v344 = v316 * 0.8 + p307.Offset
            local v345 = math.sin(v344) * 0.35 + 1.1
            local v346 = p307.Sink
            local v347 = v345 + (0 - v345) * v346
            v_u_68(p307, "Drum", v347 / 1.8 * 2 * 3.141592653589793)
            local v348 = p307.Movers.Balloon
            if v348 and v348.At ~= v347 then
                v348.At = v347
                v348.Part.CFrame = p307.Pivot * CFrame.new(v348.Axis * v347) * v348.Rest
            end
        end
        local v349 = p307.Search
        if v349 then
            if v311 then
                v311 = not p307.Wrecked
            end
            v349.Enabled = v311
            return
        end
    else
        if p307.Kind == "Nuke" then
            v_u_274(p307, p309, p308)
            return
        end
        if p307.Kind == "Frost" then
            v_u_12.Step(p307, p308, p309, p310, v_u_85)
        end
    end
end
local function v_u_358(p351) -- name: step
    -- upvalues: (copy) v_u_238, (copy) v_u_12, (copy) v_u_142, (copy) v_u_21, (copy) v_u_22, (copy) v_u_306, (copy) v_u_350
    local v352 = math.min(p351, 0.1)
    v_u_238(v352)
    v_u_12.StepRings(v352)
    v_u_142()
    if next(v_u_21) ~= nil then
        local v353 = os.clock()
        local v354 = workspace.CurrentCamera.CFrame.Position
        for v355, v356 in v_u_21 do
            if v355.Parent == nil then
                v_u_21[v355] = nil
                if v_u_22[v356.Uid] == v356 then
                    v_u_22[v356.Uid] = nil
                end
                if not v356.Hum then
                    continue
                end
                v356.Hum:Stop(0.2)
            else
                local v357 = (v356.Pivot.Position - v354).Magnitude
                v_u_306(v356, v352, v353, v357)
                if v357 >= 350 then
                    continue
                end
                v_u_350(v356, v352, v353, v357)
            end
        end
    end
end
local function v_u_379(p359, p360, p_u_361) -- name: onFx
    -- upvalues: (copy) v_u_22, (copy) v_u_6, (copy) v_u_209, (copy) v_u_104, (copy) v_u_18, (copy) v_u_95, (copy) v_u_8, (copy) v_u_9, (copy) v_u_25, (copy) v_u_10, (copy) v_u_12
    local v_u_362 = v_u_22[p359]
    local v363 = v_u_6.Fx
    if p360 == v363.Nuke then
        v_u_209(v_u_362, p_u_361, not v_u_362 and 28 or v_u_362.Tier.Blast, not v_u_362 and 2 or v_u_362.Model:GetAttribute("BuildingTier"))
        return
    elseif (p_u_361 - workspace.CurrentCamera.CFrame.Position).Magnitude > 300 then
        return
    elseif p360 == v363.Charge then
        for v_u_364 = 0, 2 do
            task.delay(v_u_364 * 0.11, function()
                -- upvalues: (copy) v_u_362, (copy) v_u_364, (ref) v_u_104, (copy) p_u_361, (ref) v_u_18, (ref) v_u_95, (ref) v_u_8
                local v365
                if v_u_362 == nil then
                    v365 = nil
                elseif v_u_362.Points.Spark1 and v_u_364 == 1 then
                    v365 = v_u_362.Points.Spark1.WorldPosition
                else
                    v365 = v_u_104(v_u_362)
                end
                if v365 then
                    local v366 = p_u_361
                    local v367 = v_u_18:NextNumber(-0.5, 0.5)
                    local v368 = v_u_18:NextNumber(-0.6, 0.6)
                    local v369 = v_u_18
                    local v370 = v366 + Vector3.new(v367, v368, v369:NextNumber(-0.5, 0.5))
                    v_u_95(v365, v370, 1.7)
                    v_u_8.Play("CoilHit", CFrame.lookAt(v370, v370 + Vector3.new(0, 1, 0)), {
                        ["Scale"] = 1.3
                    })
                end
            end)
        end
        if v_u_9.Has("Pylon.Zap") then
            v_u_9.Play("Pylon.Zap", p_u_361, 0.8, 0.9)
        end
        if v_u_9.Has("UI.ReloadDone") then
            v_u_9.Play("UI.ReloadDone", p_u_361, 0.7, 1.1)
        end
    else
        if p360 == v363.Land then
            if v_u_362 then
                p_u_361 = v_u_362.Pivot.Position
            end
            v_u_8.Play("BeaconLand", v_u_25(p_u_361 + Vector3.new(0, 0.3, 0)))
            if v_u_9.Has("Thumper.Pound") then
                v_u_9.Play("Thumper.Pound", p_u_361, 0.5, 1.4)
            end
            if v_u_362 and v_u_362.Tier.Cannons then
                for v371 = 1, 4 do
                    local v372 = v_u_362.Points["Blast" .. v371]
                    if not v372 then
                        continue
                    end
                    local v373 = v372.WorldPosition
                    local v374 = v373 - p_u_361
                    local v375 = v_u_8.Play
                    local v376 = CFrame.lookAt
                    local v377 = v374.X
                    local v378 = v374.Z
                    v375("AirCannon", v376(v373, v373 + Vector3.new(v377, 0.25, v378)))
                end
                if v_u_9.Has("GL.Fire") then
                    v_u_9.Play("GL.Fire", p_u_361, 1, 0.65)
                end
                v_u_10.At(p_u_361, 0.4, 40, 0.3)
                return
            end
        else
            if p360 == v363.Frost then
                v_u_12.Blast(v_u_362, p_u_361)
                return
            end
            if p360 == v363.Recall and v_u_9.Has("Grapple.Reel") then
                v_u_9.Play("Grapple.Reel", p_u_361, 0.8, 0.9)
                return
            end
        end
        return
    end
end
local v_u_380 = nil
local v_u_381 = Color3.fromRGB(150, 150, 156)
local function v_u_388() -- name: crosshair
    -- upvalues: (copy) v_u_148, (copy) v_u_5, (copy) v_u_144, (copy) v_u_13
    local v382 = workspace.CurrentCamera
    local v383 = v382.ViewportSize
    local v384 = v382:ViewportPointToRay(v383.X / 2, v383.Y / 2)
    v_u_148()
    local v385 = workspace:Raycast(v384.Origin, v384.Direction * v_u_5.Nuke.Range, v_u_144)
    if v385 == nil then
        return nil, false
    end
    local v386 = v385.Position
    if v385.Normal.Y < 0.35 then
        local v387 = workspace:Raycast(v386 + v385.Normal * 1.5, Vector3.new(0, -80, 0), v_u_144)
        if v387 then
            v386 = v387.Position
        end
    end
    return v386, v_u_13.Inside(v386)
end
function v14.Aim(p389) -- name: Aim
    -- upvalues: (ref) v_u_380, (copy) v_u_179, (copy) v_u_15, (copy) v_u_162, (copy) v_u_388, (copy) v_u_381
    if p389 == nil then
        if v_u_380 then
            v_u_179(v_u_380, nil, 0, v_u_15)
        end
        return nil
    else
        local v390 = v_u_380 or v_u_162()
        v_u_380 = v390
        local v391, v392 = v_u_388()
        local v393 = v_u_179
        local v394
        if v392 then
            v394 = v_u_15
        else
            v394 = v_u_381
        end
        v393(v390, v391, p389, v394)
        if v392 then
            return v391
        else
            return nil
        end
    end
end
function v14.Init() -- name: Init
    -- upvalues: (ref) v_u_23, (copy) v_u_12, (ref) v_u_143, (copy) v_u_17, (copy) v_u_6, (copy) v_u_379, (copy) v_u_181, (copy) v_u_183, (copy) v_u_8, (copy) v_u_5, (copy) v_u_11, (copy) v_u_127, (copy) v_u_63, (copy) v_u_21, (copy) v_u_284, (copy) v_u_3, (copy) v_u_358, (copy) v_u_7
    v_u_23 = Instance.new("Folder")
    v_u_23.Name = "SupportFX"
    v_u_23.Parent = workspace.CurrentCamera
    v_u_12.Init(v_u_23)
    local v395 = Instance.new("Part")
    v395.Name = "Rings"
    v395.Transparency = 1
    v395.Anchored = true
    v395.CanCollide = false
    v395.CanQuery = false
    v395.CanTouch = false
    v395.CastShadow = false
    v395.CFrame = v_u_17
    v_u_143 = v395
    v_u_143.Size = Vector3.new(0.05, 0.05, 0.05)
    v_u_143.CFrame = CFrame.identity
    v_u_143.Parent = v_u_23
    v_u_6.Support.OnClientEvent:Connect(v_u_379)
    task.spawn(function()
        -- upvalues: (ref) v_u_181, (ref) v_u_183, (ref) v_u_8, (ref) v_u_5, (ref) v_u_11, (ref) v_u_127
        local v396 = v_u_181
        local v397 = v_u_183()
        table.insert(v396, v397)
        v_u_8.ReserveLaser("CoilArc")
        for v398 in v_u_5.ById.NukeCaller.Tiers do
            v_u_11.Reserve(v398)
            task.wait()
        end
        v_u_127("HealAura")
        v_u_127("RecallAura")
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_63, (ref) v_u_21, (ref) v_u_284
        local v399 = workspace:WaitForChild("Structures")
        local function v_u_403(p400, p401) -- name: added
            -- upvalues: (ref) v_u_63, (ref) v_u_21, (ref) v_u_284
            if p400:IsA("Model") and p400:GetAttribute("Building") then
                if not p401 then
                    task.wait()
                end
                if p400.Parent then
                    v_u_63(p400)
                    local v402 = v_u_21[p400]
                    if v402 and (p401 and p400:GetAttribute("Wrecked")) then
                        v402.Wrecked = true
                        v402.Down = 1
                        v402.WreckedAt = (-1 / 0)
                        v402.Pace = 0
                        v402.Sink = 1
                        v_u_284(v402)
                    end
                end
            end
        end
        v399.ChildAdded:Connect(function(p404)
            -- upvalues: (copy) v_u_403
            v_u_403(p404, false)
        end)
        for _, v405 in v399:GetChildren() do
            v_u_403(v405, true)
        end
    end)
    v_u_3.RenderStepped:Connect(function(p406)
        -- upvalues: (ref) v_u_358, (ref) v_u_7
        local v407 = os.clock()
        v_u_358(p406)
        v_u_7.Time_("build", v407)
    end)
end
function v14.Debug() -- name: Debug
    -- upvalues: (copy) v_u_21, (copy) v_u_180
    return v_u_21, v_u_180
end
return v14
