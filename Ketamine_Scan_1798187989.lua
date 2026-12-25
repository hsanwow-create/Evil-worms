local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v5 = require(v_u_2:WaitForChild("Packages"):WaitForChild("Signal"))
local v6 = script.Parent:WaitForChild("Shared")
local v_u_7 = require(v6:WaitForChild("CombatConfig"))
local v_u_8 = require(v6:WaitForChild("ArsenalPackets"))
local v_u_9 = require(script.Parent:WaitForChild("VFX"))
local v_u_10 = require(script.Parent:WaitForChild("SpreadWork"))
local v_u_11 = require(script.Parent:WaitForChild("RocketController"))
local v_u_12 = require(script.Parent:WaitForChild("ArsenalFx2"))
local v_u_13 = require(script.Parent:WaitForChild("ScytheFx"))
local v_u_14 = require(script.Parent:WaitForChild("ArsenalFx3"))
local v_u_15 = require(script.Parent:WaitForChild("BowFx"))
local v_u_16 = require(script.Parent:WaitForChild("HydraFx"))
local v_u_17 = require(script.Parent:WaitForChild("ShieldFx"))
local v_u_18 = require(script.Parent:WaitForChild("PrismFx"))
local v_u_19 = require(script.Parent:WaitForChild("VulcanFx"))
local v_u_20 = require(script.Parent:WaitForChild("GadgetFx3"))
local v_u_21 = require(script.Parent:WaitForChild("SprayFx3"))
local v_u_22 = require(v_u_2:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_23 = require(v_u_2:WaitForChild("Services"):WaitForChild("SettingsService"):WaitForChild("ClientSettings"))
local v_u_24 = require(v_u_2:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_25 = v_u_8.Kinds
local v_u_26 = v_u_7.Arsenal
local v_u_27 = v_u_1.LocalPlayer
local v_u_28 = {
    ["Changed"] = v5.new(),
    ["Fired"] = v5.new(),
    ["GrappleMuzzle"] = nil
}
local v_u_29 = {}
for v30, v31 in v_u_26 do
    v_u_29[v30] = {
        ["Ammo"] = nil,
        ["Reloading"] = false,
        ["Token"] = 0,
        ["Aux"] = 1,
        ["LastTick"] = 0,
        ["LastSent"] = 0,
        ["RechargeAt"] = (1 / 0),
        ["Ammo"] = v31.MaxAmmo
    }
end
local v_u_32 = 0
local v_u_33 = {}
local v_u_34 = nil
local v_u_35 = {}
function v_u_28.Get(p36) -- name: Get
    -- upvalues: (copy) v_u_29
    local v37 = v_u_29[p36]
    if v37 == nil then
        return 0, false, 1
    else
        return v37.Ammo, v37.Reloading, v37.Aux
    end
end
function v_u_28.RechargeLeft(p38) -- name: RechargeLeft
    -- upvalues: (copy) v_u_29
    local v39 = v_u_29[p38]
    if v39 == nil or v39.RechargeAt == (1 / 0) then
        return 0
    end
    local v40 = v39.RechargeAt - os.clock()
    return math.max(0, v40)
end
local v_u_41 = {}
function v_u_28.StartCooldown(p42, p43) -- name: StartCooldown
    -- upvalues: (copy) v_u_41
    v_u_41[p42] = {
        ["At"] = os.clock() + p43,
        ["Total"] = p43
    }
end
function v_u_28.CooldownLeft(p44) -- name: CooldownLeft
    -- upvalues: (copy) v_u_41
    local v45 = v_u_41[p44]
    if v45 == nil then
        return 0, 0
    end
    local v46 = v45.At - os.clock()
    if v46 > 0 then
        return v46, v45.Total
    end
    v_u_41[p44] = nil
    return 0, 0
end
function v_u_28.Use(p47, p48, p49, p50) -- name: Use
    -- upvalues: (copy) v_u_26, (copy) v_u_29, (copy) v_u_28, (ref) v_u_32, (copy) v_u_33, (copy) v_u_8, (copy) v_u_27
    local v51 = v_u_26[p47]
    local v52 = v_u_29[p47]
    if v52.Reloading then
        return nil
    end
    if v51.MaxAmmo > 0 then
        if v52.Ammo < 1 then
            return nil
        end
        v52.Ammo = v52.Ammo - 1
        if v51.Recharge and v52.RechargeAt == (1 / 0) then
            v52.RechargeAt = os.clock() + v51.Recharge
        end
        local v53 = v52.Ammo
        local v54 = v_u_29[p47]
        v54.Ammo = v53
        v54.Reloading = false
        v_u_28.Changed:Fire(p47, v53, false, v54.Aux)
    end
    v_u_32 = v_u_32 % 255 + 1
    if v51.MaxAmmo > 0 then
        v_u_33[p47] = v_u_32
    end
    v_u_8.Use:Fire(v51.ArsenalId, p48, p49, v_u_32, p50 or 0)
    v_u_28.Fired:Fire(v_u_27, p47 == "ReaperScythe" and p50 == 1 and "ReaperScytheThrow" or p47)
    return v_u_32
end
function v_u_28.ConeTick(p55, p56, p57, _) -- name: ConeTick
    -- upvalues: (copy) v_u_26, (copy) v_u_29, (copy) v_u_28, (copy) v_u_8
    local v58 = v_u_26[p55]
    local v59 = v_u_29[p55]
    if v59.Reloading or v59.Ammo <= 0 then
        return false
    end
    local v60 = os.clock()
    local v61 = v60 - v59.LastTick
    if v58.TickInterval <= v61 and v60 - v59.LastSent >= v58.TickInterval * 0.8 then
        local v62
        if v61 < v58.TickInterval * 2 then
            v62 = v59.LastTick + v58.TickInterval
        else
            v62 = v60
        end
        v59.LastTick = v62
        v59.LastSent = v60
        local v63 = v59.Ammo - v58.PerSecond * v58.TickInterval
        v59.Ammo = math.max(0, v63)
        local v64 = v59.Ammo
        local v65 = v_u_29[p55]
        v65.Ammo = v64
        v65.Reloading = false
        v_u_28.Changed:Fire(p55, v64, false, v65.Aux)
        v_u_8.Use:Fire(v58.ArsenalId, p56, p57, 0, 0)
    end
    return true
end
function v_u_28.HoldTick(p66, p67, p68) -- name: HoldTick
    -- upvalues: (copy) v_u_26, (copy) v_u_29, (copy) v_u_8
    local v69 = v_u_26[p66]
    local v70 = v_u_29[p66]
    if v70.Ammo < 1 then
        return false
    end
    local v71 = os.clock()
    if v71 - v70.LastTick >= v69.TickInterval then
        v70.LastTick = v71
        v_u_8.Use:Fire(v69.ArsenalId, p67, p68, 0, 0)
    end
    return true
end
function v_u_28.Trigger(p72, p73) -- name: Trigger
    -- upvalues: (copy) v_u_8, (copy) v_u_26, (copy) v_u_28, (copy) v_u_27
    v_u_8.Use:Fire(v_u_26[p72].ArsenalId, Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), 0, p73)
    v_u_28.Fired:Fire(v_u_27, p72 .. "Trigger")
end
function v_u_28.Release(p74) -- name: Release
    -- upvalues: (copy) v_u_8, (copy) v_u_26
    v_u_8.Release:Fire(v_u_26[p74].ArsenalId)
end
local v_u_75 = {}
function v_u_28.SteerFor(p76, p77) -- name: SteerFor
    -- upvalues: (copy) v_u_75, (copy) v_u_8, (copy) v_u_26
    local v78 = os.clock()
    if v78 - (v_u_75[p76] or 0) >= 0.1 then
        v_u_75[p76] = v78
        v_u_8.Use:Fire(v_u_26[p76].ArsenalId, p77, Vector3.new(0, 0, 1), 0, 1)
    end
end
function v_u_28.Steer(p79) -- name: Steer
    -- upvalues: (copy) v_u_28
    v_u_28.SteerFor("OrbitalLaser", p79)
end
function v_u_28.Cooled(p80, p81) -- name: Cooled
    -- upvalues: (copy) v_u_29, (copy) v_u_28
    if not v_u_29[p80].Reloading then
        local v82 = v_u_29[p80]
        v82.Ammo = p81
        v82.Reloading = false
        v_u_28.Changed:Fire(p80, p81, false, v82.Aux)
    end
end
function v_u_28.Reload(p_u_83) -- name: Reload
    -- upvalues: (copy) v_u_26, (copy) v_u_29, (copy) v_u_28, (copy) v_u_35, (copy) v_u_8
    local v_u_84 = v_u_26[p_u_83]
    local v_u_85 = v_u_29[p_u_83]
    if v_u_84.ReloadTime == nil or v_u_85.Reloading then
        return false
    end
    local v86
    if p_u_83 == "RecoillessRifle" then
        v86 = v_u_85.Ammo >= v_u_84.MaxAmmo
    else
        v86 = false
    end
    if v_u_85.Ammo >= v_u_84.MaxAmmo and not v86 then
        return false
    end
    if v86 then
        v_u_85.Aux = v_u_85.Aux == 1 and 2 or 1
    end
    v_u_85.Token = v_u_85.Token + 1
    local v_u_87 = v_u_85.Token
    local v88 = v_u_85.Ammo
    local v89 = v_u_29[p_u_83]
    v89.Ammo = v88
    v89.Reloading = true
    v_u_28.Changed:Fire(p_u_83, v88, true, v89.Aux)
    v_u_35[p_u_83] = os.clock()
    v_u_8.Reload:Fire(v_u_84.ArsenalId)
    task.delay(v_u_84.ReloadTime, function()
        -- upvalues: (copy) v_u_87, (copy) v_u_85, (copy) p_u_83, (copy) v_u_84, (ref) v_u_29, (ref) v_u_28
        if v_u_87 == v_u_85.Token then
            local v90 = p_u_83
            local v91 = v_u_84.MaxAmmo
            local v92 = v_u_29[v90]
            v92.Ammo = v91
            v92.Reloading = false
            v_u_28.Changed:Fire(v90, v91, false, v92.Aux)
        end
    end)
    return true
end
function v_u_28.CancelReload(p93) -- name: CancelReload
    -- upvalues: (copy) v_u_29, (copy) v_u_26, (copy) v_u_35, (copy) v_u_7, (copy) v_u_28
    local v94 = v_u_29[p93]
    if v94.Reloading then
        v94.Token = v94.Token + 1
        local v95 = v_u_26[p93]
        local v96 = v_u_35[p93]
        local v97 = v95.ReloadTime
        if v97 and (v96 and os.clock() - v96 >= v97 * v_u_7.ReloadKeepAt) then
            local v98 = v95.MaxAmmo
            local v99 = v_u_29[p93]
            v99.Ammo = v98
            v99.Reloading = false
            v_u_28.Changed:Fire(p93, v98, false, v99.Aux)
        else
            if p93 == "RecoillessRifle" and v94.Ammo >= v_u_26[p93].MaxAmmo then
                v94.Aux = v94.Aux == 1 and 2 or 1
            end
            local v100 = v94.Ammo
            local v101 = v_u_29[p93]
            v101.Ammo = v100
            v101.Reloading = false
            v_u_28.Changed:Fire(p93, v100, false, v101.Aux)
        end
    else
        return
    end
end
function v_u_28.Deploy(p102) -- name: Deploy
    -- upvalues: (copy) v_u_8
    v_u_8.Deploy:Fire(p102)
end
local v_u_103 = {}
local v_u_104 = {}
local v_u_105 = v_u_7.HealPistol
local function v_u_107() -- name: dartPart
    -- upvalues: (ref) v_u_34
    local v106 = Instance.new("Part")
    v106.Name = "HealDart"
    v106.Size = Vector3.new(0.08, 0.08, 0.7)
    v106.Material = Enum.Material.Neon
    v106.Color = Color3.fromRGB(200, 242, 90)
    v106.Anchored = true
    v106.CanCollide = false
    v106.CanQuery = false
    v106.CanTouch = false
    v106.CastShadow = false
    v106.Transparency = 1
    v106.CFrame = CFrame.new(0, -400, 0)
    v106.Parent = v_u_34
    return v106
end
local function v_u_112() -- name: newAura
    -- upvalues: (ref) v_u_34, (copy) v_u_9, (copy) v_u_104
    local v108 = Instance.new("Part")
    v108.Name = "HealAura"
    v108.Size = Vector3.new(2, 3, 1.2)
    v108.Transparency = 1
    v108.Anchored = true
    v108.CanCollide = false
    v108.CanQuery = false
    v108.CanTouch = false
    v108.CastShadow = false
    v108.CFrame = CFrame.new(0, -400, 0)
    v108.Parent = v_u_34
    local v109 = v_u_9.Attach("HealAura", v108)
    v109:SetEnabled(false)
    local v110 = {
        ["Part"] = nil,
        ["Looper"] = nil,
        ["Until"] = 0,
        ["Busy"] = false,
        ["Target"] = nil,
        ["Part"] = v108,
        ["Looper"] = v109
    }
    local v111 = v_u_104
    table.insert(v111, v110)
    return v110
end
local function v_u_121(p113, p114, p115) -- name: healed
    -- upvalues: (copy) v_u_9, (copy) v_u_22, (copy) v_u_104, (copy) v_u_112, (copy) v_u_105
    v_u_9.Play("HealBurst", CFrame.lookAt(p114, p115))
    v_u_22.Play(v_u_22.Has("Heal.Hit") and "Heal.Hit" or "UI.Switch", p114)
    if p113 ~= nil then
        local v116 = nil
        for _, v117 in v_u_104 do
            if not v117.Busy or v117.Target ~= p113 then
                continue
            end
            v116 = v117
        end
        if v116 == nil then
            for _, v118 in v_u_104 do
                if v118.Busy then
                    continue
                end
                v116 = v118
            end
        end
        local v119 = v116 or v_u_112()
        local v120 = os.clock() + v_u_105.HealTime
        v119.Busy = true
        v119.Target = p113
        v119.Until = v120
        v119.Looper:SetEnabled(true)
    end
end
local function v_u_130(p122, p123, p124) -- name: launchDart
    -- upvalues: (copy) v_u_103, (copy) v_u_107
    local v125 = nil
    for _, v126 in v_u_103 do
        if v126.Busy then
            continue
        end
        v125 = v126
    end
    local v127 = v125 or {
        ["Part"] = nil,
        ["From"] = nil,
        ["To"] = nil,
        ["T"] = 0,
        ["Len"] = 0,
        ["Busy"] = false,
        ["Target"] = nil,
        ["Part"] = v_u_107(),
        ["From"] = p122,
        ["To"] = p123
    }
    if v125 == nil then
        local v128 = v_u_103
        table.insert(v128, v127)
    end
    local v129 = (p123 - p122).Magnitude
    v127.From = p122
    v127.To = p123
    v127.T = 0
    v127.Len = v129
    v127.Busy = true
    v127.Target = p124
    v127.Part.Transparency = 0
end
local function v_u_137(p131) -- name: playerAt
    -- upvalues: (copy) v_u_1
    local v132 = 6
    local v133 = nil
    for _, v134 in v_u_1:GetPlayers() do
        local v135 = v134.Character
        if v135 then
            v135 = v135:FindFirstChild("HumanoidRootPart")
        end
        if not v135 then
            continue
        end
        local v136 = (v135.Position - p131).Magnitude
        if v136 >= v132 then
            continue
        end
        v133 = v134
        v132 = v136
    end
    return v133
end
function v_u_28.HealLocal(p138, p139, p140) -- name: HealLocal
    -- upvalues: (copy) v_u_27, (copy) v_u_121, (copy) v_u_130
    if p138 == v_u_27 then
        v_u_121(v_u_27, p140, p139)
    else
        v_u_130(p139, p140, p138)
    end
end
local v_u_141 = {}
local function v_u_148(p142) -- name: orbFor
    -- upvalues: (copy) v_u_141, (ref) v_u_34, (copy) v_u_9
    for _, v143 in v_u_141 do
        if v143.Busy then
            continue
        end
        v143.Busy = true
        v143.Key = p142
        v143.Age = 0
        return v143
    end
    local v144 = Instance.new("Part")
    v144.Name = "VoidOrb"
    v144.Shape = Enum.PartType.Ball
    v144.Size = Vector3.new(0.6, 0.6, 0.6)
    v144.Material = Enum.Material.SmoothPlastic
    v144.Color = Color3.new(0, 0, 0)
    v144.Anchored = true
    v144.CanCollide = false
    v144.CanQuery = false
    v144.CanTouch = false
    v144.CastShadow = false
    v144.Transparency = 1
    v144.CFrame = CFrame.new(0, -400, 0)
    v144.Parent = v_u_34
    local v145
    if v_u_9.Has("VoidOrbFly") then
        v145 = v_u_9.Attach("VoidOrbFly", v144)
    else
        v145 = nil
    end
    if v145 then
        v145:SetEnabled(false)
    end
    local v146 = {
        ["Part"] = nil,
        ["Pos"] = Vector3.new(0, 0, 0),
        ["Vel"] = Vector3.new(0, 0, 0),
        ["Age"] = 0,
        ["Busy"] = true,
        ["Key"] = nil,
        ["Looper"] = nil,
        ["Part"] = v144,
        ["Key"] = p142,
        ["Looper"] = v145
    }
    local v147 = v_u_141
    table.insert(v147, v146)
    return v146
end
local function v_u_151(p149) -- name: orbStop
    -- upvalues: (copy) v_u_141
    for _, v150 in v_u_141 do
        if not v150.Busy or v150.Key ~= p149 then
            continue
        end
        v150.Busy = false
        v150.Part.Transparency = 1
        if v150.Looper then
            v150.Looper:SetEnabled(false)
        end
        return v150
    end
    return nil
end
local function v_u_158(p152, p153, p154) -- name: launchOrb
    -- upvalues: (copy) v_u_148
    local v155 = v_u_148(p152)
    v155.Pos = p153
    v155.Vel = p154
    v155.Part.Transparency = 0
    local v156 = v155.Part
    local v157
    if p154.Magnitude > 0.001 then
        v157 = CFrame.lookAt(p153, p153 + p154)
    else
        v157 = CFrame.new(p153)
    end
    v156.CFrame = v157
    if v155.Looper then
        v155.Looper:SetEnabled(true)
    end
end
local v_u_159 = {}
local function v_u_168(p160, p161) -- name: openHole
    -- upvalues: (copy) v_u_159, (ref) v_u_34, (copy) v_u_9, (copy) v_u_22
    local v162 = nil
    for _, v163 in v_u_159 do
        if v163.Busy then
            continue
        end
        v162 = v163
    end
    if v162 == nil then
        local v164 = Instance.new("Part")
        v164.Name = "VoidHole"
        v164.Size = Vector3.new(16, 16, 16)
        v164.Transparency = 1
        v164.Anchored = true
        v164.CanCollide = false
        v164.CanQuery = false
        v164.CanTouch = false
        v164.CFrame = CFrame.new(0, -400, 0)
        v164.Parent = v_u_34
        local v165 = Instance.new("Part")
        v165.Name = "VoidCore"
        v165.Shape = Enum.PartType.Ball
        v165.Material = Enum.Material.SmoothPlastic
        v165.Color = Color3.new(0, 0, 0)
        v165.Reflectance = 0
        v165.Size = Vector3.new(2.4, 2.4, 2.4)
        v165.Anchored = true
        v165.CanCollide = false
        v165.CanQuery = false
        v165.CanTouch = false
        v165.CastShadow = false
        v165.Transparency = 1
        v165.CFrame = CFrame.new(0, -400, 0)
        v165.Parent = v_u_34
        local v166
        if v_u_9.Has("VoidPull") then
            v166 = v_u_9.Attach("VoidPull", v164)
        else
            v166 = nil
        end
        v162 = {
            ["Anchor"] = nil,
            ["Looper"] = nil,
            ["Until"] = 0,
            ["Busy"] = false,
            ["Core"] = nil,
            ["Pulse"] = 0,
            ["Anchor"] = v164,
            ["Looper"] = v166,
            ["Core"] = v165
        }
        local v167 = v_u_159
        table.insert(v167, v162)
    end
    v162.Busy = true
    v162.Until = os.clock() + p161
    v162.Anchor.CFrame = CFrame.new(p160)
    v162.Core.CFrame = CFrame.new(p160)
    v162.Core.Transparency = 0
    if v162.Looper then
        v162.Looper:SetEnabled(true)
    end
    v_u_22.Play("Void.Open", p160)
end
local v_u_169 = {}
local v_u_170 = nil
local v_u_171 = {
    ["Low"] = true,
    ["Minimum"] = true
}
local function v_u_178() -- name: newGhost
    -- upvalues: (copy) v_u_2, (ref) v_u_170, (copy) v_u_169
    local v172 = v_u_2:FindFirstChild("WormSwarm")
    if v172 then
        v172 = v172:FindFirstChild("WormTemplate")
    end
    if v172 == nil then
        v172 = nil
    elseif not v172:IsA("MeshPart") then
        v172 = v172:FindFirstChildWhichIsA("MeshPart", true)
    end
    if v172 == nil then
        return nil
    end
    if v_u_170 == nil then
        local v173 = Instance.new("Model")
        v173.Name = "VoidGhosts"
        v_u_170 = v173
    end
    local v174 = v172:Clone()
    for _, v175 in v174:GetChildren() do
        v175:Destroy()
    end
    v174.Name = "VoidGhost"
    v174.Anchored = true
    v174.CanCollide = false
    v174.CanQuery = false
    v174.CanTouch = false
    v174.CastShadow = false
    v174.Transparency = 1
    v174.CFrame = CFrame.new(0, -400, 0)
    v174.Parent = v_u_170
    local v176 = {
        ["Part"] = nil,
        ["Busy"] = false,
        ["T0"] = 0,
        ["Centre"] = Vector3.new(0, 0, 0),
        ["Off"] = Vector3.new(0, 0, 0),
        ["Base"] = nil,
        ["Girth"] = 1,
        ["Part"] = v174,
        ["Base"] = v174.Size
    }
    local v177 = v_u_169
    table.insert(v177, v176)
    return v176
end
local function v_u_196(p179, p180, p181) -- name: swallowGhost
    -- upvalues: (copy) v_u_159, (copy) v_u_4, (copy) v_u_171, (copy) v_u_169, (copy) v_u_7
    local v182 = 9
    local v183 = nil
    for _, v184 in v_u_159 do
        if not v184.Busy then
            continue
        end
        local v185 = (v184.Anchor.Position - p179).Magnitude
        if v185 >= v182 then
            continue
        end
        v183 = v184
        v182 = v185
    end
    if v183 == nil then
        return
    else
        local v186 = workspace:FindFirstChild("WormSwarm_Local")
        if v186 then
            v186 = v186:GetAttribute("Quality")
        end
        local v187 = (v_u_4.PreferredInput == Enum.PreferredInput.Touch or type(v186) == "string" and v_u_171[v186]) and 50 or 200
        local v188 = 0
        local v189 = nil
        for _, v190 in v_u_169 do
            if v190.Busy then
                v188 = v188 + 1
            else
                if v189 ~= nil then
                    continue
                end
                v189 = v190
            end
        end
        if v189 == nil or v187 <= v188 then
            v183.Pulse = os.clock()
        else
            local v191 = os.clock()
            v189.Busy = true
            v189.T0 = v191
            v189.Centre = v183.Anchor.Position
            v189.Off = (p179 + p180) / 2 - v189.Centre
            v189.Girth = not p181 and 1 or v_u_7.ThickWorm.Girth
            local v192 = v189.Part
            local v193 = v189.Base.X * v189.Girth
            local v194 = v189.Base.Y * v189.Girth
            local v195 = v189.Base.Z
            v192.Size = Vector3.new(v193, v194, v195)
            v189.Part.CFrame = CFrame.lookAt((p179 + p180) / 2, p179)
            v189.Part.Transparency = 0
        end
    end
end
local function v_u_215(p197) -- name: stepGhosts
    -- upvalues: (copy) v_u_169, (copy) v_u_159
    for _, v198 in v_u_169 do
        if not v198.Busy then
            continue
        end
        local v199 = (p197 - v198.T0) / 0.6
        if v199 >= 1 then
            v198.Busy = false
            v198.Part.Transparency = 1
            for _, v200 in v_u_159 do
                if not v200.Busy or (v200.Anchor.Position - v198.Centre).Magnitude >= 0.5 then
                    continue
                end
                v200.Pulse = p197
            end
        else
            local v201 = v199 ^ 1.7
            local v202 = CFrame.Angles(0, -5.340707511102648 * v201, 0) * (v198.Off * (1 - v201))
            local v203 = v198.Centre + v202
            local v204 = v199 + 0.06
            local v205 = math.min(v204, 1) ^ 1.7
            local v206 = CFrame.Angles(0, -5.340707511102648 * v205, 0) * (v198.Off * (1 - v205))
            local v207 = v198.Centre + v206
            if (v207 - v203).Magnitude < 0.001 then
                v207 = v198.Centre
            end
            local v208 = 1 - 0.8 * v201
            local v209 = (1 + 1.6 * v201) * (1 - v201 ^ 4)
            local v210 = v198.Part
            local v211 = v198.Base.X * v198.Girth * v208
            local v212 = v198.Base.Y * v198.Girth * v208
            local v213 = v198.Base.Z * v209
            local v214 = math.max(v213, 0.05)
            v210.Size = Vector3.new(v211, v212, v214)
            v198.Part.CFrame = CFrame.lookAt(v203, v207) * CFrame.Angles(0, 0, v201 * 9)
            v198.Part.Transparency = v201 <= 0.8 and 0 or (v201 - 0.8) / 0.2
        end
    end
end
local function v_u_221(p216) -- name: closeHoleAt
    -- upvalues: (copy) v_u_159
    local v217 = 6
    local v218 = nil
    for _, v219 in v_u_159 do
        if not v219.Busy then
            continue
        end
        local v220 = (v219.Anchor.Position - p216).Magnitude
        if v220 >= v217 then
            continue
        end
        v218 = v219
        v217 = v220
    end
    if v218 then
        v218.Busy = false
        v218.Core.Transparency = 1
        if v218.Looper then
            v218.Looper:SetEnabled(false)
        end
    end
end
function v_u_28.FireOrb(p222, p223, p224, p225) -- name: FireOrb
    -- upvalues: (copy) v_u_158, (copy) v_u_27, (copy) v_u_26
    v_u_158(v_u_27.UserId .. ":" .. p222, p225 or p223, p224 * v_u_26.VoidPistol.Speed)
end
function v_u_28.FireRocket(p226, p227, p228, p229, p230) -- name: FireRocket
    -- upvalues: (copy) v_u_26, (copy) v_u_11, (copy) v_u_27
    local v231 = v_u_26[p226]
    v_u_11.Launch(v_u_27.UserId, p227, p228, p229, v231.Speed, v231.Gravity, p230)
end
local v_u_232 = nil
local v_u_233 = nil
local v_u_234 = nil
local v_u_235 = nil
local v_u_236 = nil
local v_u_237 = nil
local v_u_238 = {}
local v_u_239 = nil
local v_u_240 = nil
local v_u_241 = 0
local v_u_242 = 0
local v_u_243 = nil
local v_u_244 = 0
local v_u_245 = {}
local v_u_246 = 0
local function v_u_253(p247, p248, p249) -- name: screenFlash
    -- upvalues: (ref) v_u_237, (copy) v_u_23
    local v250 = (workspace.CurrentCamera.CFrame.Position - p247).Magnitude
    if p249 > v250 and (v_u_237 ~= nil and v_u_23.Flashes()) then
        local v251 = v_u_237
        local v252 = p248 * (1 - v250 / p249)
        v251.Brightness = 0.45 * v252
        v251.Contrast = 0.25 * v252
        v251.TintColor = Color3.fromRGB(255, 236, 205)
        game:GetService("TweenService"):Create(v251, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ["Brightness"] = 0,
            ["Contrast"] = 0,
            ["TintColor"] = nil,
            ["TintColor"] = Color3.new(1, 1, 1)
        }):Play()
    end
