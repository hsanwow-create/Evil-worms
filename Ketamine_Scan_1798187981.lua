local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("Debris")
local v_u_4 = game:GetService("Players")
require(script.Parent.ToolTypes)
local v5 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_6 = require(v5:WaitForChild("CombatController"))
local v_u_7 = require(v5:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_8 = require(v5:WaitForChild("VFX"))
local v_u_9 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_10 = require(v5:WaitForChild("Shared"):WaitForChild("Pellets"))
local v_u_11 = require(v5:WaitForChild("Shared"):WaitForChild("PlayBounds"))
local v_u_12 = require(v5:WaitForChild("PrismFx"))
local v_u_91 = {
    ["NewAnimator"] = function() -- name: NewAnimator
        -- upvalues: (copy) v_u_2
        local v_u_13 = {}
        return {
            ["Play"] = function(_, p_u_14, p_u_15, p_u_16) -- name: Play
                -- upvalues: (copy) v_u_13, (ref) v_u_2
                local v17 = v_u_13[p_u_14]
                if v17 then
                    v17:Disconnect()
                end
                local v_u_18 = os.clock()
                local v_u_19 = nil
                v_u_19 = v_u_2.RenderStepped:Connect(function()
                    -- upvalues: (copy) p_u_15, (copy) v_u_18, (copy) p_u_16, (ref) v_u_19, (ref) v_u_13, (copy) p_u_14
                    local v20
                    if p_u_15 > 0 then
                        local v21 = (os.clock() - v_u_18) / p_u_15
                        v20 = math.clamp(v21, 0, 1)
                    else
                        v20 = 1
                    end
                    p_u_16(v20)
                    if v20 >= 1 then
                        v_u_19:Disconnect()
                        if v_u_13[p_u_14] == v_u_19 then
                            v_u_13[p_u_14] = nil
                        end
                    end
                end)
                v_u_13[p_u_14] = v_u_19
                p_u_16(0)
            end,
            ["Stop"] = function(_, p22) -- name: Stop
                -- upvalues: (copy) v_u_13
                if p22 then
                    local v23 = v_u_13[p22]
                    if v23 then
                        v23:Disconnect()
                    end
                    v_u_13[p22] = nil
                else
                    for _, v24 in v_u_13 do
                        v24:Disconnect()
                    end
                    local v25 = v_u_13
                    table.clear(v25)
                end
            end
        }
    end,
    ["SetJoint"] = function(p26, p27, p28, p29) -- name: SetJoint
        local v30 = p26.GetPart(p27)
        local v31
        if v30 then
            v31 = v30:FindFirstChild(p28)
        else
            v31 = v30
        end
        if v30 == nil or (v31 == nil or not v31:IsA("Weld")) then
            return nil
        end
        local v32 = v31:GetAttribute("RestC0")
        if v32 == nil then
            v32 = v31.C0
            v31:SetAttribute("RestC0", v32)
        end
        v31.C0 = p29 * v32
        return v30
    end,
    ["SetJointLocal"] = function(p33, p34, p35, p36) -- name: SetJointLocal
        local v37 = p33.GetPart(p34)
        local v38
        if v37 then
            v38 = v37:FindFirstChild(p35)
        else
            v38 = v37
        end
        if v37 == nil or (v38 == nil or not v38:IsA("Weld")) then
            return nil
        end
        local v39 = v38:GetAttribute("RestC0")
        if v39 == nil then
            v39 = v38.C0
            v38:SetAttribute("RestC0", v39)
        end
        v38.C0 = v39 * p36
        return v37
    end,
    ["BlendJoint"] = function(p40, p41, p42, p43, p44, p45, p46, p47) -- name: BlendJoint
        local v48 = p42.GetPart(p43)
        local v_u_49
        if v48 then
            v_u_49 = v48:FindFirstChild(p44)
        else
            v_u_49 = v48
        end
        if v48 ~= nil and (v_u_49 ~= nil and v_u_49:IsA("Weld")) then
            local v50 = v_u_49:GetAttribute("RestC0")
            if v50 == nil then
                v50 = v_u_49.C0
                v_u_49:SetAttribute("RestC0", v50)
            end
            local v_u_51 = v_u_49.C0
            local v_u_52 = p45 * v50
            local v_u_54 = p47 or function(p53)
                return 1 - (1 - p53) * (1 - p53)
            end
            p40:Play(p41, p46, function(p55)
                -- upvalues: (copy) v_u_49, (copy) v_u_51, (copy) v_u_52, (copy) v_u_54
                v_u_49.C0 = v_u_51:Lerp(v_u_52, v_u_54(p55))
            end)
        end
    end,
    ["AfterDraw"] = function(p_u_56, p_u_57, p_u_58, p_u_59) -- name: AfterDraw
        -- upvalues: (copy) v_u_2
        task.spawn(function()
            -- upvalues: (copy) p_u_56, (copy) p_u_58, (ref) v_u_2, (copy) p_u_57, (copy) p_u_59
            local v60 = os.clock()
            while not p_u_56.IsDrawn() and os.clock() - v60 < 1.5 do
                if not p_u_58() then
                    return
                end
                v_u_2.RenderStepped:Wait()
            end
            task.wait(p_u_57)
            if p_u_58() then
                p_u_59()
            end
        end)
    end,
    ["CopyScale"] = function(p61) -- name: CopyScale
        local v62 = p61.GetPart("Handle")
        return not v62 and 1 or v62.Size.X / 0.2
    end,
    ["EffectScale"] = function(p63) -- name: EffectScale
        -- upvalues: (copy) v_u_91
        return not p63.IsFirstPerson() and 1 or v_u_91.CopyScale(p63)
    end,
    ["SetShown"] = function(p64, p65) -- name: SetShown
        p64.Transparency = p65 and 0 or 1
        for _, v66 in p64:GetChildren() do
            if not v66:IsA("BasePart") then
                continue
            end
            v66.Transparency = p64.Transparency
        end
    end,
    ["Spare"] = function(p67, p68, p69, p70) -- name: Spare
        -- upvalues: (copy) v_u_91
        local v71 = p67.GetPart(p68)
        local v72
        if v71 then
            v72 = v71:FindFirstChild(p69)
        else
            v72 = v71
        end
        if v71 == nil or (v72 == nil or not v72:IsA("Weld")) then
            return nil
        end
        local v73 = v72:GetAttribute("RestC0") or v72.C0
        local v74 = v71.Parent
        if v74 then
            v74 = v71.Parent:FindFirstChild(p70)
        end
        if v74 then
            v74:Destroy()
        end
        local v75 = v71:Clone()
        v75.Name = p70
        v_u_91.SetShown(v75, true)
        local v76 = v75:FindFirstChild(p69)
        v76.Part0 = v72.Part0
        v76.Part1 = v75
        v76.C0 = v73
        v76:SetAttribute("RestC0", v73)
        v75.Parent = v71.Parent
        return v75
    end,
    ["About"] = function(p77, p78) -- name: About
        return CFrame.new(p77) * p78 * CFrame.new(-p77)
    end,
    ["DropCopy"] = function(p79, p80, p81, p82) -- name: DropCopy
        -- upvalues: (copy) v_u_6, (copy) v_u_3
        if p79.LocalTransparencyModifier < 1 then
            local v83 = p79:Clone()
            for _, v84 in v83:GetChildren() do
                if v84:IsA("BasePart") then
                    continue
                end
                v84:Destroy()
            end
            v83.Anchored = false
            v83.CanCollide = false
            v83.AssemblyLinearVelocity = p80
            v83.AssemblyAngularVelocity = p81
            v83.Parent = v_u_6.GetEffectsFolder()
            v_u_3:AddItem(v83, p82 or 1.5)
        end
    end,
    ["MuzzleFlash"] = function(p85, p86, p87, p88) -- name: MuzzleFlash
        -- upvalues: (copy) v_u_91, (copy) v_u_8
        local v89 = p85.GetAttachment(p88 or "Muzzle")
        if v89 ~= nil then
            local v90 = not p85.IsFirstPerson() and 1 or v_u_91.CopyScale(p85) * 0.5
            v_u_8.Play(p87 or "Muzzle", v89, {
                ["Scale"] = v90 * (p86 or 1),
                ["Parent"] = p85.GetEffectPart("Handle")
            })
        end
    end
}
local v_u_92 = Random.new()
local v_u_93 = {}
local v_u_94 = {}
local v_u_95 = {}
local function v_u_110(p96) -- name: currentBloom
    -- upvalues: (copy) v_u_7, (copy) v_u_93, (copy) v_u_94, (copy) v_u_95
    local v97 = v_u_7.Guns[p96]
    local v98 = v_u_93[p96]
    if v97 == nil or v98 == nil then
        return 0
    end
    local v99 = os.clock()
    local v100 = v_u_94[p96] or v99
    local v101 = v_u_95[p96] or 0
    local v102 = v97.FireInterval * 1.6
    local v103 = v101 + math.max(v102, 0.15)
    local v104 = math.max(v100, v103)
    if v104 < v99 then
        local v105 = v98 - (v97.BloomRecovery or 0) * (v99 - v104)
        v98 = math.max(0, v105)
    end
    local v106 = v_u_93
    local v107 = v_u_94
    local v108 = v_u_94[p96] or v99
    local v109 = math.max(v99, v108)
    v106[p96] = v98
    v107[p96] = v109
    return v98
end
function v_u_91.GetSpread(p111, p112) -- name: GetSpread
    -- upvalues: (copy) v_u_7, (copy) v_u_110
    local v113 = v_u_7.Guns[p111]
    return v113 == nil and 0 or (v113.Spread + v_u_110(p111)) * (p112 and 0.5 or 1)
end
local function v_u_121(p114, p115) -- name: spread
    -- upvalues: (copy) v_u_92
    if p115 <= 0 then
        return p114
    end
    local v116 = CFrame.lookAt(Vector3.new(0, 0, 0), p114)
    local v117 = math.rad(p115)
    local v118 = v_u_92:NextNumber()
    local v119 = v117 * math.sqrt(v118)
    local v120 = v_u_92:NextNumber() * 3.141592653589793 * 2
    return (v116 * CFrame.Angles(math.sin(v120) * v119, math.cos(v120) * v119, 0)).LookVector
end
function v_u_91.PredictRay(p122, p123, p124, p125, p126) -- name: PredictRay
    -- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_9, (copy) v_u_8
    local v127 = v_u_7.Guns[p122]
    local v128 = not p125 and (1 / 0) or (p125 - p123).Magnitude
    local v129 = v128 + 0.5
    local v130 = v127.Range
    local v131 = math.min(v129, v130)
    local v132 = v127.Pierce or 1
    local v133 = v131
    local v134 = p123
    local v135 = nil
    for _ = 1, math.min(v132, 6) do
        local _, v136 = v_u_6.RaycastWorms(p123, p124, v131, v127.HitRadiusScale)
        if v136 == nil then
            break
        end
        v_u_6.HitEffect(v136, p124)
        v_u_9.Play("Worm.Hit", v136)
        local v137 = (v136 - p123).Magnitude + 1.2
        p123 = p123 + p124 * v137
        v131 = v131 - v137
        if v131 <= 0 then
            v135 = v136
            break
        end
        v135 = v136
    end
    if v135 and (v127.Pierce or 1) <= 1 then
        return v135
    end
    if v128 > v127.Range then
        return v134 + p124 * v133
    end
    local v138 = v134 + p124 * v128
    v_u_8.Play("GroundHit", CFrame.lookAt(v138, v138 + (p126 or -p124)))
    v_u_9.Play("Bullet.Miss", v138)
    return v138
end
local v_u_139 = RaycastParams.new()
v_u_139.FilterType = Enum.RaycastFilterType.Exclude
v_u_139.IgnoreWater = true
function v_u_91.WorldParams(p140) -- name: WorldParams
    -- upvalues: (copy) v_u_4, (copy) v_u_11, (copy) v_u_139
    local v141 = { workspace.CurrentCamera }
    local v142 = p140.Tool.Parent
    if v142 then
        table.insert(v141, v142)
    end
    for _, v143 in v_u_4:GetPlayers() do
        if not v143.Character or v143.Character == v142 then
            continue
        end
        local v144 = v143.Character
        table.insert(v141, v144)
    end
    local v145 = workspace:FindFirstChild("CombatFX")
    if v145 then
        table.insert(v141, v145)
    end
    local v146 = v_u_11.Border()
    if v146 then
        table.insert(v141, v146)
    end
    v_u_139.FilterDescendantsInstances = v141
    return v_u_139
end
local function v_u_170(p147, p_u_148, p149, p150, p151) -- name: throughPrism
    -- upvalues: (copy) v_u_12, (copy) v_u_91, (copy) v_u_7
    local v_u_152, v153, v154 = v_u_12.Cross(p149, p150, (p151 - p149).Magnitude)
    if v_u_152 == nil then
        return p151
    end
    local v_u_155 = v_u_91.WorldParams(p147)
    local v_u_156 = v_u_7.Guns[p_u_148].Range
    local function v164(p157) -- name: side
        -- upvalues: (copy) v_u_152, (copy) v_u_156, (copy) v_u_155, (ref) v_u_91, (copy) p_u_148
        local v158 = workspace:Raycast(v_u_152, p157 * v_u_156, v_u_155)
        local v159 = v_u_91.PredictRay
        local v160 = p_u_148
        local v161 = v_u_152
        local v162
        if v158 then
            v162 = v158.Position
        else
            v162 = nil
        end
        local v163
        if v158 then
            v163 = v158.Normal
        else
            v163 = nil
        end
        return v159(v160, v161, p157, v162, v163)
    end
    local v165 = v_u_12.Burst
    local v166 = workspace:Raycast(v_u_152, v153 * v_u_156, v_u_155)
    local v167 = v_u_91.PredictRay
    local v168
    if v166 then
        v168 = v166.Position
    else
        v168 = nil
    end
    local v169
    if v166 then
        v169 = v166.Normal
    else
        v169 = nil
    end
    v165(v_u_152, v167(p_u_148, v_u_152, v153, v168, v169), p151, v164(v154))
    return v_u_152
end
function v_u_91.FireBullet(p171, p172, p173, p174) -- name: FireBullet
    -- upvalues: (copy) v_u_7, (copy) v_u_121, (copy) v_u_91, (copy) v_u_92, (copy) v_u_6, (copy) v_u_93, (copy) v_u_110, (copy) v_u_95, (copy) v_u_10, (copy) v_u_170, (copy) v_u_8, (copy) v_u_9
    local v175 = v_u_7.Guns[p172]
    local v176 = p171.GetAimRay()
    local v177 = v176.Origin
    local v178 = v_u_121(v176.Direction.Unit, v_u_91.GetSpread(p172, p171.IsAiming()))
    local v179 = not v175.Pellets and 0 or v_u_92:NextInteger(1, 65535)
    if not v_u_6.TryShoot(v177, v178, p172, v179) then
        return false
    end
    local v180 = v_u_93
    local v181 = v_u_110(p172) + (v175.BloomPerShot or 0)
    local v182 = v175.BloomMax or 0
    v180[p172] = math.min(v181, v182)
    v_u_95[p172] = os.clock()
    local v183, v184 = p171.GetAimHit()
    local v185 = v_u_91.PredictRay(p172, v177, v178, v183, v184)
    local v186 = p171.GetEffectPart("Handle")
    local v187
    if v186 then
        v187 = v186:FindFirstChild("Muzzle")
    else
        v187 = v186
    end
    if v175.Pellets then
        local v188 = v_u_10.Directions(v178, v175.Pellets, v175.PelletSpread, v179)
        local v189 = v_u_91.WorldParams(p171)
        local v190 = 0
        for v191 = 2, #v188 do
            local v192 = workspace:Raycast(v177, v188[v191] * v175.Range, v189)
            local v193 = v_u_91.PredictRay
            local v194 = v188[v191]
            local v195
            if v192 then
                v195 = v192.Position
            else
                v195 = nil
            end
            local v196
            if v192 then
                v196 = v192.Normal
            else
                v196 = nil
            end
            local v197 = v193(p172, v177, v194, v195, v196)
            local v198
            if v190 < 2 then
                v198 = v_u_170(p171, p172, v177, v188[v191], v197)
                if v198 ~= v197 then
                    v190 = v190 + 1
                end
            else
                v198 = v197
            end
            if not (v187 and v187:IsA("Attachment")) then
                continue
            end
            local v199 = v186:FindFirstChild("Muzzle" .. v191)
            local v200 = v_u_8.Tracer
            if v199 then
                if not v199:IsA("Attachment") then
                    v199 = v187
                end
            else
                v199 = v187
            end
            v200(v199, v198)
        end
    end
    v_u_91.MuzzleFlash(p171, p173, p174 or (p172 == "Minigun" and "MuzzleMinigun" or nil))
    if v186 and v186:FindFirstChild("Muzzle2") then
        v_u_91.MuzzleFlash(p171, p173, p174, "Muzzle2")
    end
    if p172 ~= "Minigun" then
        v_u_9.Play(p172 .. ".Fire")
    end
    local v201 = v_u_6.GetAmmo(p172)
    if p172 ~= "Minigun" and v201 > 0 then
        local v202 = v_u_7.MagSize(game:GetService("Players").LocalPlayer, p172) * 0.2
        local v203 = math.floor(v202)
        if v201 <= math.max(2, v203) then
            v_u_9.Play("UI.LowAmmo")
        end
    end
    local v204 = p171.GetEffectPart("Handle")
    if v204 then
        v204 = v204:FindFirstChild("Muzzle")
    end
    if v204 and v204:IsA("Attachment") then
        v_u_8.Shot(p172, v204, (v_u_170(p171, p172, v177, v178, v185)))
    end
    v_u_6.ShotImpact(p172, v177, v185)
    return true
end
return v_u_91
