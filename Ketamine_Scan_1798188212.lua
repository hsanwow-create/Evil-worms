local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = require(v2:WaitForChild("Packages"):WaitForChild("Signal"))
local v4 = script.Parent:WaitForChild("Shared")
local v_u_5 = require(v4:WaitForChild("CombatConfig"))
local v_u_6 = require(v4:WaitForChild("CombatPackets"))
local v_u_7 = require(v2:WaitForChild("WormSwarm"):WaitForChild("Config"))
local v_u_8 = require(v2:WaitForChild("WormSwarm"):WaitForChild("ClientState"))
local v_u_9 = require(script.Parent:WaitForChild("WormEvents"))
local v_u_10 = require(script.Parent:WaitForChild("VFX"))
local v_u_11 = require(script.Parent:WaitForChild("ArsenalFx2"))
local v12 = game:GetService("RunService")
local v_u_13 = require(v2:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_14 = require(v2:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_15 = v_u_5.RPG
local v_u_16 = v_u_5.Flamethrower
local v_u_17 = v_u_5.GrenadeLauncher
local v_u_18 = {
    ["AmmoChanged"] = v3.new(),
    ["RocketChanged"] = v3.new(),
    ["FuelChanged"] = v3.new(),
    ["GrenadeChanged"] = v3.new(),
    ["HealthChanged"] = v3.new(),
    ["LocalFired"] = v3.new(),
    ["OtherFired"] = v3.new()
}
local v_u_19 = {}
for v20, _ in v_u_5.Guns do
    v_u_19[v20] = {
        ["Ammo"] = nil,
        ["Reloading"] = false,
        ["Token"] = 0,
        ["Ammo"] = v_u_5.MagSize(v_u_1.LocalPlayer, v20)
    }
end
local v_u_21 = v_u_16.FuelMax
local v_u_22 = v_u_17.Rounds
local v_u_23 = {}
local v_u_24 = {}
local v_u_25 = {}
local v_u_26 = nil
local v_u_27 = 0
local v_u_28 = 0
local v_u_29 = nil
local v_u_30 = 0
local v_u_31 = 0
local v_u_32 = 0
local v_u_33 = {}
local v_u_34 = false
local v_u_35 = nil
local v_u_36 = {}
local v_u_37 = {}
local v_u_38 = {}
local v_u_39 = 0
local v_u_40 = false
local v_u_41 = true
local v_u_42 = false
for v43, v44 in v_u_5.Guns do
    if not v44.Heat then
        continue
    end
    v_u_23[v43] = v44.MagSize
    v_u_24[v43] = 0
end
local v_u_45 = {}
local v_u_46 = {}
local v_u_47 = 0
local v_u_48 = 0
local v_u_49 = -1
local v_u_50 = 0
function v_u_18.Init() -- name: Init
    -- upvalues: (ref) v_u_35, (copy) v_u_6, (copy) v_u_5, (copy) v_u_36, (copy) v_u_19, (copy) v_u_23, (copy) v_u_24, (copy) v_u_13, (copy) v_u_18, (ref) v_u_26, (ref) v_u_27, (ref) v_u_40, (ref) v_u_41, (ref) v_u_28, (ref) v_u_42, (ref) v_u_21, (ref) v_u_29, (ref) v_u_32, (ref) v_u_34, (ref) v_u_22, (copy) v_u_9, (copy) v_u_33, (copy) v_u_7, (ref) v_u_49, (ref) v_u_50, (ref) v_u_47, (ref) v_u_48, (copy) v_u_10, (copy) v_u_1, (copy) v_u_11, (copy) v_u_45, (copy) v_u_46
    v_u_35 = Instance.new("Folder")
    v_u_35.Name = "CombatFX"
    v_u_35.Parent = workspace
    v_u_6.Ammo.OnClientEvent:Connect(function(p51, p52, p53, p54)
        -- upvalues: (ref) v_u_5, (ref) v_u_36, (ref) v_u_19, (ref) v_u_23, (ref) v_u_24, (ref) v_u_13, (ref) v_u_18
        local v55 = v_u_5.GunNameById[p51]
        if v55 == nil then
            return
        else
            local v56 = v_u_36[v55]
            if v56 == nil or p54 == v56 then
                if v_u_5.Guns[v55].Heat then
                    local v57 = v_u_19[v55]
                    if p53 == v57.Reloading then
                        local v58 = p52 - v57.Ammo
                        if math.abs(v58) < 6 then
                            return
                        end
                    end
                    v_u_23[v55] = p52
                    v_u_24[v55] = os.clock()
                end
                if not p53 then
                    local v59 = v_u_19[v55]
                    v59.Token = v59.Token + 1
                end
                local v60 = v_u_19[v55]
                if v60.Reloading and (not p53 and v60.Ammo < p52) then
                    v_u_13.Play("UI.ReloadDone")
                end
                v60.Ammo = p52
                v60.Reloading = p53
                v_u_18.AmmoChanged:Fire(p52, p53, v55)
            end
        end
    end)
    v_u_6.AmmoGiven.OnClientEvent:Connect(function(p61, p62, p63)
        -- upvalues: (ref) v_u_5, (ref) v_u_19, (ref) v_u_13, (ref) v_u_18
        local v64 = v_u_5.GunNameById[p61]
        local v65
        if v64 then
            v65 = v_u_19[v64]
        else
            v65 = v64
        end
        if v65 ~= nil and not v65.Reloading then
            local v66 = v65.Ammo + p62
            local v67 = math.clamp(v66, 0, p63)
            local v68 = v_u_19[v64]
            if v68.Reloading and v68.Ammo < v67 then
                v_u_13.Play("UI.ReloadDone")
            end
            v68.Ammo = v67
            v68.Reloading = false
            v_u_18.AmmoChanged:Fire(v67, false, v64)
        end
    end)
    v_u_6.RocketAmmo.OnClientEvent:Connect(function(p69, p70, p71)
        -- upvalues: (ref) v_u_26, (ref) v_u_27, (ref) v_u_40, (ref) v_u_41, (ref) v_u_13, (ref) v_u_18
        if v_u_26 == nil or p71 == v_u_26 then
            if not p70 then
                v_u_27 = v_u_27 + 1
            end
            if v_u_40 and (not p70 and (p69 and not v_u_41)) then
                v_u_13.Play("UI.ReloadDone")
            end
            v_u_41 = p69
            v_u_40 = p70
            v_u_18.RocketChanged:Fire(p69, p70)
        end
    end)
    v_u_6.Fuel.OnClientEvent:Connect(function(p72, p73)
        -- upvalues: (ref) v_u_28, (ref) v_u_42, (ref) v_u_21, (ref) v_u_13, (ref) v_u_18
        if not p73 then
            v_u_28 = v_u_28 + 1
        end
        if v_u_42 and (not p73 and v_u_21 < p72) then
            v_u_13.Play("UI.ReloadDone")
        end
        v_u_21 = p72
        v_u_42 = p73
        v_u_18.FuelChanged:Fire(v_u_21, p73)
    end)
    v_u_6.GrenadeAmmo.OnClientEvent:Connect(function(p74, p75, p76)
        -- upvalues: (ref) v_u_29, (ref) v_u_32, (ref) v_u_34, (ref) v_u_22, (ref) v_u_13, (ref) v_u_18
        if v_u_29 == nil or p76 == v_u_29 then
            if not p75 then
                v_u_32 = v_u_32 + 1
            end
            if v_u_34 and (not p75 and v_u_22 < p74) then
                v_u_13.Play("UI.ReloadDone")
            end
            v_u_22 = p74
            v_u_34 = p75
            v_u_18.GrenadeChanged:Fire(p74, p75)
        end
    end)
    v_u_9.Both(v_u_6.WormHealth, "Health", function(p77, p78)
        -- upvalues: (ref) v_u_33, (ref) v_u_18
        v_u_33[p77] = p78
        v_u_18.HealthChanged:Fire(p77, p78)
    end)
    v_u_9.Both(v_u_6.WormDied, "Died", function(p79, p80)
        -- upvalues: (ref) v_u_33, (ref) v_u_18, (ref) v_u_7, (ref) v_u_49, (ref) v_u_50, (ref) v_u_47, (ref) v_u_48, (ref) v_u_10, (ref) v_u_13
        v_u_33[p79] = 0
        v_u_18.HealthChanged:Fire(p79, 0)
        local v81 = (p80 - workspace.CurrentCamera.CFrame.Position).Magnitude < (v_u_7.RenderDistance or (1 / 0)) + 10
        if p80.Y > -1000 and v81 then
            local v82 = os.clock() * 60
            local v83 = math.floor(v82)
            if v83 ~= v_u_49 then
                v_u_49 = v83
                v_u_50 = 0
            end
            v_u_50 = v_u_50 + 1
            if v_u_50 <= 8 then
                local v84 = os.clock()
                if v84 - v_u_47 > 1 then
                    v_u_47 = v84
                    v_u_48 = 0
                end
                v_u_48 = v_u_48 + 1
                local v85 = v_u_48 / 30
                if v85 <= 1 then
                    local v86 = v_u_10.Play
                    local v87 = workspace.CurrentCamera.CFrame.Position - p80
                    local v88 = v87.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v87
                    local v89 = CFrame.lookAt(p80, p80 + v88.Unit)
                    local v90 = {}
                    local v91 = (workspace.CurrentCamera.CFrame.Position - p80).Magnitude
                    v90.Scale = v91 < 8 and 0.35 or (v91 < 16 and 0.55 or (v91 < 26 and 0.8 or 1))
                    v86("WormPop", v89, v90)
                    v_u_13.Play("Worm.Death", p80)
                    return
                end
                if v85 <= 2 then
                    local v92 = v_u_10.Play
                    local v93 = workspace.CurrentCamera.CFrame.Position - p80
                    local v94 = v93.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v93
                    local v95 = CFrame.lookAt(p80, p80 + v94.Unit)
                    local v96 = {}
                    local v97 = (workspace.CurrentCamera.CFrame.Position - p80).Magnitude
                    v96.Scale = v97 < 8 and 0.35 or (v97 < 16 and 0.55 or (v97 < 26 and 0.8 or 1))
                    v92("GooHit", v95, v96)
                end
            end
        end
    end)
    v_u_9.Both(v_u_6.WormRespawned, "Respawned", function(p98)
        -- upvalues: (ref) v_u_33, (ref) v_u_18, (ref) v_u_5
        v_u_33[p98] = nil
        v_u_18.HealthChanged:Fire(p98, v_u_5.WormMaxHealth(p98))
    end)
    v_u_9.Both(v_u_6.WormAppeared, "Appeared", function(p99)
        -- upvalues: (ref) v_u_33, (ref) v_u_18, (ref) v_u_5
        v_u_33[p99] = nil
        v_u_18.HealthChanged:Fire(p99, v_u_5.WormMaxHealth(p99))
    end)
    local v_u_100 = {}
    v_u_6.GunFired.OnClientEvent:Connect(function(p101, p102, p103)
        -- upvalues: (ref) v_u_1, (ref) v_u_5, (ref) v_u_18, (ref) v_u_10, (copy) v_u_100, (ref) v_u_13
        local v_u_104 = v_u_1:GetPlayerByUserId(p101)
        local v105 = v_u_5.GunNameById[p102]
        local v106
        if v_u_104 then
            v106 = v_u_104.Character
        else
            v106 = v_u_104
        end
        if v106 then
            if v105 then
                v106 = v106:FindFirstChild(v105)
            else
                v106 = v105
            end
        end
        if v106 then
            v106 = v106:FindFirstChild("Handle")
        end
        local v_u_107
        if v106 then
            v_u_107 = v106:FindFirstChild("Muzzle")
        else
            v_u_107 = v106
        end
        if v_u_104 == nil or (v106 == nil or v_u_107 == nil) then
            return
        else
            v_u_18.OtherFired:Fire(v_u_104, v105)
            if (v_u_107.WorldPosition - workspace.CurrentCamera.CFrame.Position).Magnitude <= 250 then
                v_u_10.Play((v105 == "Minigun" or v105 == "Redline") and "MuzzleMinigun" or "Muzzle", v_u_107.WorldCFrame, {
                    ["Scale"] = 1,
                    ["Parent"] = nil,
                    ["Parent"] = v106
                })
                v_u_10.Shot(v105, v_u_107, p103)
                local v108 = v106:FindFirstChild("Muzzle2")
                if v108 and v108:IsA("Attachment") then
                    v_u_10.Play("Muzzle", v108.WorldCFrame, {
                        ["Scale"] = 1,
                        ["Parent"] = nil,
                        ["Parent"] = v106
                    })
                    v_u_10.Shot(v105, v108, p103 + v108.WorldPosition - v_u_107.WorldPosition)
                end
            end
            v_u_18.ShotImpact(v105, v_u_107.WorldPosition, p103)
            if v105 == "Minigun" then
                local v109 = v_u_100[v_u_104]
                if v109 == nil then
                    local v_u_110 = {
                        ["Loop"] = v_u_13.Loop("Minigun.FireLoop", v_u_107),
                        ["Last"] = os.clock()
                    }
                    v_u_100[v_u_104] = v_u_110
                    task.spawn(function()
                        -- upvalues: (ref) v_u_110, (copy) v_u_107, (ref) v_u_13, (ref) v_u_100, (copy) v_u_104
                        while os.clock() - v_u_110.Last < 0.2 and v_u_107.Parent do
                            task.wait(0.05)
                        end
                        v_u_110.Loop:Stop(0.1)
                        v_u_13.Play("Minigun.FireTail", v_u_107)
                        v_u_100[v_u_104] = nil
                    end)
                    v109 = v_u_110
                end
                v109.Last = os.clock()
            else
                v_u_13.Play(v105 .. ".Fire", v_u_107)
            end
        end
    end)
    v_u_6.BulletFx.OnClientEvent:Connect(function(p111, p112, p113, p114)
        -- upvalues: (ref) v_u_11, (ref) v_u_10, (ref) v_u_13, (ref) v_u_1
        if (p113 - workspace.CurrentCamera.CFrame.Position).Magnitude <= 300 then
            if p111 == 4 then
                v_u_11.Arc("ChainArc", p113, p114)
                local v115 = v_u_10.Play
                local v116 = workspace.CurrentCamera.CFrame.Position - p114
                local v117 = v116.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v116
                local v118 = CFrame.lookAt(p114, p114 + v117.Unit)
                local v119 = {}
                local v120 = (workspace.CurrentCamera.CFrame.Position - p114).Magnitude
                v119.Scale = v120 < 8 and 0.35 or (v120 < 16 and 0.55 or (v120 < 26 and 0.8 or 1))
                v115("ChainImpact", v118, v119)
                if v_u_13.Has("Chain.Jump") then
                    v_u_13.Play("Chain.Jump", p114, 0.35, 0.9 + math.random() * 0.3)
                    return
                end
            elseif p111 == 5 then
                if p112 == v_u_1.LocalPlayer.UserId then
                    local v121 = v_u_10.Play
                    local v122 = workspace.CurrentCamera.CFrame.Position - p113
                    local v123 = v122.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v122
                    local v124 = CFrame.lookAt(p113, p113 + v123.Unit)
                    local v125 = {}
                    local v126 = (workspace.CurrentCamera.CFrame.Position - p113).Magnitude
                    v125.Scale = (v126 < 8 and 0.35 or (v126 < 16 and 0.55 or (v126 < 26 and 0.8 or 1))) * (p114.X * 0.12 + 0.8)
                    v121("MarkTag", v124, v125)
                    if p114.X > 1 and v_u_13.Has("Marked.Tag") then
                        v_u_13.Play("Marked.Tag", nil, 0.4, p114.X * 0.08 + 0.9)
                        return
                    end
                end
            else
                if p111 == 1 then
                    v_u_10.Tracer(p113, p114, 0.7)
                    local v127 = v_u_10.Play
                    local v128 = workspace.CurrentCamera.CFrame.Position - p114
                    local v129 = v128.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v128
                    local v130 = CFrame.lookAt(p114, p114 + v129.Unit)
                    local v131 = {}
                    local v132 = (workspace.CurrentCamera.CFrame.Position - p114).Magnitude
                    v131.Scale = v132 < 8 and 0.35 or (v132 < 16 and 0.55 or (v132 < 26 and 0.8 or 1))
                    v127("ShardBurst", v130, v131)
                    v_u_13.Play("Shard.Split", p113)
                    return
                end
                if p111 == 2 then
                    local v133 = v_u_10.Play
                    local v134 = "IceShatter"
                    local v135 = workspace.CurrentCamera.CFrame.Position - p113
                    local v136 = v135.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v135
                    local v137 = CFrame.lookAt(p113, p113 + v136.Unit)
                    local v138 = {}
                    local v139
                    if p114.X > 1 then
                        v139 = 2
                    else
                        local v140 = (workspace.CurrentCamera.CFrame.Position - p113).Magnitude
                        v139 = v140 < 8 and 0.35 or (v140 < 16 and 0.55 or (v140 < 26 and 0.8 or 1))
                    end
                    v138.Scale = v139
                    v133(v134, v137, v138)
                    v_u_13.Play("Cryo.Shatter", p113)
                    return
                end
                if p111 == 3 then
                    local v141 = v_u_10.Play
                    local v142 = "IceFreeze"
                    local v143 = workspace.CurrentCamera.CFrame.Position - p113
                    local v144 = v143.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v143
                    local v145 = CFrame.lookAt(p113, p113 + v144.Unit)
                    local v146 = {}
                    local v147
                    if p114.X > 1 then
                        v147 = 2
                    else
                        local v148 = (workspace.CurrentCamera.CFrame.Position - p113).Magnitude
                        v147 = v148 < 8 and 0.35 or (v148 < 16 and 0.55 or (v148 < 26 and 0.8 or 1))
                    end
                    v146.Scale = v147
                    v141(v142, v145, v146)
                    v_u_13.Play("Cryo.Freeze", p113)
                end
            end
        end
    end)
    v_u_6.FlameState.OnClientEvent:Connect(function(p149, p150)
        -- upvalues: (ref) v_u_1, (ref) v_u_45, (ref) v_u_46, (ref) v_u_10, (ref) v_u_13
        local v151 = v_u_1:GetPlayerByUserId(p149)
        local v_u_152
        if v151 then
            v_u_152 = v151.Character
        else
            v_u_152 = v151
        end
        if v_u_152 then
            v_u_152 = v_u_152:FindFirstChild("Flamethrower")
        end
        if v_u_152 == nil and (not p150 and v151) then
            local v153 = v151:FindFirstChildOfClass("Backpack")
            if v153 then
                v153 = v153:FindFirstChild("Flamethrower")
            end
            if v153 then
                v153 = v153:FindFirstChild("Handle")
            end
            if v153 then
                local v154 = v_u_45[v153]
                if v154 then
                    v154:SetEnabled(false)
                end
                local v155 = v_u_46[v153]
                if v155 then
                    v155:Stop(0.12)
                    v_u_46[v153] = nil
                end
            end
            return
        else
            if v_u_152 then
                v_u_152 = v_u_152:FindFirstChild("Handle")
            end
            local v156
            if v_u_152 then
                v156 = v_u_152:FindFirstChild("Muzzle")
            else
                v156 = v_u_152
            end
            if v_u_152 == nil or v156 == nil then
                return
            else
                local v157 = v_u_45[v_u_152]
                if v157 == nil or v157.Attachment.Parent ~= v_u_152 then
                    v157 = v_u_10.Attach("FlameStream", v_u_152, v156.CFrame, 1)
                    v_u_45[v_u_152] = v157
                    v_u_152.Destroying:Once(function()
                        -- upvalues: (ref) v_u_45, (copy) v_u_152, (ref) v_u_46
                        v_u_45[v_u_152] = nil
                        local v158 = v_u_46[v_u_152]
                        if v158 then
                            v158:Stop(0.1)
                            v_u_46[v_u_152] = nil
                        end
                    end)
                end
                v157:SetEnabled(p150)
                v_u_10.Play(p150 and "FlameIgnite" or "FlameStop", v156.WorldCFrame)
                local v159 = v_u_46[v_u_152]
                if p150 and v159 == nil then
                    v_u_13.Play("Flame.Ignite", v156)
                    v_u_46[v_u_152] = v_u_13.Loop("Flame.Loop", v156)
                elseif not p150 and v159 then
                    v159:Stop(0.12)
                    v_u_46[v_u_152] = nil
                    v_u_13.Play("Flame.Stop", v156)
                end
            end
        end
    end)
    v_u_10.Prewarm()
end
function v_u_18.GetHealth(p160) -- name: GetHealth
    -- upvalues: (copy) v_u_33, (copy) v_u_5
    return v_u_33[p160] or v_u_5.WormMaxHealth(p160)
end
local function v_u_171(p161, p162) -- name: cool
    -- upvalues: (copy) v_u_5, (copy) v_u_19, (copy) v_u_24, (copy) v_u_1, (copy) v_u_23, (copy) v_u_25, (copy) v_u_13, (copy) v_u_18
    local v163 = v_u_5.Guns[p161]
    local v164 = v_u_19[p161]
    if v164.Reloading then
        return
    else
        local v165 = p162 - (v_u_24[p161] or 0) - v163.Heat.Delay
        if v165 > 0 then
            local v166 = v_u_5.MagSize(v_u_1.LocalPlayer, p161)
            local v167 = (v_u_23[p161] or v166) + v165 * v163.Heat.Cool
            local v168 = math.min(v166, v167)
            v_u_23[p161] = v168
            v_u_24[p161] = p162 - v163.Heat.Delay
            if v166 <= v168 then
                v_u_25[p161] = nil
            end
            if math.floor(v168) ~= v164.Ammo then
                local v169 = math.floor(v168)
                local v170 = v_u_19[p161]
                if v170.Reloading and v170.Ammo < v169 then
                    v_u_13.Play("UI.ReloadDone")
                end
                v170.Ammo = v169
                v170.Reloading = false
                v_u_18.AmmoChanged:Fire(v169, false, p161)
            end
        end
    end
end
v12.Heartbeat:Connect(function()
    -- upvalues: (copy) v_u_23, (copy) v_u_171
    local v172 = os.clock()
    for v173 in v_u_23 do
        v_u_171(v173, v172)
    end
end)
function v_u_18.GetAmmo(p174) -- name: GetAmmo
    -- upvalues: (copy) v_u_19
    local v175 = v_u_19[p174 or "Glock"]
    return v175.Ammo, v175.Reloading
end
function v_u_18.HeatRelease(p176) -- name: HeatRelease
    -- upvalues: (copy) v_u_38
    v_u_38[p176] = nil
end
function v_u_18.HeatHot(p177) -- name: HeatHot
    -- upvalues: (copy) v_u_25
    return v_u_25[p177] == true
end
function v_u_18.TryShoot(p178, p179, p180, p181) -- name: TryShoot
    -- upvalues: (copy) v_u_19, (copy) v_u_5, (copy) v_u_13, (copy) v_u_18, (copy) v_u_38, (copy) v_u_171, (copy) v_u_23, (copy) v_u_1, (copy) v_u_24, (copy) v_u_25, (copy) v_u_7, (copy) v_u_8, (copy) v_u_36, (copy) v_u_6
    local v182 = p180 or "Glock"
    local v183 = v_u_19[v182]
    local v184 = v_u_5.Guns[v182]
    if v184.ReloadPerRound and (v183.Reloading and v183.Ammo > 0) then
        v183.Token = v183.Token + 1
        local v185 = v183.Ammo
        local v186 = v_u_19[v182]
        if v186.Reloading and v186.Ammo < v185 then
            v_u_13.Play("UI.ReloadDone")
        end
        v186.Ammo = v185
        v186.Reloading = false
        v_u_18.AmmoChanged:Fire(v185, false, v182)
    end
    if v183.Reloading or (v183.Ammo <= 0 or v184.Heat and v_u_38[v182]) then
        return false
    end
    if v184.Heat then
        local v187 = os.clock()
        v_u_171(v182, v187)
        local v188 = (v_u_23[v182] or v_u_5.MagSize(v_u_1.LocalPlayer, v182)) - 1
        v_u_23[v182] = math.max(0, v188)
        v_u_24[v182] = v187
        if v188 < 0.5 then
            v_u_38[v182] = true
            v_u_25[v182] = true
            local v189 = v_u_19[v182]
            if v189.Reloading and v189.Ammo < 0 then
                v_u_13.Play("UI.ReloadDone")
            end
            v189.Ammo = 0
            v189.Reloading = false
            v_u_18.AmmoChanged:Fire(0, false, v182)
        else
            v_u_25[v182] = nil
            local v190 = math.floor(v188)
            local v191 = v_u_19[v182]
            if v191.Reloading and v191.Ammo < v190 then
                v_u_13.Play("UI.ReloadDone")
            end
            v191.Ammo = v190
            v191.Reloading = false
            v_u_18.AmmoChanged:Fire(v190, false, v182)
        end
    elseif not v184.InfiniteAmmo then
        local v192 = v183.Ammo - (v184.AmmoPerShot or 1)
        local v193 = math.max(0, v192)
        local v194 = v_u_19[v182]
        if v194.Reloading and v194.Ammo < v193 then
            v_u_13.Play("UI.ReloadDone")
        end
        v194.Ammo = v193
        v194.Reloading = false
        v_u_18.AmmoChanged:Fire(v193, false, v182)
    end
    local v195 = workspace:GetServerTimeNow() - v_u_7.InterpDelay
    if v_u_8.DrawnTime and v_u_8.DrawnTime > v195 - 2 then
        local v196 = v_u_8.DrawnTime
        v195 = math.min(v195, v196)
    end
    local v197 = ((v_u_36[v182] or 0) + 1) % 256
    v_u_36[v182] = v197
    v_u_6.Shoot:Fire(v184.GunId, p178, p179, v195, p181 or 0, v197)
    v_u_18.LocalFired:Fire(v182)
    return true
end
function v_u_18.Reload(p198) -- name: Reload
    -- upvalues: (copy) v_u_5, (copy) v_u_19, (copy) v_u_1, (copy) v_u_13, (copy) v_u_18, (copy) v_u_6, (copy) v_u_37
    local v_u_199 = p198 or "Glock"
    local v_u_200 = v_u_5.Guns[v_u_199]
    local v_u_201 = v_u_19[v_u_199]
    if v_u_200.Heat then
        return false
    end
    if v_u_200.InfiniteAmmo or (v_u_201.Reloading or v_u_201.Ammo >= v_u_5.MagSize(v_u_1.LocalPlayer, v_u_199)) then
        return false
    end
    v_u_201.Token = v_u_201.Token + 1
    local v_u_202 = v_u_201.Token
    local v203 = v_u_201.Ammo
    local v204 = v_u_19[v_u_199]
    local _ = v204.Reloading
    v204.Ammo = v203
    v204.Reloading = true
    v_u_18.AmmoChanged:Fire(v203, true, v_u_199)
    v_u_6.Reload:Fire(v_u_200.GunId)
    if v_u_200.ReloadPerRound then
        task.spawn(function()
            -- upvalues: (copy) v_u_202, (copy) v_u_201, (ref) v_u_5, (ref) v_u_1, (copy) v_u_199, (copy) v_u_200, (ref) v_u_19, (ref) v_u_13, (ref) v_u_18
            while v_u_202 == v_u_201.Token and v_u_201.Ammo < v_u_5.MagSize(v_u_1.LocalPlayer, v_u_199) do
                task.wait(v_u_200.ReloadTime)
                if v_u_202 ~= v_u_201.Token then
                    return
                end
                local v205 = v_u_201.Ammo + 1
                local v206 = v_u_5.MagSize
                local v207 = v_u_1.LocalPlayer
                local v208 = v_u_199
                local v209 = math.min(v205, v206(v207, v208))
                local v210 = v_u_199
                local v211 = v209 < v_u_5.MagSize(v_u_1.LocalPlayer, v_u_199)
                local v212 = v_u_19[v210]
                if v212.Reloading and (not v211 and v212.Ammo < v209) then
                    v_u_13.Play("UI.ReloadDone")
                end
                v212.Ammo = v209
                v212.Reloading = v211
                v_u_18.AmmoChanged:Fire(v209, v211, v210)
            end
        end)
        return true
    end
    v_u_37[v_u_199] = os.clock()
    task.delay(v_u_200.ReloadTime, function()
        -- upvalues: (copy) v_u_202, (copy) v_u_201, (copy) v_u_199, (ref) v_u_5, (ref) v_u_1, (ref) v_u_19, (ref) v_u_13, (ref) v_u_18
        if v_u_202 == v_u_201.Token then
            local v213 = v_u_199
            local v214 = v_u_5.MagSize(v_u_1.LocalPlayer, v_u_199)
            local v215 = v_u_19[v213]
            if v215.Reloading and v215.Ammo < v214 then
                v_u_13.Play("UI.ReloadDone")
            end
            v215.Ammo = v214
            v215.Reloading = false
            v_u_18.AmmoChanged:Fire(v214, false, v213)
        end
    end)
    return true
end
function v_u_18.CancelReload(p216) -- name: CancelReload
    -- upvalues: (copy) v_u_19, (copy) v_u_5, (copy) v_u_37, (copy) v_u_1, (copy) v_u_13, (copy) v_u_18
    local v217 = p216 or "Glock"
    local v218 = v_u_19[v217]
    if v218.Reloading then
        local v219 = v_u_5.Guns[v217]
        if not v219.Heat then
            v218.Token = v218.Token + 1
            if not v219.ReloadPerRound then
                local v220 = v219.ReloadTime
                local v221 = v_u_37[v217]
                local v222
                if v221 == nil then
                    v222 = false
                else
                    v222 = os.clock() - v221 >= v220 * v_u_5.ReloadKeepAt
                end
                if v222 then
                    local v223 = v_u_5.MagSize(v_u_1.LocalPlayer, v217)
                    local v224 = v_u_19[v217]
                    if v224.Reloading and v224.Ammo < v223 then
                        v_u_13.Play("UI.ReloadDone")
                    end
                    v224.Ammo = v223
                    v224.Reloading = false
                    v_u_18.AmmoChanged:Fire(v223, false, v217)
                    return
                end
            end
            local v225 = v218.Ammo
            local v226 = v_u_19[v217]
            if v226.Reloading and v226.Ammo < v225 then
                v_u_13.Play("UI.ReloadDone")
            end
            v226.Ammo = v225
            v226.Reloading = false
            v_u_18.AmmoChanged:Fire(v225, false, v217)
        end
    else
        return
    end
end
function v_u_18.GetRocket() -- name: GetRocket
    -- upvalues: (ref) v_u_41, (ref) v_u_40
    return v_u_41, v_u_40
end
function v_u_18.TryFireRocket(p227, p228) -- name: TryFireRocket
    -- upvalues: (ref) v_u_41, (ref) v_u_40, (copy) v_u_13, (copy) v_u_18, (ref) v_u_39, (ref) v_u_26, (copy) v_u_6
    if not v_u_41 or v_u_40 then
        return nil
    end
    v_u_41 = false
    v_u_40 = false
    v_u_18.RocketChanged:Fire(false, false)
    v_u_39 = (v_u_39 + 1) % 256
    v_u_26 = v_u_39
    v_u_6.RocketFire:Fire(p227, p228, v_u_39)
    v_u_18.LocalFired:Fire("RPG")
    return v_u_39
end
function v_u_18.ReloadRocket() -- name: ReloadRocket
    -- upvalues: (ref) v_u_41, (ref) v_u_40, (ref) v_u_27, (copy) v_u_13, (copy) v_u_18, (copy) v_u_37, (copy) v_u_6, (copy) v_u_15
    if v_u_41 or v_u_40 then
        return false
    end
    v_u_27 = v_u_27 + 1
    local v_u_229 = v_u_27
    v_u_41 = false
    v_u_40 = true
    v_u_18.RocketChanged:Fire(false, true)
    v_u_37.RPG = os.clock()
    v_u_6.RocketReload:Fire()
    task.delay(v_u_15.ReloadTime, function()
        -- upvalues: (copy) v_u_229, (ref) v_u_27, (ref) v_u_40, (ref) v_u_41, (ref) v_u_13, (ref) v_u_18
        if v_u_229 == v_u_27 then
            if v_u_40 and not v_u_41 then
                v_u_13.Play("UI.ReloadDone")
            end
            v_u_41 = true
            v_u_40 = false
            v_u_18.RocketChanged:Fire(true, false)
        end
    end)
    return true
end
function v_u_18.CancelRocketReload() -- name: CancelRocketReload
    -- upvalues: (ref) v_u_40, (ref) v_u_27, (ref) v_u_41, (copy) v_u_15, (copy) v_u_37, (copy) v_u_5, (copy) v_u_13, (copy) v_u_18
    if v_u_40 then
        v_u_27 = v_u_27 + 1
        local v230 = v_u_41
        if not v230 then
            local v231 = v_u_15.ReloadTime
            local v232 = v_u_37.RPG
            if v232 == nil then
                v230 = false
            else
                v230 = os.clock() - v232 >= v231 * v_u_5.ReloadKeepAt
            end
        end
        if v_u_40 and (v230 and not v_u_41) then
            v_u_13.Play("UI.ReloadDone")
        end
        v_u_41 = v230
        v_u_40 = false
        v_u_18.RocketChanged:Fire(v230, false)
    end
end
function v_u_18.GetFuel() -- name: GetFuel
    -- upvalues: (ref) v_u_21, (ref) v_u_42
    return v_u_21, v_u_42
end
function v_u_18.TryFlame(p233, p234, _) -- name: TryFlame
    -- upvalues: (ref) v_u_42, (ref) v_u_21, (ref) v_u_30, (copy) v_u_16, (ref) v_u_31, (copy) v_u_6, (copy) v_u_13, (copy) v_u_18
    if v_u_42 or v_u_21 <= 0 then
        return false
    end
    local v235 = os.clock()
    local v236 = v235 - v_u_30
    if v_u_16.TickInterval <= v236 and v235 - v_u_31 >= v_u_16.TickInterval * 0.8 then
        local v237
        if v236 < v_u_16.TickInterval * 2 then
            v237 = v_u_30 + v_u_16.TickInterval
        else
            v237 = v235
        end
        v_u_30 = v237
        v_u_31 = v235
        v_u_6.Flame:Fire(p233, p234)
        local v238 = v_u_21 - v_u_16.FuelPerSecond * v_u_16.TickInterval
        local v239 = math.max(v238, 0)
        if v_u_42 and v_u_21 < v239 then
            v_u_13.Play("UI.ReloadDone")
        end
        v_u_21 = v239
        v_u_42 = false
        v_u_18.FuelChanged:Fire(v_u_21, false)
    end
    return true
end
function v_u_18.ReloadFuel() -- name: ReloadFuel
    -- upvalues: (ref) v_u_42, (ref) v_u_21, (copy) v_u_16, (ref) v_u_28, (copy) v_u_13, (copy) v_u_18, (copy) v_u_37, (copy) v_u_6
    if v_u_42 or v_u_21 >= v_u_16.FuelMax then
        return false
    end
    v_u_28 = v_u_28 + 1
    local v_u_240 = v_u_28
    v_u_21 = v_u_21
    v_u_42 = true
    v_u_18.FuelChanged:Fire(v_u_21, true)
    v_u_37.Flamethrower = os.clock()
    v_u_6.FlameReload:Fire()
    task.delay(v_u_16.ReloadTime, function()
        -- upvalues: (copy) v_u_240, (ref) v_u_28, (ref) v_u_16, (ref) v_u_42, (ref) v_u_21, (ref) v_u_13, (ref) v_u_18
        if v_u_240 == v_u_28 then
            local v241 = v_u_16.FuelMax
            if v_u_42 and v_u_21 < v241 then
                v_u_13.Play("UI.ReloadDone")
            end
            v_u_21 = v241
            v_u_42 = false
            v_u_18.FuelChanged:Fire(v_u_21, false)
        end
    end)
    return true
end
function v_u_18.CancelFuelReload() -- name: CancelFuelReload
    -- upvalues: (ref) v_u_42, (ref) v_u_28, (copy) v_u_16, (copy) v_u_37, (copy) v_u_5, (ref) v_u_21, (copy) v_u_13, (copy) v_u_18
    if v_u_42 then
        v_u_28 = v_u_28 + 1
        local v242 = v_u_16.ReloadTime
        local v243 = v_u_37.Flamethrower
        local v244
        if v243 == nil then
            v244 = false
        else
            v244 = os.clock() - v243 >= v242 * v_u_5.ReloadKeepAt
        end
        local v245
        if v244 then
            v245 = v_u_16.FuelMax
        else
            v245 = v_u_21
        end
        if v_u_42 and v_u_21 < v245 then
            v_u_13.Play("UI.ReloadDone")
        end
        v_u_21 = v245
        v_u_42 = false
        v_u_18.FuelChanged:Fire(v_u_21, false)
    end
end
function v_u_18.GetGrenades() -- name: GetGrenades
    -- upvalues: (ref) v_u_22, (ref) v_u_34
    return v_u_22, v_u_34
end
function v_u_18.TryFireGrenade(p246, p247) -- name: TryFireGrenade
    -- upvalues: (ref) v_u_34, (ref) v_u_22, (copy) v_u_13, (copy) v_u_18, (ref) v_u_39, (ref) v_u_29, (copy) v_u_6
    if v_u_34 or v_u_22 <= 0 then
        return nil
    end
    local v248 = v_u_22 - 1
    if v_u_34 and v_u_22 < v248 then
        v_u_13.Play("UI.ReloadDone")
    end
    v_u_22 = v248
    v_u_34 = false
    v_u_18.GrenadeChanged:Fire(v248, false)
    v_u_39 = (v_u_39 + 1) % 256
    v_u_29 = v_u_39
    v_u_6.GrenadeFire:Fire(p246, p247, v_u_39)
    v_u_18.LocalFired:Fire("GrenadeLauncher")
    return v_u_39
end
function v_u_18.ReloadGrenades() -- name: ReloadGrenades
    -- upvalues: (ref) v_u_34, (ref) v_u_22, (copy) v_u_17, (ref) v_u_32, (copy) v_u_13, (copy) v_u_18, (copy) v_u_37, (copy) v_u_6
    if v_u_34 or v_u_22 >= v_u_17.Rounds then
        return false
    end
    v_u_32 = v_u_32 + 1
    local v_u_249 = v_u_32
    local v250 = v_u_22
    v_u_22 = v250
    v_u_34 = true
    v_u_18.GrenadeChanged:Fire(v250, true)
    v_u_37.GrenadeLauncher = os.clock()
    v_u_6.GrenadeReload:Fire()
    task.delay(v_u_17.ReloadTime, function()
        -- upvalues: (copy) v_u_249, (ref) v_u_32, (ref) v_u_17, (ref) v_u_34, (ref) v_u_22, (ref) v_u_13, (ref) v_u_18
        if v_u_249 == v_u_32 then
            local v251 = v_u_17.Rounds
            if v_u_34 and v_u_22 < v251 then
                v_u_13.Play("UI.ReloadDone")
            end
            v_u_22 = v251
            v_u_34 = false
            v_u_18.GrenadeChanged:Fire(v251, false)
        end
    end)
    return true
end
function v_u_18.CancelGrenadeReload() -- name: CancelGrenadeReload
    -- upvalues: (ref) v_u_34, (ref) v_u_32, (copy) v_u_17, (copy) v_u_37, (copy) v_u_5, (ref) v_u_22, (copy) v_u_13, (copy) v_u_18
    if v_u_34 then
        v_u_32 = v_u_32 + 1
        local v252 = v_u_17.ReloadTime
        local v253 = v_u_37.GrenadeLauncher
        local v254
        if v253 == nil then
            v254 = false
        else
            v254 = os.clock() - v253 >= v252 * v_u_5.ReloadKeepAt
        end
        local v255
        if v254 then
            v255 = v_u_17.Rounds
        else
            v255 = v_u_22
        end
        if v_u_34 and v_u_22 < v255 then
            v_u_13.Play("UI.ReloadDone")
        end
        v_u_22 = v255
        v_u_34 = false
        v_u_18.GrenadeChanged:Fire(v255, false)
    end
end
function v_u_18.RaycastWorms(p256, p257, p258, p259) -- name: RaycastWorms
    -- upvalues: (copy) v_u_8, (copy) v_u_5, (copy) v_u_7
    local v260 = v_u_8.View
    local v261 = v_u_8.Alphas
    local v262 = v_u_8.Dead
    local v263 = v_u_8.Info
    if v260 == nil then
        return nil, nil
    else
        local v264 = v263.beads
        local v265 = v263.radius * (p259 or v_u_5.Glock.HitRadiusScale)
        local v266 = v265 * v265
        local v267 = v265 * v_u_5.ThickWorm.HitScale
        local v268 = v267 * v267
        local v269 = v_u_5.ThickWorm.Every
        local v270 = v260.rx
        local v271 = v260.ry
        local v272 = v260.rz
        local v273 = v260.dx
        local v274 = v260.dy
        local v275 = v260.dz
        local v276 = p256.X
        local v277 = p256.Y
        local v278 = p256.Z
        local v279 = p257.X
        local v280 = p257.Y
        local v281 = p257.Z
        local v282 = nil
        local v283 = workspace.CurrentCamera
        local v284
        if v283 then
            v284 = v283.CFrame.Position
        else
            v284 = p256
        end
        local v285 = v_u_7.RenderDistance or (1 / 0)
        local v286 = v285 * v285
        local v287 = (v264 + 1) // 2
        local v288 = (v264 - 1) * v263.restLength * 2
        local v289 = v_u_8.Undrawn
        for v290 = 1, v260.W do
            if v262[v290] or v289[v290] then
                continue
            end
            local v291 = v261[v290]
            local v292 = (v290 - 1) * v264
            local v293, v294
            if v290 % v269 == 0 then
                v293 = v267
                v294 = v268
            else
                v293 = v265
                v294 = v266
            end
            local v295 = v292 + 1
            local v296 = v270[v295] + (v273[v295] - v270[v295]) * v291 - v276
            local v297 = v271[v295] + (v274[v295] - v271[v295]) * v291 - v277
            local v298 = v272[v295] + (v275[v295] - v272[v295]) * v291 - v278
            local v299 = v296 * v279 + v297 * v280 + v298 * v281
            local v300 = v288 + v293
            if v299 < -v300 or (p258 + v300 < v299 or v296 * v296 + v297 * v297 + v298 * v298 - v299 * v299 > v300 * v300) then
                continue
            end
            local v301 = v292 + v287
            local v302 = v270[v301] + (v273[v301] - v270[v301]) * v291 - v284.X
            local v303 = v271[v301] + (v274[v301] - v271[v301]) * v291 - v284.Y
            local v304 = v272[v301] + (v275[v301] - v272[v301]) * v291 - v284.Z
            if v286 < v302 * v302 + v303 * v303 + v304 * v304 then
                continue
            end
            local v305 = 0
            local v306 = 0
            local v307 = 0
            local v308 = 0
            local v309 = 0
            local v310 = 0
            for v311 = v292 + 1, v292 + v264 do
                local v312 = v270[v311] + (v273[v311] - v270[v311]) * v291 - v276
                local v313 = v271[v311] + (v274[v311] - v271[v311]) * v291 - v277
                local v314 = v272[v311] + (v275[v311] - v272[v311]) * v291 - v278
                local v315
                if v292 + 1 < v311 then
                    local v316 = (v312 + v305) * 0.5
                    local v317 = (v313 + v306) * 0.5
                    local v318 = (v314 + v307) * 0.5
                    local v319 = v316 * v279 + v317 * v280 + v318 * v281
                    if v319 > 0 and v319 < p258 + v293 then
                        local v320 = v316 * v316 + v317 * v317 + v318 * v318 - v319 * v319
                        if v320 < v294 then
                            local v321 = v294 - v320
                            local v322 = v319 - math.sqrt(v321)
                            v315 = math.max(v322, 0)
                            if v315 < p258 then
                                v282 = v290
                            else
                                v315 = p258
                            end
                        else
                            v315 = p258
                        end
                    else
                        v315 = p258
                    end
                else
                    v315 = p258
                end
                local v323 = v312 * v279 + v313 * v280 + v314 * v281
                if v323 > 0 and v323 < v315 + v293 then
                    local v324 = v312 * v312 + v313 * v313 + v314 * v314 - v323 * v323
                    if v324 < v294 then
                        local v325 = v294 - v324
                        local v326 = v323 - math.sqrt(v325)
                        p258 = math.max(v326, 0)
                        if p258 < v315 then
                            v282 = v290
                        else
                            p258 = v315
                        end
                    else
                        p258 = v315
                    end
                else
                    p258 = v315
                end
                v310 = v307
                v307 = v314
                v309 = v306
                v306 = v313
                v308 = v305
                v305 = v312
            end
            local v327 = v305 + (v305 - v308) * 0.6
            local v328 = v306 + (v306 - v309) * 0.6
            local v329 = v307 + (v307 - v310) * 0.6
            local v330 = v327 * v279 + v328 * v280 + v329 * v281
            if v330 <= 0 or v330 >= p258 + v293 then
                break
            end
            local v331 = v327 * v327 + v328 * v328 + v329 * v329 - v330 * v330
            if v331 >= v294 then
                break
            end
            local v332 = v294 - v331
            local v333 = v330 - math.sqrt(v332)
            local v334 = math.max(v333, 0)
            if v334 >= p258 then
                break
            end
            v282 = v290
            p258 = v334
        end
        local v335 = v_u_7.Ball.HitRadiusScale
        local v336 = nil
        for _, v337 in v_u_8.Balls or {} do
            local v338 = v337.Radius * v335
            local v339 = v337.Pos - p256
            local v340 = v339:Dot(v339)
            local v341 = v339:Dot(p257)
            if v340 < v338 * v338 then
                v336 = 0
            else
                if v341 <= 0 then
                    continue
                end
                local v342 = v340 - v341 * v341
                if v342 >= v338 * v338 then
                    continue
                end
                local v343 = v338 * v338 - v342
                local v344 = v341 - math.sqrt(v343)
                if v344 >= (v336 or p258) then
                    continue
                end
                v336 = v344
            end
        end
        if v336 and v336 < p258 then
            return nil, p256 + p257 * v336
        elseif v282 == nil then
            return nil, nil
        else
            return v282, p256 + p257 * p258
        end
    end
end
function v_u_18.HitEffect(p345, p346) -- name: HitEffect
    -- upvalues: (copy) v_u_10
    local v347 = v_u_10.Play
    local v348 = "GooHit"
    local v349
    if p346 then
        v349 = -p346
    else
        v349 = workspace.CurrentCamera.CFrame.Position - p345
    end
    local v350 = v349.Magnitude < 0.001 and Vector3.new(0, 1, 0) or v349
    local v351 = CFrame.lookAt(p345, p345 + v350.Unit)
    local v352 = {}
    local v353 = (workspace.CurrentCamera.CFrame.Position - p345).Magnitude
    v352.Scale = v353 < 8 and 0.35 or (v353 < 16 and 0.55 or (v353 < 26 and 0.8 or 1))
    v347(v348, v351, v352)
end
function v_u_18.GetEffectsFolder() -- name: GetEffectsFolder
    -- upvalues: (ref) v_u_35
    return v_u_35
end
function v_u_18.ShotImpact(p354, p355, p356) -- name: ShotImpact
    -- upvalues: (copy) v_u_5, (copy) v_u_10, (copy) v_u_13, (copy) v_u_14
    local v357 = v_u_5.Guns[p354]
    if v357 ~= nil and (v357.Explosive ~= nil and (p356 - p355).Magnitude < v357.Range - 8) then
        local v358 = p356 + (p355 - p356).Unit * 0.5
        v_u_10.Play("BarrettBlast", CFrame.lookAt(v358, v358 + Vector3.new(0, 1, 0)))
        v_u_13.Play("Grenade.Explode", v358, 0.6, 1.25)
        v_u_14.At(v358, 0.8, 45, 0.3)
    end
end
return v_u_18