end
local function v_u_264(p254) -- name: setBeam
    -- upvalues: (ref) v_u_242, (ref) v_u_240, (copy) v_u_9, (copy) v_u_24, (copy) v_u_22, (copy) v_u_245, (ref) v_u_234, (ref) v_u_241, (ref) v_u_235, (ref) v_u_246, (copy) v_u_253, (ref) v_u_244
    if p254 == nil then
        if v_u_242 > 0 and v_u_240 then
            v_u_9.Play("OrbitalFinish", CFrame.lookAt(v_u_240, v_u_240 + Vector3.new(0, 1, 0)))
            v_u_24.At(v_u_240, 0.8, 90, 0.4)
            v_u_22.Play("Grenade.Explode", v_u_240, 0.8, 0.8)
        end
        for _, v255 in v_u_245 do
            v255:Stop(0.6)
        end
        local v256 = v_u_245
        table.clear(v256)
        v_u_242 = 0
        if v_u_234 then
            v_u_234:SetEnabled(false)
        end
    else
        if v_u_242 == 0 then
            v_u_241 = 0
            v_u_9.Play("OrbitalLand", CFrame.lookAt(p254, p254 + Vector3.new(0, 1, 0)))
            v_u_24.At(p254, 1.9, 160, 0.8, 11)
            v_u_22.Play("Explosion", p254, 1, 0.75)
            if v_u_235 then
                v_u_235.Position = p254 + Vector3.new(0, 3, 0)
                for _, v257 in v_u_245 do
                    v257:Stop(0.1)
                end
                local v258 = v_u_245
                table.clear(v258)
                local v259 = v_u_245
                local v260 = v_u_22.Loop
                local v261 = v_u_235
                table.insert(v259, v260("Orbital.Loop", v261))
                local v262 = v_u_22.Loop("Flame.Loop", v_u_235)
                v262:SetVolume(1.3)
                v262:SetPitch(0.7)
                local v263 = v_u_245
                table.insert(v263, v262)
            end
            v_u_246 = os.clock() + 0.5
            v_u_253(p254, 1, 140)
            v_u_244 = 0
        end
        v_u_242 = 1
        v_u_240 = p254
        if v_u_235 then
            v_u_235.Position = p254 + Vector3.new(0, 3, 0)
        end
        if v_u_234 then
            v_u_234.Attachment.WorldCFrame = CFrame.lookAt(p254, p254 + Vector3.new(0, 1, 0))
            v_u_234:SetEnabled(true)
        end
    end
