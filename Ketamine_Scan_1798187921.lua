local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = v_u_3:IsStudio()
local v5 = script.Parent:WaitForChild("Shared")
local v_u_6 = require(v5:WaitForChild("CombatConfig"))
local v_u_7 = require(v5:WaitForChild("ArsenalPackets"))
local v_u_8 = require(script.Parent:WaitForChild("VFX"))
local v_u_9 = nil
local v10, v11 = pcall(function()
    return require(script.Parent:WaitForChild("SaltRingMesh"))
end)
if v10 then
    v_u_9 = v11
else
    warn("GadgetFx3: SaltRingMesh failed to load, salt lines won\'t draw: " .. tostring(v11))
end
local v_u_12 = require(v_u_2:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_13 = require(v_u_2:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_14 = v_u_7.Kinds
local v_u_15 = v_u_6.ClusterGrenade
local v_u_16 = v_u_6.RallyBanner
local v_u_17 = v_u_6.SaltRing
local v_u_18 = v_u_1.LocalPlayer
local v_u_19 = CFrame.new(0, -400, 0)
local v_u_20 = Color3.fromRGB(200, 242, 90)
local v_u_21 = {
    3,
    6,
    10,
    14
}
local v22 = {
    ["Fired"] = nil
}
local v_u_23 = nil
local v_u_24 = {}
local function v_u_38() -- name: newBomblet
    -- upvalues: (copy) v_u_2, (copy) v_u_19, (ref) v_u_23, (copy) v_u_24
    local v25 = v_u_2:FindFirstChild("Assets")
    local v26
    if v25 == nil then
        v26 = nil
    else
        local v27 = v25:FindFirstChild("Batch3")
        v26 = v27 and v27:FindFirstChild("ClusterBomblet") or v25:FindFirstChild("ClusterBomblet")
    end
    local v28 = {}
    local v29 = {}
    if v26 and v26:IsA("Model") then
        local v30 = v26:Clone()
        v30:ScaleTo(v30:GetScale() * 2.4)
        local v31 = v30:GetPivot()
        for _, v32 in v30:GetDescendants() do
            if not v32:IsA("BasePart") then
                continue
            end
            v32.Anchored = true
            v32.CanCollide = false
            v32.CanQuery = false
            v32.CanTouch = false
            v32.CastShadow = false
            table.insert(v28, v32)
            local v33 = v32.CFrame
            table.insert(v29, v31:ToObjectSpace(v33))
        end
        for _, v34 in v30:GetDescendants() do
            if not (v34:IsA("JointInstance") or v34:IsA("WeldConstraint")) then
                continue
            end
            v34:Destroy()
        end
        v30:PivotTo(v_u_19)
        v30.Parent = v_u_23
    else
        local v35 = Instance.new("Part")
        v35.Name = "BombletStandIn"
        v35.Size = Vector3.new(0.2, 0.9, 0.2)
        v35.Color = Color3.fromRGB(105, 108, 99)
        v35.Material = Enum.Material.Metal
        v35.Anchored = true
        v35.CanCollide = false
        v35.CanQuery = false
        v35.CanTouch = false
        v35.CastShadow = false
        v35.CFrame = v_u_19
        v35.Parent = v_u_23
        v29 = { CFrame.identity }
        v28 = { v35 }
    end
    local v36 = {
        ["Parts"] = nil,
        ["Offsets"] = nil,
        ["Busy"] = false,
        ["From"] = Vector3.new(0, 0, 0),
        ["To"] = Vector3.new(0, 0, 0),
        ["Vy"] = 0,
        ["T"] = 0,
        ["Dur"] = 0.4,
        ["Spin"] = 0,
        ["Sound"] = false,
        ["Parts"] = v28,
        ["Offsets"] = v29
    }
    local v37 = v_u_24
    table.insert(v37, v36)
    return v36
end
local v_u_39 = {}
local v_u_40 = {}
local v_u_41 = {}
local function v_u_57(p42, p43, p44, p45, p46) -- name: launchBomblet
    -- upvalues: (copy) v_u_24, (copy) v_u_38, (copy) v_u_15, (copy) v_u_41
    local v47 = nil
    for _, v48 in v_u_24 do
        if v48.Busy then
            continue
        end
        v47 = v48
    end
    if v47 == nil then
        v47 = v_u_38()
        v_u_38()
        v_u_38()
        v_u_38()
        v_u_38()
        v_u_38()
    end
    local v49 = v_u_15.BombletGravity
    local v50 = math.max(p46, 0.05)
    v47.Busy = true
    v47.From = p44
    v47.To = p45
    v47.T = 0
    v47.Dur = v50
    v47.Vy = (p45.Y - p44.Y + 0.5 * v49 * v50 * v50) / v50
    v47.Spin = math.random() * 3.141592653589793 * 2
    local v51 = tostring(p42)
    local v52 = os.clock() * 2
    local v53 = math.floor(v52)
    local v54 = v51 .. ":" .. tostring(v53)
    local v55 = v_u_41[v54] or 0
    local v56
    if v55 < 2 then
        v56 = (p43 == 1 or p43 == 4) and true or v55 == 0
    else
        v56 = false
    end
    v47.Sound = v56
    if v47.Sound then
        v_u_41[v54] = v55 + 1
    end
end
local function v_u_91(p58) -- name: stepBomblets
    -- upvalues: (copy) v_u_15, (copy) v_u_24, (copy) v_u_19, (copy) v_u_39, (copy) v_u_40, (copy) v_u_8, (copy) v_u_12, (copy) v_u_13, (copy) v_u_41
    local v59 = v_u_15.BombletGravity
    local v60 = false
    for _, v61 in v_u_24 do
        if not v61.Busy then
            continue
        end
        v61.T = v61.T + p58
        if v61.T >= v61.Dur then
            v61.Busy = false
            local v62 = v_u_19
            for v63, v64 in v61.Parts do
                local v65 = v_u_39
                table.insert(v65, v64)
                local v66 = v_u_40
                local v67 = v62 * v61.Offsets[v63]
                table.insert(v66, v67)
            end
            local v68 = v61.To
            v_u_8.Play("BombletBlast", CFrame.lookAt(v68, v68 + Vector3.new(0, 1, 0)))
            if v61.Sound then
                local v69 = v_u_12.Has("Cluster.Blast") and "Cluster.Blast" or "Frag.Explode"
                local v70 = 1.15 + math.random() * 0.2
                if v_u_12.Has(v69) then
                    v_u_12.Play(v69, v68, 0.55, v70)
                end
            end
            if v60 then
                break
            end
            v_u_13.At(v68, 0.5, 30, 0.2)
            v60 = true
        else
            local v71 = v61.T
            local v72 = v61.From:Lerp(v61.To, v71 / v61.Dur)
            local v73 = v61.From.Y + v61.Vy * v71 - 0.5 * v59 * v71 * v71
            local v74 = v72.X
            local v75 = v72.Z
            local v76 = Vector3.new(v74, v73, v75)
            local v77 = (v61.To.X - v61.From.X) / v61.Dur
            local v78 = v61.Vy - v59 * v71
            local v79 = (v61.To.Z - v61.From.Z) / v61.Dur
            local v80 = Vector3.new(v77, v78, v79)
            local v81 = v80.Magnitude <= 0.01 and Vector3.new(0, 1, 0) or -v80.Unit
            local v82 = v81.Y
            local v83 = v81:Cross(math.abs(v82) > 0.95 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit
            v61.Spin = v61.Spin + p58 * 14
            local v84 = CFrame.fromMatrix(v76, v83, v81) * CFrame.Angles(0, v61.Spin, 0)
            for v85, v86 in v61.Parts do
                local v87 = v_u_39
                table.insert(v87, v86)
                local v88 = v_u_40
                local v89 = v84 * v61.Offsets[v85]
                table.insert(v88, v89)
            end
        end
    end
    local v90 = v_u_41
    table.clear(v90)
end
local v_u_92 = {}
local v_u_93 = {}
local function v_u_99() -- name: newRing
    -- upvalues: (copy) v_u_93, (copy) v_u_16, (copy) v_u_20, (copy) v_u_19, (ref) v_u_23
    local v94 = table.remove(v_u_93)
    if v94 then
        return v94
    end
    local v95 = Instance.new("Part")
    v95.Name = "RallyReach"
    local v96 = v_u_16.Radius * 2
    local v97 = v_u_16.Radius * 2
    v95.Size = Vector3.new(v96, 0.05, v97)
    v95.Transparency = 1
    v95.Anchored = true
    v95.CanCollide = false
    v95.CanQuery = false
    v95.CanTouch = false
    v95.CastShadow = false
    local v98 = Instance.new("Decal")
    v98.Face = Enum.NormalId.Top
    v98.Texture = "rbxassetid://7735631112"
    v98.Color3 = v_u_20
    v98.Transparency = 0.35
    v98.Parent = v95
    v95.CFrame = v_u_19
    v95.Parent = v_u_23
    return v95
end
local function v_u_103(p100) -- name: findBannerModel
    local v101 = workspace:FindFirstChild("Deployables")
    if v101 == nil then
        return nil
    end
    for _, v102 in v101:GetChildren() do
        if not v102:IsA("Model") or (v102:GetAttribute("Owner") ~= p100 or v102.Name ~= "RallyBanner") then
            continue
        end
        return v102
    end
    return nil
end
local v_u_104 = {
    Vector3.new(0, 3.93, 0),
    Vector3.new(-0.444, 3.93, 0),
    Vector3.new(-0.831, 3.93, 0),
    Vector3.new(-1.219, 3.93, 0)
}
local function v_u_119(p105, p106) -- name: bindModel
    -- upvalues: (copy) v_u_104
    p105.Model = p106
    local v107 = p105.Cloth
    table.clear(v107)
    local v108 = p105.Rest
    table.clear(v108)
    local v109 = p105.Hinge
    table.clear(v109)
    local v110 = p106:GetPivot()
    local v111 = p106:GetScale()
    for v112 = 1, 4 do
        local v113 = p106:FindFirstChild("Cloth" .. v112, true)
        if not (v113 and v113:IsA("BasePart")) then
            continue
        end
        local v114 = p105.Cloth
        table.insert(v114, v113)
        local v115 = p105.Rest
        local v116 = v113.CFrame
        table.insert(v115, v110:ToObjectSpace(v116))
        local v117 = p105.Hinge
        local v118 = v_u_104[v112] * v111
        table.insert(v117, v118)
    end
end
local function v_u_130(p_u_120, p121, p122) -- name: bannerUp
    -- upvalues: (copy) v_u_92, (copy) v_u_19, (copy) v_u_93, (copy) v_u_99, (copy) v_u_8, (copy) v_u_12, (copy) v_u_103, (copy) v_u_119
    local v123 = v_u_92[p_u_120]
    if v123 then
        v123.Ring.CFrame = v_u_19
        local v124 = v_u_93
        local v125 = v123.Ring
        table.insert(v124, v125)
    end
    local v126 = v_u_99()
    v126.CFrame = CFrame.new(p121 + Vector3.new(0, 0.08, 0))
    local v_u_127 = {
        ["UserId"] = nil,
        ["Pos"] = nil,
        ["Model"] = nil,
        ["Cloth"] = nil,
        ["Rest"] = nil,
        ["Hinge"] = nil,
        ["EndAt"] = nil,
        ["Ring"] = nil,
        ["Phase"] = nil,
        ["UserId"] = p_u_120,
        ["Pos"] = p121,
        ["Cloth"] = {},
        ["Rest"] = {},
        ["Hinge"] = {},
        ["EndAt"] = os.clock() + p122,
        ["Ring"] = v126,
        ["Phase"] = math.random() * 6
    }
    v_u_92[p_u_120] = v_u_127
    v_u_8.Play("RallyPlant", CFrame.lookAt(p121, p121 + Vector3.new(0, 1, 0)))
    local v128 = v_u_12.Has("Rally.Plant") and "Rally.Plant" or "Pylon.Plant"
    if v_u_12.Has(v128) then
        v_u_12.Play(v128, p121, nil, nil)
    end
    task.spawn(function()
        -- upvalues: (ref) v_u_92, (copy) p_u_120, (copy) v_u_127, (ref) v_u_103, (ref) v_u_119
        for _ = 1, 20 do
            if v_u_92[p_u_120] ~= v_u_127 then
                return
            end
            local v129 = v_u_103(p_u_120)
            if v129 then
                v_u_119(v_u_127, v129)
                return
            end
            task.wait(0.1)
        end
    end)
end
local function v_u_153(p131) -- name: stepBanners
    -- upvalues: (copy) v_u_92, (copy) v_u_19, (copy) v_u_93, (copy) v_u_21, (copy) v_u_39, (copy) v_u_40
    local v132 = workspace.CurrentCamera
    local v133 = not v132 and Vector3.new(0, 0, 0) or v132.CFrame.Position
    for v134, v135 in v_u_92 do
        if v135.EndAt + 1 < p131 then
            local v136 = v_u_92[v134]
            if v136 == nil then
                continue
            end
            v_u_92[v134] = nil
            v136.Ring.CFrame = v_u_19
            local v137 = v_u_93
            local v138 = v136.Ring
            table.insert(v137, v138)
        else
            local v139 = v135.Model
            if v139 == nil or (v139.Parent == nil or (#v135.Cloth == 0 or (v135.Pos - v133).Magnitude > 180)) then
                continue
            end
            local v140 = v139:GetPivot()
            for v141, v142 in v135.Cloth do
                local v143 = v135.Hinge[v141]
                local v144 = v_u_21[v141] or 10
                local v145 = math.rad(v144)
                local v146 = p131 * 1.4 * 3.141592653589793 * 2 + v135.Phase - v141 * 0.9
                local v147 = v145 * math.sin(v146)
                local v148 = v_u_39
                table.insert(v148, v142)
                local v149 = v_u_40
                local v150 = v140 * CFrame.new(v143) * CFrame.Angles(0, v147, 0) * CFrame.new(-v143) * v135.Rest[v141]
                table.insert(v149, v150)
            end
            local v151 = v135.EndAt - p131
            local v152 = v135.Ring:FindFirstChildOfClass("Decal")
            if not v152 then
                break
            end
            v152.Transparency = v151 >= 1 and 0.35 or (1 - math.max(v151, 0)) * 0.65 + 0.35
        end
    end
end
local v_u_154 = {}
local function v_u_159() -- name: newAura
    -- upvalues: (copy) v_u_19, (ref) v_u_23, (copy) v_u_8, (copy) v_u_154
    local v155 = Instance.new("Part")
    v155.Name = "RallyAura"
    v155.Size = Vector3.new(2, 3, 1.2)
    v155.Transparency = 1
    v155.Anchored = true
    v155.CanCollide = false
    v155.CanQuery = false
    v155.CanTouch = false
    v155.CastShadow = false
    v155.CFrame = v_u_19
    v155.Parent = v_u_23
    local v156
    if v_u_8.Has("RallyAura") then
        v156 = v_u_8.Attach("RallyAura", v155)
    else
        v156 = nil
    end
    if v156 then
        v156:SetEnabled(false)
    end
    local v157 = {
        ["Part"] = nil,
        ["Looper"] = nil,
        ["Target"] = nil,
        ["Part"] = v155,
        ["Looper"] = v156
    }
    local v158 = v_u_154
    table.insert(v158, v157)
    return v157
end
local v_u_160 = nil
local v_u_161 = nil
local v_u_162 = false
local v_u_163 = false
local function v_u_173() -- name: buildPill
    -- upvalues: (copy) v_u_18, (copy) v_u_20, (ref) v_u_160, (ref) v_u_161
    local v164 = v_u_18:FindFirstChild("PlayerGui")
    if v164 then
        v164 = v164:FindFirstChild("HUD")
    end
    if v164 ~= nil then
        local v165 = v164:FindFirstChild("Health")
        if v165 then
            v165 = v165:FindFirstChild("Value")
        end
        local v166 = Instance.new("Frame")
        v166.Name = "RallyPill"
        v166.AnchorPoint = Vector2.new(0, 1)
        v166.Size = UDim2.fromOffset(150, 30)
        v166.BackgroundColor3 = Color3.fromRGB(24, 28, 22)
        v166.BackgroundTransparency = 0.15
        v166.Visible = false
        local v167 = Instance.new("UICorner")
        v167.CornerRadius = UDim.new(0.5, 0)
        v167.Parent = v166
        local v168 = Instance.new("TextLabel")
        v168.Name = "Text"
        v168.BackgroundTransparency = 1
        v168.Size = UDim2.new(1, -16, 1, -6)
        v168.Position = UDim2.fromOffset(8, 0)
        v168.Text = ""
        v168.TextColor3 = v_u_20
        v168.TextScaled = true
        if v165 then
            v168.FontFace = v165.FontFace
        end
        v168.Parent = v166
        local v169 = Instance.new("Frame")
        v169.Name = "Track"
        v169.AnchorPoint = Vector2.new(0.5, 1)
        v169.Position = UDim2.new(0.5, 0, 1, -3)
        v169.Size = UDim2.new(1, -24, 0, 3)
        v169.BackgroundColor3 = Color3.fromRGB(60, 66, 54)
        v169.BorderSizePixel = 0
        v169.Parent = v166
        local v170 = Instance.new("UICorner")
        v170.CornerRadius = UDim.new(1, 0)
        v170.Parent = v169
        local v171 = Instance.new("Frame")
        v171.Name = "Bar"
        v171.Size = UDim2.fromScale(1, 1)
        v171.BackgroundColor3 = v_u_20
        v171.BorderSizePixel = 0
        v171.Parent = v169
        local v172 = Instance.new("UICorner")
        v172.CornerRadius = UDim.new(1, 0)
        v172.Parent = v171
        v166.Parent = v164
        v_u_160 = v166
        v_u_161 = v171
    end
end
local function v_u_201(p174) -- name: stepPill
    -- upvalues: (ref) v_u_160, (copy) v_u_18, (ref) v_u_161, (ref) v_u_162, (copy) v_u_173, (copy) v_u_6, (copy) v_u_16, (copy) v_u_92
    local v175 = v_u_160
    if v175 and (v175.Parent == nil or not v175:IsDescendantOf(v_u_18)) then
        v175:Destroy()
        v_u_160 = nil
        v_u_161 = nil
        v_u_162 = false
    end
    if v_u_160 == nil then
        if not p174 then
            return
        end
        v_u_173()
    end
    local v176 = v_u_160
    if v176 == nil then
        return
    else
        if p174 ~= v_u_162 then
            v_u_162 = p174
            v176.Visible = p174
        end
        if p174 then
            local v177 = v176:FindFirstChild("Text")
            if v177 then
                local v178 = v_u_18.Character
                if v178 then
                    v178 = v178:FindFirstChildOfClass("Tool")
                end
                local v179
                if v178 and v_u_6.RallyRated(v178.Name) then
                    local v180 = v_u_16.RateBoost * 100
                    v179 = ("RALLIED  +%d%% FIRE RATE"):format((math.round(v180)))
                else
                    v179 = "RALLIED  HEALING"
                end
                if v177.Text ~= v179 then
                    v177.Text = v179
                end
            end
            local v181 = v176.Parent
            if v181 ~= nil then
                local v182 = v181:FindFirstChild("Health")
                local v183 = v181:FindFirstChild("Keybinds")
                if v182 then
                    local v184 = v182.AbsolutePosition.Y
                    if v183 and (v183.Visible and (v183.AbsoluteSize.Y > 0 and v183.AbsolutePosition.Y < v184)) then
                        local v185 = v183.AbsolutePosition.X - v182.AbsolutePosition.X
                        if math.abs(v185) < 200 then
                            v184 = v183.AbsolutePosition.Y
                        end
                    end
                    local _ = v181.IgnoreGuiInset
                    local v186 = 0
                    v176.Position = UDim2.fromOffset(v182.AbsolutePosition.X, v184 - 6 + v186)
                    local v187 = UDim2.fromOffset
                    local v188 = v182.AbsoluteSize.X * 0.6
                    local v189 = math.max(150, v188)
                    local v190 = v182.AbsoluteSize.Y
                    v176.Size = v187(v189, (math.clamp(v190, 24, 34)))
                end
                local v191 = v_u_18:GetAttribute("RallyUntil")
                local v192 = v_u_161
                if v192 and type(v191) == "number" then
                    local v193 = 0
                    local v194 = nil
                    local v195 = v_u_18.Character
                    if v195 then
                        v195 = v_u_18.Character:FindFirstChild("HumanoidRootPart")
                    end
                    for _, v196 in v_u_92 do
                        if v195 ~= nil and (v196.Pos - v195.Position).Magnitude >= v_u_16.Radius + 4 then
                            continue
                        end
                        local v197 = v196.EndAt - os.clock()
                        if v193 >= v197 then
                            continue
                        end
                        v194 = v196
                        v193 = v197
                    end
                    local v198 = UDim2.fromScale
                    local v199
                    if v194 then
                        local v200 = v193 / v_u_16.Life
                        v199 = math.clamp(v200, 0, 1)
                    else
                        v199 = 1
                    end
                    v192.Size = v198(v199, 1)
                end
            end
        else
            return
        end
    end
end
local v_u_202 = 0
local function v_u_224(p203) -- name: stepAuras
    -- upvalues: (ref) v_u_202, (copy) v_u_1, (copy) v_u_18, (ref) v_u_163, (copy) v_u_12, (copy) v_u_201, (copy) v_u_154, (copy) v_u_19, (copy) v_u_159, (ref) v_u_162, (copy) v_u_39, (copy) v_u_40
    v_u_202 = v_u_202 + p203
    local v204 = workspace.CurrentCamera
    if v_u_202 >= 0.2 then
        v_u_202 = 0
        local v205 = {}
        for _, v206 in v_u_1:GetPlayers() do
            local v207 = v206:GetAttribute("RallyUntil")
            local v208
            if type(v207) == "number" then
                v208 = workspace:GetServerTimeNow() < v207
            else
                v208 = false
            end
            if not (v208 and v206.Character) then
                continue
            end
            v205[v206] = true
        end
        local v209 = v205[v_u_18] == true
        if v209 and not v_u_163 then
            local v210 = v_u_12.Has("Rally.Buff") and "Rally.Buff" or "Heal.Select"
            if v_u_12.Has(v210) then
                v_u_12.Play(v210, nil, 0.6, nil)
            end
        end
        v_u_163 = v209
        v_u_201(v209)
        for _, v211 in v_u_154 do
            if v211.Target and not v205[v211.Target] then
                v211.Target = nil
                if v211.Looper then
                    v211.Looper:SetEnabled(false)
                end
                v211.Part.CFrame = v_u_19
            else
                if not v211.Target then
                    continue
                end
                v205[v211.Target] = nil
            end
        end
        for v212 in v205 do
            local v213 = nil
            for _, v214 in v_u_154 do
                if v214.Target ~= nil then
                    continue
                end
                v213 = v214
            end
            local v215 = v213 or v_u_159()
            v215.Target = v212
            if not v215.Looper then
                break
            end
            v215.Looper:SetEnabled(true)
        end
    elseif v_u_162 then
        v_u_201(true)
    end
    for _, v216 in v_u_154 do
        local v217 = v216.Target
        if not v217 then
            continue
        end
        local v218 = v217.Character
        if v218 then
            v218 = v218:FindFirstChild("HumanoidRootPart")
        end
        if not v218 then
            continue
        end
        local v219
        if v217 == v_u_18 and v204 ~= nil then
            v219 = (v204.CFrame.Position - (v218.Position + Vector3.new(0, 1.5, 0))).Magnitude < 2
        else
            v219 = false
        end
        if v216.Looper then
            v216.Looper:SetEnabled(not v219)
        end
        local v220 = v_u_39
        local v221 = v216.Part
        table.insert(v220, v221)
        local v222 = v_u_40
        local v223 = v218.CFrame
        table.insert(v222, v223)
    end
end
local v_u_225 = {}
local v_u_226 = nil
local v_u_227 = "none"
local v_u_228 = 0
local v_u_229 = 0
local v_u_230 = os.clock()
local v_u_231 = 0
local v_u_232 = {}
local v_u_233 = {}
local function v_u_236(p234) -- name: lineOf
    -- upvalues: (copy) v_u_225
    local v235 = v_u_225[p234]
    if v235 == nil then
        v235 = {
            ["Segs"] = nil,
            ["Head"] = 1,
            ["Last"] = nil,
            ["Cur"] = nil,
            ["Strokes"] = nil,
            ["Segs"] = {},
            ["Strokes"] = {}
        }
        v_u_225[p234] = v235
    end
    return v235
end
local function v_u_242(p237) -- name: tipPoint
    local v238 = p237.Rows
    for v239 = #v238, p237.First, -1 do
        local v240 = v238[v239]
        if v240.U > p237.Shown then
            continue
        end
        local v241 = v238[v239 + 1]
        if v241 == nil or v241.U - v240.U < 0.0001 then
            return v240.P
        else
            return v240.P:Lerp(v241.P, (p237.Shown - v240.U) / (v241.U - v240.U))
        end
    end
    return v238[p237.First].P
end
local function v_u_260(p243, p244, p245, p246, p247) -- name: drawRow
    -- upvalues: (ref) v_u_9, (copy) v_u_17, (copy) v_u_232, (copy) v_u_233, (ref) v_u_226, (ref) v_u_231
    local v248 = p243.Rows[p244]
    if v248.R ~= nil then
        local v249 = v_u_9.Taper
        local v250 = v_u_9.Smooth(v248.U / v249)
        local v251 = v_u_9.Smooth
        local v252 = (p243.Shown - v248.U) / v249
        local v253 = math.min(v250, v251(v252))
        local v254 = v_u_9.Smooth
        local v255 = (v248.EndAt - p245) / v_u_17.FadeTime
        local v256 = math.min(v253, v254(v255))
        if v248.U <= p243.Shown then
            p246 = v248.P
        end
        if not (p247 or v248.Dirty) then
            local v257 = v256 - v248.Scale
            if math.abs(v257) < 0.004 and v248.Drawn == p246 then
                return
            end
        end
        v248.Scale = v256
        v248.Drawn = p246
        v248.Dirty = false
        local v258
        if p244 > 1 then
            v258 = p243.Rows[p244 - 1].P
        else
            v258 = v248.P
        end
        local v259
        if p244 < #p243.Rows then
            v259 = p243.Rows[p244 + 1].P
        else
            v259 = v248.P
        end
        if v258 == v259 then
            v258 = v248.P - Vector3.new(0, 0, 1)
        end
        v_u_9.RowShape(p246, v258, v259, v248.U, v256, v_u_17.Width, v_u_17.Height, v_u_9.DefaultStyle, v_u_232, v_u_233)
        v_u_9.SetRow(v_u_226, v248.R, v_u_232, v_u_233)
        v_u_231 = v_u_231 + 1
    end
end
local function v_u_264(p261, p262) -- name: boardRow
    -- upvalues: (ref) v_u_227, (ref) v_u_226, (ref) v_u_9, (copy) v_u_17, (copy) v_u_232, (copy) v_u_233
    if v_u_227 ~= "ready" or (p261.Skip or v_u_226.Rows >= 5000) then
        return false
    end
    v_u_9.RowShape(p262.P, p262.P - Vector3.new(0, 0, 1), p262.P, p262.U, 0, v_u_17.Width, v_u_17.Height, v_u_9.DefaultStyle, v_u_232, v_u_233)
    p262.R = v_u_9.AddRow(v_u_226, v_u_232, v_u_233, p262.U)
    local v263 = p262.P
    p262.Scale = 0
    p262.Drawn = v263
    p262.Dirty = true
    return true
end
local function v_u_270(p265, p266) -- name: dropStroke
    -- upvalues: (ref) v_u_9, (ref) v_u_226
    for v267 = p266.First, #p266.Rows do
        local v268 = p266.Rows[v267]
        if not v268.R then
            continue
        end
        v_u_9.DropRow(v_u_226, v268.R)
        v268.R = nil
    end
    p266.First = #p266.Rows + 1
    local v269 = table.find(p265.Strokes, p266)
    if v269 then
        table.remove(p265.Strokes, v269)
    end
    if p265.Cur == p266 then
        p265.Cur = nil
    end
end
local function v_u_275(p271) -- name: killSeg
    -- upvalues: (ref) v_u_229, (ref) v_u_9, (ref) v_u_228, (ref) v_u_226
    if p271.Alive then
        p271.Alive = false
        v_u_229 = v_u_229 - 1
        local v272 = p271.Piece
        if v272 then
            p271.Piece = nil
            v_u_9.Release(v272)
            v_u_228 = v_u_228 - 1
        end
        if p271.Faces then
            v_u_9.RemoveFaces(v_u_226, p271.Faces)
            p271.Faces = nil
        end
        local v273 = p271.Stroke
        if v273 and p271.Index - 1 == v273.First then
            local v274 = v273.Rows[v273.First]
            if v274.R then
                v_u_9.DropRow(v_u_226, v274.R)
                v274.R = nil
            end
            v273.First = v273.First + 1
        end
    end
end
local function v_u_287(p276, p277, p278, p279) -- name: addPoint
    -- upvalues: (copy) v_u_17, (ref) v_u_229, (ref) v_u_227, (ref) v_u_9, (ref) v_u_23, (ref) v_u_228, (copy) v_u_264, (ref) v_u_226
    local v280 = p276.Last
    local v281 = p276.Cur
    local v282 = {
        ["Id"] = nil,
        ["EndAt"] = nil,
        ["Piece"] = nil,
        ["Faces"] = nil,
        ["Stroke"] = nil,
        ["Index"] = 0,
        ["Alive"] = true,
        ["Id"] = p278,
        ["EndAt"] = p279 + v_u_17.Life,
        ["Stroke"] = v281
    }
    v_u_229 = v_u_229 + 1
    local v283 = v281.Rows[#v281.Rows]
    local v284 = {
        ["P"] = nil,
        ["U"] = nil,
        ["EndAt"] = nil,
        ["R"] = nil,
        ["Scale"] = 0,
        ["Drawn"] = nil,
        ["Dirty"] = true,
        ["P"] = p277,
        ["U"] = v283.U + (p277 - v283.P).Magnitude,
        ["EndAt"] = v282.EndAt
    }
    local v285 = v281.Rows
    table.insert(v285, v284)
    v282.Index = #v281.Rows
    v281.Len = v284.U
    if #v281.Rows == 2 then
        v283.EndAt = v282.EndAt
    end
    if v_u_227 == "failed" then
        v282.Piece = v_u_9.Piece(v280, p277, v_u_17.Width, v_u_17.Height, v_u_23)
        v_u_228 = v_u_228 + 1
    elseif v_u_264(v281, v284) and v283.R then
        v282.Faces = v_u_9.AddStrip(v_u_226, v283.R, v284.R)
        v283.Dirty = true
    end
    local v286 = p276.Segs
    table.insert(v286, v282)
    p276.Last = p277
end
local function v_u_294(p288, p289) -- name: startStroke
    -- upvalues: (ref) v_u_227, (ref) v_u_9, (ref) v_u_226, (copy) v_u_264
    if p288.Cur then
        p288.Cur.Done = true
    end
    local v290 = {
        ["Rows"] = nil,
        ["First"] = 1,
        ["Len"] = 0,
        ["Shown"] = 0,
        ["Done"] = false,
        ["Skip"] = false,
        ["Settled"] = 0,
        ["Rows"] = {}
    }
    if v_u_227 == "ready" and not v_u_9.Inside(v_u_226, p289) then
        if v_u_226.Rows == 0 then
            v_u_9.Recentre(v_u_226, p289)
        else
            v290.Skip = true
        end
    end
    local v291 = {
        ["P"] = nil,
        ["U"] = 0,
        ["EndAt"] = (1 / 0),
        ["R"] = nil,
        ["Scale"] = 0,
        ["Drawn"] = nil,
        ["Dirty"] = true,
        ["P"] = p289
    }
    local v292 = v290.Rows
    table.insert(v292, v291)
    v_u_264(v290, v291)
    local v293 = p288.Strokes
    table.insert(v293, v290)
    p288.Cur = v290
    p288.Last = p289
end
local function v_u_299(p295) -- name: compact
    if p295.Head > 64 and p295.Head > #p295.Segs / 2 then
        local v296 = {}
        for v297 = p295.Head, #p295.Segs do
            local v298 = p295.Segs[v297]
            table.insert(v296, v298)
        end
        p295.Segs = v296
        p295.Head = 1
    end
end
local function v_u_303(p300, p301) -- name: trimLine
    -- upvalues: (copy) v_u_275, (copy) v_u_299
    while p300.Head <= #p300.Segs do
        local v302 = p300.Segs[p300.Head]
        if (p301 - v302.Id) % 65536 >= 32768 then
            break
        end
        v_u_275(v302)
        p300.Head = p300.Head + 1
    end
    v_u_299(p300)
end
local function v_u_308(p304) -- name: clearLine
    -- upvalues: (copy) v_u_225, (copy) v_u_275, (copy) v_u_270
    local v305 = v_u_225[p304]
    if v305 ~= nil then
        v_u_225[p304] = nil
        for v306 = v305.Head, #v305.Segs do
            v_u_275(v305.Segs[v306])
        end
        for v307 = #v305.Strokes, 1, -1 do
            v_u_270(v305, v305.Strokes[v307])
        end
    end
end
local function v_u_333(p309) -- name: onSaltLine
    -- upvalues: (ref) v_u_9, (copy) v_u_236, (copy) v_u_294, (copy) v_u_287, (copy) v_u_225, (copy) v_u_303, (copy) v_u_308
    if v_u_9 ~= nil then
        local v310 = os.clock()
        local v311 = buffer.len(p309)
        local v312 = 0
        while v312 + 9 <= v311 do
            local v313 = buffer.readu8(p309, v312)
            local v314 = v312 + 1
            local v315 = buffer.readf64(p309, v314)
            v312 = v312 + 9
            if v313 == 1 then
                if v311 < v312 + 4 then
                    return
                end
                local v316 = buffer.readu8(p309, v312)
                local v317 = v312 + 1
                local v318 = buffer.readu16(p309, v317)
                local v319 = v312 + 3
                local v320 = buffer.readu8(p309, v319)
                v312 = v312 + 4
                if v311 < v312 + v320 * 12 then
                    return
                end
                local v321 = v_u_236(v315)
                for v322 = 1, v320 do
                    local v323 = buffer.readf32(p309, v312)
                    local v324 = v312 + 4
                    local v325 = buffer.readf32(p309, v324)
                    local v326 = v312 + 8
                    local v327 = buffer.readf32(p309, v326)
                    local v328 = Vector3.new(v323, v325, v327)
                    v312 = v312 + 12
                    if v322 == 1 and v316 % 2 == 1 then
                        v_u_294(v321, v328)
                    elseif v321.Last == nil then
                        v_u_294(v321, v328)
                        v318 = (v318 + 1) % 65536
                    else
                        v_u_287(v321, v328, v318, v310)
                        v318 = (v318 + 1) % 65536
                    end
                end
            elseif v313 == 2 then
                if v311 < v312 + 2 then
                    return
                end
                local v329 = buffer.readu16(p309, v312)
                v312 = v312 + 2
                local v330 = v_u_225[v315]
                if not v330 then
                    continue
                end
                v_u_303(v330, v329)
            elseif v313 == 3 then
                local v331 = v_u_225[v315]
                if not v331 then
                    continue
                end
                if v331.Cur then
                    v331.Cur.Done = true
                end
                v331.Cur = nil
                v331.Last = nil
            else
                if v313 ~= 4 then
                    return
                end
                if v315 == 0 then
                    for v332 in v_u_225 do
                        v_u_308(v332)
                    end
                else
                    v_u_308(v315)
                end
            end
        end
    end
end
local v_u_334 = 0
local function v_u_340(p335, p336, p337) -- name: sting
    -- upvalues: (ref) v_u_334, (copy) v_u_8, (copy) v_u_12
    local v338 = { p335 }
    if p337 > 1 and (p336 - p335).Magnitude > 0.5 then
        table.insert(v338, p336)
    end
    for _, v339 in v338 do
        if v_u_334 >= 4 then
            break
        end
        v_u_334 = v_u_334 + 1
        v_u_8.Play("SaltSting", CFrame.lookAt(v339, v339 + Vector3.new(0, 1, 0)))
    end
    if v_u_12.Has("SaltRing.Sting") then
        v_u_12.Play("SaltRing.Sting", p335, 0.5, 1.3)
    end
end
local function v_u_368(p341) -- name: stepSalt
    -- upvalues: (ref) v_u_230, (ref) v_u_231, (copy) v_u_17, (copy) v_u_225, (copy) v_u_275, (ref) v_u_227, (copy) v_u_270, (copy) v_u_242, (ref) v_u_9, (copy) v_u_260, (copy) v_u_299, (ref) v_u_226
    local v342 = p341 - v_u_230
    local v343 = math.min(v342, 0.25)
    v_u_230 = p341
    v_u_231 = 0
    local v344 = v_u_17.FadeTime
    for v345, v346 in v_u_225 do
        while v346.Head <= #v346.Segs and v346.Segs[v346.Head].EndAt <= p341 do
            v_u_275(v346.Segs[v346.Head])
            v346.Head = v346.Head + 1
        end
        if v_u_227 == "failed" then
            local v347 = v346.Head
            while v347 <= #v346.Segs do
                local v348 = v346.Segs[v347]
                local v349 = v348.EndAt - p341
                if v344 <= v349 then
                    break
                end
                if v348.Piece then
                    v348.Piece.Transparency = 1 - v349 / v344
                end
                v347 = v347 + 1
            end
        end
        for v350 = #v346.Strokes, 1, -1 do
            local v351 = v346.Strokes[v350]
            local v352 = v351.Rows
            if v351.First >= #v352 and (v351.Done or v346.Cur ~= v351) then
                v_u_270(v346, v351)
            else
                if v351.First > #v352 then
                    continue
                end
                if v351.Shown < v351.Len then
                    local v353 = v351.Len
                    local v354 = v351.Shown
                    local v355 = v_u_17.PourRate
                    local v356 = (v351.Len - v351.Shown) / 0.12
                    local v357 = v354 + v343 * math.max(v355, v356)
                    v351.Shown = math.min(v353, v357)
                end
                if v_u_227 ~= "ready" or v351.Skip then
                    continue
                end
                local v358 = v_u_242(v351)
                local v359 = v351.Shown - v_u_9.Taper - 0.05
                local v360 = v351.Settled
                local v361 = #v352
                local v362 = v351.First
                local v363 = v360 + 1
                for v364 = v361, math.max(v362, v363), -1 do
                    v_u_260(v351, v364, p341, v358, false)
                    if v352[v364].U >= v359 or v360 >= v364 then
                        continue
                    end
                    v360 = v364
                end
                v351.Settled = v360
                local v365 = v351.First
                local v366 = #v352
                for v367 = v365, math.min(v360, v366) do
                    if v344 <= v352[v367].EndAt - p341 then
                        break
                    end
                    v_u_260(v351, v367, p341, v358, false)
                end
            end
        end
        v_u_299(v346)
        if v346.Head <= #v346.Segs or (v346.Last ~= nil or #v346.Strokes ~= 0) then
            break
        end
        v_u_225[v345] = nil
    end
    if v_u_227 == "ready" then
        v_u_9.Cleanup(v_u_226, next(v_u_225) == nil)
    end
end
function v22.OnFx(p369, p370, p371, p372, p373, p374) -- name: OnFx
    -- upvalues: (copy) v_u_14, (copy) v_u_57, (copy) v_u_130, (copy) v_u_92, (copy) v_u_19, (copy) v_u_93, (copy) v_u_340
    if p369 == v_u_14.Bomblet then
        v_u_57(p370, p371, p372, p373, p374)
        return
    elseif p369 == v_u_14.BannerUp then
        v_u_130(p370, p372, p374)
        return
    elseif p369 == v_u_14.BannerDown then
        local v375 = v_u_92[p370]
        if v375 ~= nil then
            v_u_92[p370] = nil
            v375.Ring.CFrame = v_u_19
            local v376 = v_u_93
            local v377 = v375.Ring
            table.insert(v376, v377)
        end
    else
        if p369 == v_u_14.SaltSting then
            local v378 = v_u_340
            local v379 = math.floor(p374)
            v378(p372, p373, (math.max(1, v379)))
        end
        return
    end
end
function v22.Stats() -- name: Stats
    -- upvalues: (copy) v_u_24, (copy) v_u_225, (copy) v_u_92, (copy) v_u_154, (ref) v_u_229, (ref) v_u_227, (ref) v_u_226, (ref) v_u_228, (ref) v_u_231
    local v380 = 0
    local v381 = 0
    local v382 = 0
    local v383 = 0
    for _, v384 in v_u_24 do
        if not v384.Busy then
            continue
        end
        v380 = v380 + 1
    end
    for _ in v_u_225 do
        v381 = v381 + 1
    end
    for _ in v_u_92 do
        v382 = v382 + 1
    end
    for _, v385 in v_u_154 do
        if not v385.Target then
            continue
        end
        v383 = v383 + 1
    end
    return {
        ["Bomblets"] = #v_u_24,
        ["BombletsFlying"] = v380,
        ["SaltLines"] = v381,
        ["SaltSegs"] = v_u_229,
        ["SaltBoard"] = v_u_227,
        ["SaltBoardRows"] = not v_u_226 and 0 or v_u_226.Rows,
        ["SaltBoardFaces"] = not v_u_226 and 0 or v_u_226.Faces,
        ["SaltPieces"] = v_u_228,
        ["SaltRowUpdates"] = v_u_231,
        ["Banners"] = v382,
        ["Auras"] = #v_u_154,
        ["AurasOn"] = v383
    }
end
function v22.Init(p386) -- name: Init
    -- upvalues: (ref) v_u_23, (copy) v_u_38, (copy) v_u_159, (copy) v_u_99, (copy) v_u_93, (copy) v_u_8, (ref) v_u_9, (ref) v_u_227, (ref) v_u_226, (copy) v_u_7, (copy) v_u_333, (copy) v_u_3, (ref) v_u_334, (copy) v_u_91, (copy) v_u_153, (copy) v_u_224, (copy) v_u_368, (copy) v_u_39, (copy) v_u_40, (copy) v_u_4, (copy) v_u_24, (ref) v_u_229, (ref) v_u_228, (ref) v_u_231
    v_u_23 = p386
    for _ = 1, 12 do
        v_u_38()
    end
    for _ = 1, 12 do
        v_u_159()
    end
    local v387 = {}
    for _ = 1, 12 do
        local v388 = v_u_99()
        table.insert(v387, v388)
    end
    for _, v389 in v387 do
        local v390 = v_u_93
        table.insert(v390, v389)
    end
    if v_u_8.Has("RallyPlant") then
        v_u_8.Reserve("RallyPlant", 2)
    end
    v_u_8.Reserve("BombletBlast", 6)
    v_u_8.Reserve("SaltSting", 4)
    if v_u_9 then
        if v_u_227 == "none" and v_u_9 ~= nil then
            v_u_227 = "making"
            task.spawn(function()
                -- upvalues: (ref) v_u_9, (ref) v_u_23, (ref) v_u_226, (ref) v_u_227
                local v391 = v_u_9.NewBoard
                local v392 = v_u_23
                local v393, v394 = pcall(v391, v392, nil)
                if v393 and v394 then
                    v_u_226 = v394
                    v_u_227 = "ready"
                else
                    v_u_227 = "failed"
                    if not v393 then
                        warn("GadgetFx3: salt board failed: " .. tostring(v394))
                    end
                    v_u_9.Prewarm(60, v_u_23)
                end
            end)
        end
        v_u_7.SaltLine.OnClientEvent:Connect(function(p395)
            -- upvalues: (ref) v_u_333
            local v396 = v_u_333
            local v397, v398 = pcall(v396, p395)
            if not v397 then
                warn("GadgetFx3 salt line: " .. tostring(v398))
            end
        end)
    end
    local v_u_399 = {}
    local function v_u_405(p400, p401, p402) -- name: guarded
        -- upvalues: (copy) v_u_399
        local v403, v404 = pcall(p401, p402)
        if not v403 and os.clock() - (v_u_399[p400] or (-1 / 0)) > 10 then
            v_u_399[p400] = os.clock()
            warn("GadgetFx3 " .. p400 .. " step failed: " .. tostring(v404))
        end
    end
    v_u_3.RenderStepped:Connect(function(p406)
        -- upvalues: (ref) v_u_334, (copy) v_u_405, (ref) v_u_91, (ref) v_u_153, (ref) v_u_224, (ref) v_u_9, (ref) v_u_368, (ref) v_u_39, (ref) v_u_40, (ref) v_u_4, (ref) v_u_23, (ref) v_u_24, (ref) v_u_227, (ref) v_u_229, (ref) v_u_226, (ref) v_u_228, (ref) v_u_231
        local v407 = os.clock()
        v_u_334 = 0
        v_u_405("bomblets", v_u_91, p406)
        v_u_405("banners", v_u_153, v407)
        v_u_405("auras", v_u_224, p406)
        if v_u_9 then
            v_u_405("salt", v_u_368, v407)
        end
        if #v_u_39 > 0 then
            local v408 = workspace.BulkMoveTo
            local v409 = workspace
            local v410 = v_u_39
            local v411 = v_u_40
            local v412 = Enum.BulkMoveMode.FireCFrameChanged
            pcall(v408, v409, v410, v411, v412)
            local v413 = v_u_39
            table.clear(v413)
            local v414 = v_u_40
            table.clear(v414)
        end
        if v_u_4 then
            v_u_23:SetAttribute("G3Bomblets", #v_u_24)
            v_u_23:SetAttribute("G3SaltBoard", v_u_227)
            v_u_23:SetAttribute("G3SaltSegs", v_u_229)
            v_u_23:SetAttribute("G3SaltRows", not v_u_226 and 0 or v_u_226.Rows)
            v_u_23:SetAttribute("G3SaltFaces", not v_u_226 and 0 or v_u_226.Faces)
            v_u_23:SetAttribute("G3SaltPieces", v_u_228)
            v_u_23:SetAttribute("G3SaltRowUpd", v_u_231)
        end
    end)
end
return v22