end
local function v_u_278(p265) -- name: stepBeam
    -- upvalues: (ref) v_u_233, (ref) v_u_243, (ref) v_u_244, (ref) v_u_232, (ref) v_u_242, (ref) v_u_241, (ref) v_u_240, (ref) v_u_236, (ref) v_u_235, (copy) v_u_24, (ref) v_u_246, (copy) v_u_22
    local v266 = os.clock()
    if v_u_233 then
        local v267 = v_u_233
        if v_u_243 and v266 < v_u_244 then
            v267:Place(v_u_243 + Vector3.new(0, 320, 0), v_u_243)
            v267:Show(0.55 + 0.45 * math.random(), 1)
        else
            v267:Show(0)
        end
    end
    if v_u_232 == nil then
        return
    else
        local v268 = v_u_232
        local v269 = v_u_241 < v_u_242 and 10 or 3.5
        local v270 = v_u_241
        local v271 = v_u_242 - v_u_241
        local v272 = -v269 * p265
        local v273 = v269 * p265
        v_u_241 = v270 + math.clamp(v271, v272, v273)
        if v_u_241 <= 0.001 or v_u_240 == nil then
            v268:Show(0)
            if v_u_236 then
                v_u_236.Enabled = false
            end
        else
            local v274 = v_u_240
            v268:Place(v274 + Vector3.new(0, 320, 0), v274)
            local v275 = v_u_241 * 0.65 + 0.35
            local v276 = v266 * 9
            v268:Show(v_u_241, v275 * (math.sin(v276) * 0.08 + 1 + 0.04 * (math.random() - 0.5)))
            if v_u_235 and v_u_236 then
                v_u_235.Position = v274 + Vector3.new(0, 3, 0)
                v_u_236.Enabled = true
                v_u_236.Brightness = (5 + 3 * math.random()) * v_u_241
                v_u_236.Range = 42 + 8 * math.random()
            end
            local v277 = (workspace.CurrentCamera.CFrame.Position - v274).Magnitude
            if v277 < 130 then
                v_u_24.Rumble("Orbital", 0.5 * (1 - v277 / 130) * v_u_241, 12)
            end
            if v_u_242 > 0 and v_u_246 <= v266 then
                v_u_246 = v266 + 0.45 + math.random() * 0.45
                v_u_22.Play("Grenade.Explode", v274, 0.3 + math.random() * 0.15, 0.6 + math.random() * 0.2)
            end
        end
    end
end
local v_u_279 = nil
local v_u_280 = nil
local v_u_281 = {}
local v_u_282 = nil
local v_u_283 = RaycastParams.new()
v_u_283.FilterType = Enum.RaycastFilterType.Include
v_u_283.FilterDescendantsInstances = { workspace.Terrain }
v_u_283.IgnoreWater = true
local function v_u_287(p284) -- name: tooHigh
    -- upvalues: (copy) v_u_283, (copy) v_u_26
    if p284.Instance == workspace.Terrain or p284.Normal.Y <= 0.6 then
        return false
    end
    local v285 = workspace:Raycast(p284.Position + Vector3.new(0, 1, 0), Vector3.new(0, -150, 0), v_u_283)
    local v286
    if v285 == nil then
        v286 = false
    else
        v286 = p284.Position.Y - v285.Position.Y > v_u_26.GrapplePistol.MaxRoof
    end
    return v286
end
local function v_u_308(p288, p289, p290) -- name: findLedge
    -- upvalues: (copy) v_u_26, (copy) v_u_287
    local v291 = v_u_26.GrapplePistol
    local v292 = p289.Y
    if math.abs(v292) > 0.6 then
        return nil, nil
    end
    local v293 = p289.X
    local v294 = p289.Z
    local v295 = Vector3.new(v293, 0, v294).Unit
    local v296 = -v295
    local v297 = v291.LedgeReach
    local v298 = workspace
    local v299 = p288 + v295 * 1.5
    local v300 = v297 + 4
    local v301 = v298:Raycast(v299, Vector3.new(0, v300, 0), p290)
    local v302
    if v301 then
        v302 = v301.Distance - 1
    else
        v302 = v297 + 4
    end
    if v302 < 3 then
        return nil, nil
    end
    for _, v303 in { 2, 3.5, 5 } do
        local v304 = p288 + v296 * v303 + Vector3.new(0, v302, 0)
        local v305 = workspace
        local v306 = -(v302 + 2)
        local v307 = v305:Raycast(v304, Vector3.new(0, v306, 0), p290)
        if not v307 or (v307.Normal.Y <= 0.6 or (v307.Distance <= 0.05 or v307.Position.Y <= p288.Y - 1)) then
            continue
        end
        if v_u_287(v307) then
            return nil, nil, true
        else
            return v307.Position, v296
        end
    end
    return nil, nil
end
function v_u_28.Zip(p309, p310, p311, p312) -- name: Zip
    -- upvalues: (copy) v_u_26, (copy) v_u_27, (copy) v_u_308, (copy) v_u_287, (ref) v_u_280, (ref) v_u_279
    local v313 = v_u_26.GrapplePistol
    local v314 = v_u_27.Character
    if v314 then
        v314 = v314:FindFirstChild("HumanoidRootPart")
    end
    if v314 == nil then
        return nil
    end
    local v315, v316, v317
    if p310 and (p311 and p312) then
        v315, v316, v317 = v_u_308(p310, p311, p312)
        if v315 == nil then
            local v318 = workspace:Raycast(p309, Vector3.new(0, -60, 0), p312)
            if v318 and v_u_287(v318) then
                return "Slip"
            end
        end
    else
        v315 = nil
        v316 = nil
        v317 = nil
    end
    if v315 then
        local v319 = p309.X
        local v320 = p309.Y
        local v321 = v314.Position.Y + 0.5
        local v322 = math.max(v320, v321)
        local v323 = p309.Z
        p309 = Vector3.new(v319, v322, v323)
    end
    local v324 = (p309 - v314.Position).Magnitude
    v_u_280 = nil
    local v325 = {
        ["Point"] = p309
    }
    local v326 = os.clock()
    local v327 = v324 / v313.PullSpeed + 0.25
    v325.Until = v326 + math.min(v327, 1.6)
    v325.Ledge = v315
    v325.Inward = v316
    v_u_279 = v325
    return v317 and "NoLedge" or nil
end
local function v_u_346(p328, p329, p330, p331) -- name: mantleLaunch
    -- upvalues: (copy) v_u_26, (ref) v_u_280
    local v332 = v_u_26.GrapplePistol
    local v333 = workspace.Gravity
    local v334 = p329.HipHeight + p328.Size.Y / 2
    local v335 = p330.Y + v334 + v332.LedgeClear - p328.Position.Y
    local v336 = math.max(v335, 2)
    local v337 = 2 * v333 * v336
    local v338 = math.sqrt(v337)
    local v339 = v338 / v333
    local v340 = p330 + p331 * 3
    local v341 = v340.X - p328.Position.X
    local v342 = v340.Z - p328.Position.Z
    local v343 = Vector3.new(v341, 0, v342)
    local v344 = v343.Magnitude / (v339 * 1.25)
    local v345 = math.clamp(v344, 6, 28)
    if v343.Magnitude > 0.05 then
        p331 = v343.Unit
    end
    p329:ChangeState(Enum.HumanoidStateType.Freefall)
    p328.AssemblyLinearVelocity = p331 * v345 + Vector3.new(0, v338, 0)
    v_u_280 = {
        ["Inward"] = p331,
        ["Speed"] = v345,
        ["Until"] = os.clock() + v339 * 2 + 0.3,
        ["Grace"] = os.clock() + 0.25
    }
end
local v_u_347 = {}
local function v_u_356(p348) -- name: lineFor
    -- upvalues: (copy) v_u_281, (copy) v_u_347, (ref) v_u_282
    local v349 = v_u_281[p348]
    if v349 then
        return v349
    end
    local v350 = table.remove(v_u_347)
    if v350 then
        v350.Until = 0
        v_u_281[p348] = v350
        return v350
    end
    local v351 = Instance.new("Attachment")
    local v352 = Instance.new("Attachment")
    local v353 = v_u_282
    v351.Parent = v_u_282
    v352.Parent = v353
    local v354 = Instance.new("Beam")
    v354.Attachment0 = v351
    v354.Attachment1 = v352
    v354.Width0 = 0.09
    v354.Width1 = 0.09
    v354.Color = ColorSequence.new(Color3.fromRGB(50, 46, 40))
    v354.LightInfluence = 1
    v354.FaceCamera = true
    v354.Segments = 1
    v354.Enabled = false
    v354.Parent = v_u_282
    local v355 = {
        ["Beam"] = nil,
        ["A0"] = nil,
        ["A1"] = nil,
        ["Until"] = 0,
        ["Beam"] = v354,
        ["A0"] = v351,
        ["A1"] = v352
    }
    v_u_281[p348] = v355
    return v355
end
local v_u_357 = {}
local v_u_358 = {}
local v_u_359 = {
    ["CryoCannon"] = "CryoStream",
    ["SaltThrower"] = "SaltSpray",
    ["LeafBlower"] = "BlowerGust",
    ["TarSprayer"] = "TarStream",
    ["SaltRing"] = "SaltPour"
}
local v_u_360 = {
    ["CryoCannon"] = "Cryo.Loop",
    ["SaltThrower"] = "Salt.Loop",
    ["LeafBlower"] = "Blower.Loop",
    ["TarSprayer"] = "Tar.Loop",
    ["SaltRing"] = "SaltRing.Loop"
}
local v_u_361 = {}
local function v_u_397(p362, p363, p364, p365, p366, p367) -- name: onFx
    -- upvalues: (copy) v_u_18, (copy) v_u_25, (copy) v_u_17, (copy) v_u_19, (copy) v_u_16, (copy) v_u_15, (copy) v_u_20, (copy) v_u_196, (copy) v_u_13, (copy) v_u_21, (copy) v_u_14, (copy) v_u_12, (copy) v_u_27, (copy) v_u_1, (copy) v_u_22, (copy) v_u_28, (copy) v_u_7, (copy) v_u_361, (copy) v_u_357, (copy) v_u_358, (copy) v_u_9, (copy) v_u_359, (copy) v_u_360, (copy) v_u_158, (copy) v_u_151, (copy) v_u_168, (copy) v_u_221, (copy) v_u_24, (copy) v_u_26, (copy) v_u_11, (ref) v_u_243, (ref) v_u_244, (copy) v_u_238, (copy) v_u_264, (ref) v_u_239, (copy) v_u_356, (copy) v_u_137, (copy) v_u_130, (copy) v_u_121
    if p362 >= 110 and p362 <= 114 then
        v_u_18.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif v_u_25.RiotBlock <= p362 and p362 <= v_u_25.RiotGrab then
        v_u_17.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif p362 == v_u_25.VulcanShell or p362 == v_u_25.VulcanHot then
        v_u_19.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif p362 == v_u_25.HydraShot then
        v_u_16.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif v_u_25.BowFired <= p362 then
        v_u_15.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif v_u_25.Bomblet <= p362 then
        v_u_20.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif p362 == v_u_25.OrbSwallow then
        v_u_196(p365, p366, p367 == 1)
        return
    elseif v_u_25.ScytheSpin <= p362 then
        v_u_13.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif v_u_25.TarGlob <= p362 and p362 <= v_u_25.TarGone then
        v_u_21.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif v_u_25.SawFired <= p362 then
        v_u_14.OnFx(p362, p363, p364, p365, p366, p367)
        return
    elseif v_u_25.DartFired <= p362 then
        v_u_12.OnFx(p362, p363, p364, p365, p366, p367)
    else
        local v368 = p363 == v_u_27.UserId
        local v369 = p363 .. ":" .. p364
        local v370 = v_u_1:GetPlayerByUserId(p363)
        if p362 == v_u_25.Swing then
            if not v368 then
                v_u_22.Play("Machete.Swing", p365)
                if v370 then
                    v_u_28.Fired:Fire(v370, "Machete")
                    return
                end
            end
        elseif p362 == v_u_25.ConeOn or p362 == v_u_25.ConeOff then
            if v368 then
                return
            end
            local v371 = v_u_7.ArsenalNameById[p367]
            if v371 == nil then
                return
            end
            local v372 = p363 .. ":" .. v371
            if p362 == v_u_25.ConeOff then
                local v373 = v_u_361[v372]
                v_u_361[v372] = nil
                if v373 then
                    local v374 = v_u_357[v373]
                    if v374 then
                        v374:SetEnabled(false)
                    end
                    local v375 = v_u_358[v373]
                    if v375 then
                        v375:Stop(0.12)
                        v_u_358[v373] = nil
                    end
                end
                return
            end
            local v_u_376 = v_u_1:GetPlayerByUserId(p363)
            if v_u_376 then
                v_u_376 = v_u_376.Character
            end
            if v_u_376 then
                v_u_376 = v_u_376:FindFirstChild(v371)
            end
            if v_u_376 then
                v_u_376 = v_u_376:FindFirstChild("Handle")
            end
            local v377
            if v_u_376 then
                v377 = v_u_376:FindFirstChild("Muzzle")
            else
                v377 = v_u_376
            end
            if v_u_376 == nil or v377 == nil then
                return
            end
            v_u_361[v372] = v_u_376
            local v378 = v_u_357[v_u_376]
            if v378 == nil and v_u_9.Has(v_u_359[v371]) then
                v378 = v_u_9.Attach(v_u_359[v371], v_u_376, v377.CFrame, 1)
                v_u_357[v_u_376] = v378
                v_u_376.Destroying:Once(function()
                    -- upvalues: (ref) v_u_357, (copy) v_u_376, (ref) v_u_358
                    v_u_357[v_u_376] = nil
                    local v379 = v_u_358[v_u_376]
                    if v379 then
                        v379:Stop(0.1)
                        v_u_358[v_u_376] = nil
                    end
                end)
            end
            if v378 then
                v378:SetEnabled(p362 == v_u_25.ConeOn)
            end
            local v380 = v_u_358[v_u_376]
            if p362 == v_u_25.ConeOn and v380 == nil then
                v_u_358[v_u_376] = v_u_22.Loop(v_u_360[v371], v377)
                return
            end
            if p362 == v_u_25.ConeOff and v380 then
                v380:Stop(0.12)
                v_u_358[v_u_376] = nil
                return
            end
        elseif p362 == v_u_25.OrbFired then
            if not v368 then
                v_u_158(v369, p365, p366)
                v_u_22.Play("Void.Fire", p365)
                if v370 then
                    v_u_28.Fired:Fire(v370, "VoidPistol")
                    return
                end
            end
        else
            if p362 == v_u_25.OrbOpen then
                v_u_151(v369)
                v_u_168(p365, p367)
                return
            end
            if p362 == v_u_25.OrbSwallow then
                v_u_196(p365, p366, p367 == 1)
                return
            end
            if p362 == v_u_25.OrbImplode then
                v_u_221(p365)
                v_u_9.Play("VoidImplode", CFrame.new(p365))
                v_u_22.Play("Void.Implode", p365)
                v_u_24.At(p365, 0.7, 45, 0.35)
                return
            end
            if p362 == v_u_25.RocketFired then
                local v381 = v_u_7.ArsenalNameById[p367] or "M72LAW"
                if not v368 then
                    local v382 = v_u_26[v381]
                    v_u_11.Launch(p363, p364, p365, p366.Unit, v382.Speed, v382.Gravity, nil)
                    v_u_22.Play(v381 .. ".Fire", p365)
                    v_u_9.Play("Backblast", CFrame.lookAt(p365 - p366.Unit * 2.5, p365 - p366.Unit * 5))
                    if v370 then
                        v_u_28.Fired:Fire(v370, v381)
                        return
                    end
                end
            else
                if p362 == v_u_25.RocketBoom then
                    v_u_11.Boom(p363, p364, p365)
                    return
                end
                if p362 == v_u_25.Flechette then
                    v_u_9.Play("FlechetteBlast", CFrame.lookAt(p365, p365 + p366))
                    if not v368 then
                        v_u_22.Play("RecoillessRifle.Fire", p365)
                        if v370 then
                            v_u_28.Fired:Fire(v370, "RecoillessRifle")
                            return
                        end
                    end
                else
                    if p362 == v_u_25.ThumperPlaced then
                        v_u_22.Play("Thumper.Plant", p365)
                        return
                    end
                    if p362 == v_u_25.ThumperPulse then
                        local v383 = workspace:FindFirstChild("Deployables")
                        if v383 then
                            for _, v384 in v383:GetChildren() do
                                if not v384:IsA("Model") or (v384:GetPivot().Position - p365).Magnitude >= 2 then
                                    continue
                                end
                                local v385 = v384:GetAttribute("HammerLift") or 0.7
                                for _, v386 in { "Hammer", "Piston" } do
                                    local v387 = v384:FindFirstChild(v386)
                                    if not v387 then
                                        continue
                                    end
                                    local v388 = v387:GetAttribute("Rest")
                                    if v388 == nil then
                                        v388 = v387.CFrame
                                        v387:SetAttribute("Rest", v388)
                                    end
                                    v387.CFrame = v388
                                    game:GetService("TweenService"):Create(v387, TweenInfo.new(v_u_26.Thumper.PulseEvery * 0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0.1), {
                                        ["CFrame"] = v388 + Vector3.new(0, v385, 0)
                                    }):Play()
                                end
                            end
                        end
                        v_u_9.Play("ThumperPulse", CFrame.lookAt(p365, p365 + Vector3.new(0, 1, 0)))
                        v_u_24.At(p365, 1.1, 55, 0.4, 9)
                        v_u_22.Play("Thumper.Pound", p365)
                        v_u_28.ThumperPulsed:Fire(p365)
                        return
                    end
                    if p362 == v_u_25.ThumperGone then
                        v_u_22.Play("Thumper.Stop", p365)
                        return
                    end
                    if p362 == v_u_25.OrbitalWarm then
                        v_u_9.Play("OrbitalMarker", CFrame.lookAt(p365, p365 + Vector3.new(0, 1, 0)))
                        v_u_22.Play("Orbital.Lock", p365)
                        v_u_243 = p365
                        v_u_244 = os.clock() + v_u_26.OrbitalLaser.Warmup + 0.1
                        return
                    end
                    if p362 == v_u_25.OrbitalBeam then
                        v_u_238[p363] = p365
                        local v389 = v_u_264
                        if v_u_239 == nil or (v_u_238[v_u_239] == nil or v_u_238[v_u_27.UserId] and v_u_239 ~= v_u_27.UserId) then
                            local v390
                            if v_u_238[v_u_27.UserId] then
                                v390 = v_u_27.UserId
                            else
                                v390 = next(v_u_238)
                            end
                            v_u_239 = v390
                        end
                        local v391
                        if v_u_239 then
                            v391 = v_u_238[v_u_239]
                        else
                            v391 = nil
                        end
                        v389(v391)
                        v_u_22.Play("Orbital.Fire", p365)
                        return
                    end
                    if p362 == v_u_25.OrbitalMove then
                        v_u_238[p363] = p365
                        if v_u_239 == p363 then
                            v_u_264(p365)
                            return
                        end
                    else
                        if p362 == v_u_25.OrbitalEnd then
                            v_u_238[p363] = nil
                            local v392 = v_u_264
                            if v_u_239 == nil or (v_u_238[v_u_239] == nil or v_u_238[v_u_27.UserId] and v_u_239 ~= v_u_27.UserId) then
                                local v393
                                if v_u_238[v_u_27.UserId] then
                                    v393 = v_u_27.UserId
                                else
                                    v393 = next(v_u_238)
                                end
                                v_u_239 = v393
                            end
                            local v394
                            if v_u_239 then
                                v394 = v_u_238[v_u_239]
                            else
                                v394 = nil
                            end
                            v392(v394)
                            return
                        end
                        if p362 == v_u_25.GrappleFired then
                            local v395 = v_u_356(p363)
                            v395.A1.WorldPosition = p366
                            v395.Until = os.clock() + (p367 > 0 and 1.4 or 0.35)
                            v395.Beam.Enabled = true
                            v395.User = p363
                            if not v368 then
                                v_u_22.Play("Grapple.Fire", p365)
                                return
                            end
                        else
                            if p362 == v_u_25.Deployed then
                                v_u_22.Play(p367 > 0 and "M2.Deploy" or "M2.Pickup", p365)
                                return
                            end
                            if p362 == v_u_25.Thrown then
                                if not v368 and v370 then
                                    local v396 = v_u_7.ArsenalNameById[p367]
                                    if v396 then
                                        v_u_28.Fired:Fire(v370, v396)
                                    end
                                    v_u_22.Play(v_u_22.Has("Gadget.Throw") and "Gadget.Throw" or "Machete.Swing", p365, 0.6)
                                    return
                                end
                            elseif p362 == v_u_25.HealDart and not v368 then
                                if v370 then
                                    v_u_28.Fired:Fire(v370, "HealPistol")
                                end
                                if p367 > 0 then
                                    v370 = v_u_137(p366)
                                end
                                if p367 > 0 then
                                    v_u_22.Play(v_u_22.Has("Heal.Fire") and "Heal.Fire" or "Grapple.Fire", p365, 0.6)
                                    v_u_130(p365, p366, v370)
                                    return
                                end
                                v_u_121(v370, p366, p365)
                            end
                        end
                    end
                end
            end
        end
    end
end
v_u_28.ThumperPulsed = v5.new()
local function v_u_438(p398) -- name: step
    -- upvalues: (copy) v_u_278, (copy) v_u_103, (copy) v_u_105, (copy) v_u_121, (copy) v_u_104, (copy) v_u_141, (copy) v_u_26, (copy) v_u_159, (copy) v_u_215, (copy) v_u_281, (copy) v_u_27, (copy) v_u_28, (copy) v_u_1, (ref) v_u_279, (ref) v_u_280, (copy) v_u_346
    v_u_278(p398)
    for _, v399 in v_u_103 do
        if not v399.Busy then
            continue
        end
        v399.T = v399.T + p398 * v_u_105.DartSpeed
        local v400 = v399.To
        if v399.Target and v399.Target.Character then
            local v401 = v399.Target.Character:FindFirstChild("HumanoidRootPart")
            if v401 then
                v400 = v401.Position
            end
        end
        if v399.T >= v399.Len or v399.Len < 0.5 then
            v399.Busy = false
            v399.Part.Transparency = 1
            v399.Part.CFrame = CFrame.new(0, -400, 0)
            v_u_121(v399.Target, v400, v399.From)
        else
            local v402 = v399.From
            local v403 = v399.T
            local v404 = v399.Len
            local v405 = v402:Lerp(v400, v403 / math.max(v404, 0.001))
            v399.Part.CFrame = CFrame.lookAt(v405, v400)
        end
    end
    local v406 = os.clock()
    for _, v407 in v_u_104 do
        if not v407.Busy then
            continue
        end
        local v408 = v407.Target
        if v408 then
            v408 = v407.Target.Character
        end
        if v408 then
            v408 = v408:FindFirstChild("HumanoidRootPart")
        end
        if v408 == nil or v407.Until < v406 then
            v407.Busy = false
            v407.Target = nil
            v407.Looper:SetEnabled(false)
            v407.Part.CFrame = CFrame.new(0, -400, 0)
        else
            v407.Part.CFrame = v408.CFrame
        end
    end
    for _, v409 in v_u_141 do
        if not v409.Busy then
            continue
        end
        v409.Age = v409.Age + p398
        if v409.Age > v_u_26.VoidPistol.MaxLifetime + 1 then
            v409.Busy = false
            v409.Part.Transparency = 1
            if not v409.Looper then
                continue
            end
            v409.Looper:SetEnabled(false)
        else
            v409.Pos = v409.Pos + v409.Vel * p398
            local v410 = v409.Part
            local v411
            if v409.Vel.Magnitude > 0.001 then
                v411 = CFrame.lookAt(v409.Pos, v409.Pos + v409.Vel)
            else
                v411 = CFrame.new(v409.Pos)
            end
            v410.CFrame = v411
        end
    end
    local v412 = os.clock()
    for _, v413 in v_u_159 do
        if not v413.Busy then
            continue
        end
        local v414 = v413.Until - v412
        local v415 = math.max(0, v414)
        local v416 = v412 * 14
        local v417 = math.sin(v416) * 0.15 + 2.2 + (1 - v415 / v_u_26.VoidPistol.PullTime) * 0.8
        local v418 = 1 - (v412 - v413.Pulse) / 0.15
        local v419 = v417 + math.max(0, v418) * 0.5
        v413.Core.Size = Vector3.new(v419, v419, v419)
        if v415 > -1 then
            continue
        end
        v413.Busy = false
        v413.Core.Transparency = 1
        if not v413.Looper then
            continue
        end
        v413.Looper:SetEnabled(false)
    end
    v_u_215(v412)
    for v420, v421 in v_u_281 do
        if v421.Until < v412 then
            v421.Beam.Enabled = false
        else
            if not v421.Beam.Enabled then
                continue
            end
            local v422
            if v420 == v_u_27.UserId and v_u_28.GrappleMuzzle then
                v422 = v_u_28.GrappleMuzzle()
            else
                v422 = nil
            end
            if v422 == nil then
                v422 = v_u_1:GetPlayerByUserId(v420)
                if v422 then
                    v422 = v422.Character
                end
                if v422 then
                    v422 = v422:FindFirstChild("GrapplePistol")
                end
                if v422 then
                    v422 = v422:FindFirstChild("Handle")
                end
                if v422 then
                    v422 = v422:FindFirstChild("Muzzle")
                end
                if v422 then
                    v422 = v422.WorldPosition
                end
            end
            if not v422 then
                continue
            end
            v421.A0.WorldPosition = v422
        end
    end
    local v423 = v_u_279
    if v423 then
        local v424 = v_u_27.Character
        local v425
        if v424 then
            v425 = v424:FindFirstChild("HumanoidRootPart")
        else
            v425 = v424
        end
        local v426
        if v424 then
            v426 = v424:FindFirstChildOfClass("Humanoid")
        else
            v426 = v424
        end
        if v425 == nil or (v426 == nil or (v426.Health <= 0 or (v424:GetAttribute("WormBallCaught") or v424:GetAttribute("WormSnakeSqueezed")))) then
            v_u_279 = nil
            v_u_280 = nil
        else
            local v427 = v423.Point - v425.Position
            local v428 = v427.Magnitude < (v423.Ledge and 4 or 3)
            if v428 or v423.Until < v412 then
                v_u_279 = nil
                if v423.Ledge and v423.Inward then
                    v_u_346(v425, v426, v423.Ledge, v423.Inward)
                elseif v428 then
                    v425.AssemblyLinearVelocity = Vector3.new(0, 18, 0)
                end
            else
                v426:ChangeState(Enum.HumanoidStateType.Freefall)
                v425.AssemblyLinearVelocity = v427.Unit * v_u_26.GrapplePistol.PullSpeed
            end
        end
    end
    local v429 = v_u_280
    if v429 then
        local v430 = v_u_27.Character
        local v431
        if v430 then
            v431 = v430:FindFirstChild("HumanoidRootPart")
        else
            v431 = v430
        end
        local v432
        if v430 then
            v432 = v430:FindFirstChildOfClass("Humanoid")
        else
            v432 = v430
        end
        if v431 == nil or (v432 == nil or (v429.Until < v412 or v429.Grace < v412 and v432.FloorMaterial ~= Enum.Material.Air)) or (v432.Health <= 0 or (v430:GetAttribute("WormBallCaught") or v430:GetAttribute("WormSnakeSqueezed"))) then
            v_u_280 = nil
            return
        end
        local v433 = v431.AssemblyLinearVelocity
        local v434 = v433.X
        local v435 = v433.Z
        if Vector3.new(v434, 0, v435):Dot(v429.Inward) < v429.Speed then
            local v436 = v429.Inward * v429.Speed
            local v437 = v433.Y
            v431.AssemblyLinearVelocity = v436 + Vector3.new(0, v437, 0)
        end
    end
end
function v_u_28.Init() -- name: Init
    -- upvalues: (copy) v_u_1, (copy) v_u_361, (copy) v_u_281, (copy) v_u_347, (copy) v_u_238, (copy) v_u_264, (ref) v_u_239, (copy) v_u_27, (ref) v_u_34, (ref) v_u_282, (ref) v_u_232, (copy) v_u_9, (ref) v_u_233, (ref) v_u_235, (ref) v_u_236, (ref) v_u_234, (ref) v_u_237, (copy) v_u_148, (copy) v_u_141, (copy) v_u_112, (copy) v_u_103, (copy) v_u_107, (copy) v_u_10, (copy) v_u_178, (copy) v_u_4, (ref) v_u_170, (copy) v_u_168, (copy) v_u_159, (copy) v_u_8, (copy) v_u_7, (copy) v_u_33, (copy) v_u_29, (copy) v_u_26, (copy) v_u_28, (copy) v_u_12, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15, (copy) v_u_16, (copy) v_u_17, (copy) v_u_19, (copy) v_u_18, (copy) v_u_20, (copy) v_u_21, (copy) v_u_397, (copy) v_u_3, (copy) v_u_438
    v_u_1.PlayerRemoving:Connect(function(p439)
        -- upvalues: (ref) v_u_361, (ref) v_u_281, (ref) v_u_347, (ref) v_u_238, (ref) v_u_264, (ref) v_u_239, (ref) v_u_27
        for v440 in v_u_361 do
            if string.find(v440, p439.UserId .. ":", 1, true) ~= 1 then
                continue
            end
            v_u_361[v440] = nil
        end
        local v441 = v_u_281[p439.UserId]
        if v441 then
            v441.Beam.Enabled = false
            v_u_281[p439.UserId] = nil
            local v442 = v_u_347
            table.insert(v442, v441)
        end
        if v_u_238[p439.UserId] then
            v_u_238[p439.UserId] = nil
            local v443 = v_u_264
            if v_u_239 == nil or (v_u_238[v_u_239] == nil or v_u_238[v_u_27.UserId] and v_u_239 ~= v_u_27.UserId) then
                local v444
                if v_u_238[v_u_27.UserId] then
                    v444 = v_u_27.UserId
                else
                    v444 = next(v_u_238)
                end
                v_u_239 = v444
            end
            local v445
            if v_u_239 then
                v445 = v_u_238[v_u_239]
            else
                v445 = nil
            end
            v443(v445)
        end
    end)
    v_u_34 = Instance.new("Folder")
    v_u_34.Name = "ArsenalFX"
    v_u_34.Parent = workspace
    v_u_282 = Instance.new("Part")
    v_u_282.Name = "GrappleLines"
    v_u_282.Transparency = 1
    local v446 = v_u_282
    local v447 = v_u_282
    local v448 = v_u_282
    v_u_282.Anchored = true
    v446.CanCollide = false
    v447.CanQuery = false
    v448.CanTouch = false
    v_u_282.CFrame = CFrame.new()
    v_u_282.Parent = v_u_34
    v_u_232 = v_u_9.Beams("OrbitalColumn")
    v_u_233 = v_u_9.Beams("OrbitalPilot")
    local v449 = Instance.new("Part")
    v449.Name = "OrbitalFoot"
    v449.Transparency = 1
    v449.Size = Vector3.new(0.2, 0.2, 0.2)
    v449.Anchored = true
    v449.CanCollide = false
    v449.CanQuery = false
    v449.CanTouch = false
    v449.CFrame = CFrame.new(0, -400, 0)
    local v450 = Instance.new("PointLight")
    v450.Color = Color3.fromRGB(255, 170, 90)
    v450.Shadows = false
    v450.Enabled = false
    v450.Parent = v449
    v449.Parent = v_u_34
    v_u_235 = v449
    v_u_236 = v450
    v_u_234 = v_u_9.Attach("OrbitalImpact", v449)
    local v451 = Instance.new("ColorCorrectionEffect")
    v451.Name = "OrbitalFlash"
    v451.Parent = game:GetService("Lighting")
    v_u_237 = v451
    v_u_148("pre" .. 1)
    v_u_148("pre" .. 2)
    v_u_148("pre" .. 3)
    for _, v452 in v_u_141 do
        v452.Busy = false
    end
    v_u_112()
    v_u_112()
    for _ = 1, 2 do
        local v453 = v_u_103
        local v454 = {
            ["Part"] = nil,
            ["From"] = Vector3.new(0, 0, 0),
            ["To"] = Vector3.new(0, 0, 0),
            ["T"] = 0,
            ["Len"] = 0,
            ["Busy"] = false,
            ["Target"] = nil,
            ["Part"] = v_u_107()
        }
        table.insert(v453, v454)
    end
    v_u_10.Add(function()
        -- upvalues: (ref) v_u_178
        v_u_178()
    end, v_u_4.PreferredInput == Enum.PreferredInput.Touch and 50 or 200)
    v_u_10.Add(function()
        -- upvalues: (ref) v_u_170, (ref) v_u_34
        if v_u_170 then
            v_u_170.Parent = v_u_34
        end
    end)
    v_u_168(Vector3.new(0, -400, 0), 0)
    for _, v455 in v_u_159 do
        v455.Busy = false
        v455.Core.Transparency = 1
        if not v455.Looper then
            continue
        end
        v455.Looper:SetEnabled(false)
    end
    v_u_8.Ammo.OnClientEvent:Connect(function(p456, p457, p458, p459, p460)
        -- upvalues: (ref) v_u_7, (ref) v_u_33, (ref) v_u_29, (ref) v_u_26, (ref) v_u_28
        local v461 = v_u_7.ArsenalNameById[p456]
        if v461 == nil then
            return
        else
            local v462 = v_u_33[v461]
            if v462 == nil or p460 == v462 then
                local v463 = v_u_29[v461]
                if not p458 then
                    v463.Token = v463.Token + 1
                end
                local v464 = v_u_26[v461]
                if v464.Recharge then
                    local v465
                    if v464.RechargeWhenEmpty then
                        v465 = p457 < 1
                    else
                        v465 = p457 < v464.MaxAmmo
                    end
                    local v466
                    if v465 then
                        if v463.RechargeAt == (1 / 0) then
                            v466 = os.clock() + v464.Recharge
                        else
                            v466 = v463.RechargeAt
                        end
                    else
                        v466 = (1 / 0)
                    end
                    v463.RechargeAt = v466
                end
                if (v461 == "CryoCannon" or (v461 == "SaltThrower" or (v461 == "LeafBlower" or v461 == "TarSprayer"))) and not (p458 or v463.Reloading) then
                    local v467 = v463.Ammo - p457
                    if math.abs(v467) < 8 and p457 > 0 then
                        return
                    end
                end
                local v468 = v_u_29[v461]
                v468.Ammo = p457
                v468.Reloading = p458
                if p459 then
                    v468.Aux = p459
                end
                v_u_28.Changed:Fire(v461, p457, p458, v468.Aux)
            end
        end
    end)
    v_u_8.Charged.OnClientEvent:Connect(function(p469, p470)
        -- upvalues: (ref) v_u_7, (ref) v_u_29
        local v471 = v_u_7.ArsenalNameById[p469]
        if v471 then
            v471 = v_u_29[v471]
        end
        if v471 and v471.RechargeAt ~= (1 / 0) then
            v471.RechargeAt = os.clock() + p470
        end
    end)
    v_u_12.Fired = v_u_28.Fired
    v_u_12.Init()
    v_u_13.Fired = v_u_28.Fired
    v_u_13.Init(v_u_34)
    v_u_14.Fired = v_u_28.Fired
    v_u_14.Init(v_u_34)
    v_u_15.Fired = v_u_28.Fired
    v_u_15.Init(v_u_34)
    v_u_16.Init()
    v_u_17.Fired = v_u_28.Fired
    v_u_17.Init(v_u_34)
    v_u_19.Init(v_u_28)
    v_u_18.Fired = v_u_28.Fired
    v_u_18.Init(v_u_34)
    v_u_20.Fired = v_u_28.Fired
    v_u_20.Init(v_u_34)
    v_u_21.Fired = v_u_28.Fired
    v_u_21.Init(v_u_34)
    v_u_8.Fx.OnClientEvent:Connect(v_u_397)
    v_u_3.RenderStepped:Connect(v_u_438)
    v_u_3.Heartbeat:Connect(function(p472)
        -- upvalues: (ref) v_u_29, (ref) v_u_26, (ref) v_u_28
        local v473 = os.clock()
        for v474, v475 in v_u_29 do
            local v476 = v_u_26[v474]
            if v476.RefillRate and (v475.Ammo < v476.MaxAmmo and v473 - v475.LastSent > v476.RefillDelay) then
                local v477 = v476.MaxAmmo
                local v478 = v475.Ammo + v476.RefillRate * p472
                local v479 = math.min(v477, v478)
                local v480 = v_u_29[v474]
                v480.Ammo = v479
                v480.Reloading = false
                v_u_28.Changed:Fire(v474, v479, false, v480.Aux)
            end
            if not v476.Recharge or v475.RechargeAt > v473 then
                continue
            end
            local v481
            if v476.RefillAll then
                v481 = v476.MaxAmmo
            else
                local v482 = v475.Ammo + 1
                local v483 = v476.MaxAmmo
                v481 = math.min(v482, v483)
            end
            v475.RechargeAt = v481 >= v476.MaxAmmo and (1 / 0) or v473 + v476.Recharge
            local v484 = v_u_29[v474]
            v484.Ammo = v481
            v484.Reloading = false
            v_u_28.Changed:Fire(v474, v481, false, v484.Aux)
        end
    end)
end
return v_u_28
