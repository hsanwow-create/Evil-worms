local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("LogService")
local v_u_5 = require(script.Parent:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v6 = {}
local v_u_7 = {
    ["Railgun"] = 2.6,
    ["Blowpipe"] = 0.15,
    ["SaltRing"] = 1.2,
    ["PowerBow"] = 1.15,
    ["VulcanCannon"] = 1.5
}
local v_u_8 = {
    ["Airstrike"] = "aimed (place the strike)",
    ["OrbitalLaser"] = "aimed (steer the beam)",
    ["Blueprint"] = "build mode",
    ["M2Browning"] = "deploy first",
    ["DoubleAmmo"] = "passive",
    ["SwarmShredder"] = "passive",
    ["SideDrone"] = "passive",
    ["HealPistol"] = "needs a teammate to heal"
}
local v_u_9 = {
    ["SaltRing"] = "barrier",
    ["RallyBanner"] = "buff",
    ["Prism"] = "only splits bullets",
    ["NecroStaff"] = "summons act later",
    ["TeslaPylon"] = "needs two pylons",
    ["EnergyShield"] = "dome hurts worms that push in",
    ["GrapplePistol"] = "a hook",
    ["Grenade"] = "timed fuse, small kill core"
}
local v_u_10 = {
    ["VoidPistol"] = 6.5
}
local v_u_11 = {
    ["StickyPistol"] = true
}
local v_u_12 = nil
local v_u_13 = nil
local v_u_14 = nil
local function v_u_20(p15) -- name: reachOf
    -- upvalues: (copy) v_u_5
    if p15 == "Flamethrower" then
        return v_u_5.Flamethrower.Range * 0.8
    end
    local v16 = v_u_5.Guns[p15]
    if v16 then
        local v17 = v16.Range or 25
        return math.min(v17, 25)
    end
    local v18 = v_u_5.Arsenal[p15]
    if v18 then
        if (v18.MaxAmmo or 0) <= 0 then
            return (v18.Reach or v18.Radius or 6) * 0.9
        end
        if v18.Range then
            local v19 = v18.Range * 0.8
            return math.min(v19, 30)
        end
    end
    return 30
end
local function v_u_23() -- name: hudCount
    -- upvalues: (copy) v_u_1
    local v21 = v_u_1.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local v22 = v21 and v21:FindFirstChild("HUD")
    if v22 then
        v22 = v21.HUD:FindFirstChild("AmmoPanel")
    end
    if v22 then
        v22 = v22:FindFirstChild("Count")
    end
    return not (v22 and v22:IsA("TextLabel")) and "-" or v22.Text
end
local v_u_24 = {
    ["running"] = false,
    ["done"] = false,
    ["at"] = 0,
    ["total"] = 0,
    ["rows"] = nil,
    ["report"] = "",
    ["rows"] = {}
}
local function v_u_75() -- name: buildReport
    -- upvalues: (copy) v_u_24, (copy) v_u_9
    local v25 = {}
    local v26 = {}
    local v27 = {}
    local v28 = {}
    for _, v29 in v_u_24.rows do
        local v30 = {}
        local v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45
        if v29.note then
            local v46 = v29.name .. " (" .. v29.note .. ")"
            table.insert(v25, v46)
            if #v29.errs > 0 then
                local v47 = #v29.errs .. " errors: " .. v29.errs[1]
                table.insert(v30, v47)
            end
            if not v29.note and (v29.dist == nil and v29.dmg ~= nil) then
                v31 = string.format
                v32 = v29.name
                v33 = v29.reach or 0
                table.insert(v28, v31("%s (no worm within %.0f)", v32, v33))
            end
            if #v30 > 0 then
                v34 = "!! " .. v29.name .. ": " .. table.concat(v30, "; ") .. " [hud " .. v29.hud .. "]"
                table.insert(v26, v34)
            else
                if v29.note then
                    continue
                end
                v35 = v29.name
                v36 = " "
                v37 = v29.before
                if v37 == nil then
                    v38 = "nil"
                elseif v37 == math.floor(v37) then
                    v38 = tostring(v37)
                else
                    v38 = string.format("%.2f", v37)
                end
                v39 = "->"
                v40 = v29.after
                if v40 == nil then
                    v41 = "nil"
                elseif v40 == math.floor(v40) then
                    v41 = tostring(v40)
                else
                    v41 = string.format("%.2f", v40)
                end
                v42 = "/"
                v43 = v29.server
                if v43 == nil then
                    v44 = "nil"
                elseif v43 == math.floor(v43) then
                    v44 = tostring(v43)
                else
                    v44 = string.format("%.2f", v43)
                end
                v45 = v35 .. v36 .. v38 .. v39 .. v41 .. v42 .. v44 .. (not v29.dmg and "" or string.format(" dmg %.0f", v29.dmg))
                table.insert(v27, v45)
            end
        else
            local v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58
            if v29.kind == "counted" or v29.kind == "metered" then
                if v29.before ~= nil and (v29.after ~= nil and v29.before == v29.after) then
                    local v59 = "did not fire ("
                    local v60 = v29.before
                    local v61
                    if v60 == nil then
                        v61 = "nil"
                    elseif v60 == math.floor(v60) then
                        v61 = tostring(v60)
                    else
                        v61 = string.format("%.2f", v60)
                    end
                    local v62 = " -> "
                    local v63 = v29.after
                    local v64
                    if v63 == nil then
                        v64 = "nil"
                    elseif v63 == math.floor(v63) then
                        v64 = tostring(v63)
                    else
                        v64 = string.format("%.2f", v63)
                    end
                    local v65 = v59 .. v61 .. v62 .. v64 .. ")"
                    table.insert(v30, v65)
                end
                local v66 = v29.kind == "metered" and 1 or 0
                if v29.after == nil or v29.server == nil then
                    if v29.after ~= nil and v29.server == nil then
                        table.insert(v30, "server has no value")
                    end
                    if v29.kind == "mana" and (v29.before ~= nil and (v29.after ~= nil and v29.after >= v29.before)) then
                        v48 = "did not cast (mana "
                        v49 = v29.before
                        if v49 == nil then
                            v50 = "nil"
                        elseif v49 == math.floor(v49) then
                            v50 = tostring(v49)
                        else
                            v50 = string.format("%.2f", v49)
                        end
                        v51 = " -> "
                        v52 = v29.after
                        if v52 == nil then
                            v53 = "nil"
                        elseif v52 == math.floor(v52) then
                            v53 = tostring(v52)
                        else
                            v53 = string.format("%.2f", v52)
                        end
                        v54 = v48 .. v50 .. v51 .. v53 .. ")"
                        table.insert(v30, v54)
                    end
                    if v29.dmg ~= nil and (v29.dmg <= 1 and (not v_u_9[v29.name] and v29.dist ~= nil)) then
                        v55 = string.format
                        v56 = v29.dist
                        v57 = v29.reach or 0
                        table.insert(v30, v55("no damage (worm %.0f studs away, reach %.0f)", v56, v57))
                    end
                    if #v29.errs > 0 then
                        v58 = #v29.errs .. " errors: " .. v29.errs[1]
                        table.insert(v30, v58)
                    end
                    goto l6
                end
                local v67 = v29.after - v29.server
                if math.abs(v67) <= v66 + 1e-6 then
                    if v29.after ~= nil and v29.server == nil then
                        table.insert(v30, "server has no value")
                    end
                    if v29.kind == "mana" and (v29.before ~= nil and (v29.after ~= nil and v29.after >= v29.before)) then
                        v48 = "did not cast (mana "
                        v49 = v29.before
                        if v49 == nil then
                            v50 = "nil"
                        elseif v49 == math.floor(v49) then
                            v50 = tostring(v49)
                        else
                            v50 = string.format("%.2f", v49)
                        end
                        v51 = " -> "
                        v52 = v29.after
                        if v52 == nil then
                            v53 = "nil"
                        elseif v52 == math.floor(v52) then
                            v53 = tostring(v52)
                        else
                            v53 = string.format("%.2f", v52)
                        end
                        v54 = v48 .. v50 .. v51 .. v53 .. ")"
                        table.insert(v30, v54)
                    end
                    if v29.dmg ~= nil and (v29.dmg <= 1 and (not v_u_9[v29.name] and v29.dist ~= nil)) then
                        v55 = string.format
                        v56 = v29.dist
                        v57 = v29.reach or 0
                        table.insert(v30, v55("no damage (worm %.0f studs away, reach %.0f)", v56, v57))
                    end
                    if #v29.errs > 0 then
                        v58 = #v29.errs .. " errors: " .. v29.errs[1]
                        table.insert(v30, v58)
                    end
                    goto l6
                end
                local v68 = "client "
                local v69 = v29.after
                local v70
                if v69 == nil then
                    v70 = "nil"
                elseif v69 == math.floor(v69) then
                    v70 = tostring(v69)
                else
                    v70 = string.format("%.2f", v69)
                end
                local v71 = " vs server "
                local v72 = v29.server
                local v73
                if v72 == nil then
                    v73 = "nil"
                elseif v72 == math.floor(v72) then
                    v73 = tostring(v72)
                else
                    v73 = string.format("%.2f", v72)
                end
                local v74 = v68 .. v70 .. v71 .. v73
                table.insert(v30, v74)
                if v29.kind == "mana" and (v29.before ~= nil and (v29.after ~= nil and v29.after >= v29.before)) then
                    v48 = "did not cast (mana "
                    v49 = v29.before
                    if v49 == nil then
                        v50 = "nil"
                    elseif v49 == math.floor(v49) then
                        v50 = tostring(v49)
                    else
                        v50 = string.format("%.2f", v49)
                    end
                    v51 = " -> "
                    v52 = v29.after
                    if v52 == nil then
                        v53 = "nil"
                    elseif v52 == math.floor(v52) then
                        v53 = tostring(v52)
                    else
                        v53 = string.format("%.2f", v52)
                    end
                    v54 = v48 .. v50 .. v51 .. v53 .. ")"
                    table.insert(v30, v54)
                end
                if v29.dmg ~= nil and (v29.dmg <= 1 and (not v_u_9[v29.name] and v29.dist ~= nil)) then
                    v55 = string.format
                    v56 = v29.dist
                    v57 = v29.reach or 0
                    table.insert(v30, v55("no damage (worm %.0f studs away, reach %.0f)", v56, v57))
                end
                if #v29.errs > 0 then
                    v58 = #v29.errs .. " errors: " .. v29.errs[1]
                    table.insert(v30, v58)
                end
            else
                if v29.kind == "mana" and (v29.before ~= nil and (v29.after ~= nil and v29.after >= v29.before)) then
                    v48 = "did not cast (mana "
                    v49 = v29.before
                    if v49 == nil then
                        v50 = "nil"
                    elseif v49 == math.floor(v49) then
                        v50 = tostring(v49)
                    else
                        v50 = string.format("%.2f", v49)
                    end
                    v51 = " -> "
                    v52 = v29.after
                    if v52 == nil then
                        v53 = "nil"
                    elseif v52 == math.floor(v52) then
                        v53 = tostring(v52)
                    else
                        v53 = string.format("%.2f", v52)
                    end
                    v54 = v48 .. v50 .. v51 .. v53 .. ")"
                    table.insert(v30, v54)
                end
                if v29.dmg ~= nil and (v29.dmg <= 1 and (not v_u_9[v29.name] and v29.dist ~= nil)) then
                    v55 = string.format
                    v56 = v29.dist
                    v57 = v29.reach or 0
                    table.insert(v30, v55("no damage (worm %.0f studs away, reach %.0f)", v56, v57))
                end
                if #v29.errs > 0 then
                    v58 = #v29.errs .. " errors: " .. v29.errs[1]
                    table.insert(v30, v58)
                end
            end
            ::l6::
            if not v29.note and (v29.dist == nil and v29.dmg ~= nil) then
                v31 = string.format
                v32 = v29.name
                v33 = v29.reach or 0
                table.insert(v28, v31("%s (no worm within %.0f)", v32, v33))
            end
            if #v30 > 0 then
                v34 = "!! " .. v29.name .. ": " .. table.concat(v30, "; ") .. " [hud " .. v29.hud .. "]"
                table.insert(v26, v34)
            else
                if v29.note then
                    continue
                end
                v35 = v29.name
                v36 = " "
                v37 = v29.before
                if v37 == nil then
                    v38 = "nil"
                elseif v37 == math.floor(v37) then
                    v38 = tostring(v37)
                else
                    v38 = string.format("%.2f", v37)
                end
                v39 = "->"
                v40 = v29.after
                if v40 == nil then
                    v41 = "nil"
                elseif v40 == math.floor(v40) then
                    v41 = tostring(v40)
                else
                    v41 = string.format("%.2f", v40)
                end
                v42 = "/"
                v43 = v29.server
                if v43 == nil then
                    v44 = "nil"
                elseif v43 == math.floor(v43) then
                    v44 = tostring(v43)
                else
                    v44 = string.format("%.2f", v43)
                end
                v45 = v35 .. v36 .. v38 .. v39 .. v41 .. v42 .. v44 .. (not v29.dmg and "" or string.format(" dmg %.0f", v29.dmg))
                table.insert(v27, v45)
            end
        end
    end
    return string.format("%d tested, %d problems, %d manual\n", #v_u_24.rows, #v26, #v25) .. table.concat(v26, "\n") .. (#v26 > 0 and "\n" or "") .. "OK (client before->after/server): " .. table.concat(v27, ", ") .. "\n" .. "MANUAL: " .. table.concat(v25, ", ") .. (#v28 <= 0 and "" or "\nDAMAGE NOT CHECKED: " .. table.concat(v28, ", "))
end
local function v_u_134(p_u_76, p_u_77, p78) -- name: testOne
    -- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_4, (ref) v_u_12, (ref) v_u_13, (copy) v_u_8, (copy) v_u_20, (ref) v_u_14, (copy) v_u_2, (copy) v_u_3, (copy) v_u_7, (copy) v_u_23, (copy) v_u_11, (copy) v_u_10
    local v79 = v_u_1.LocalPlayer
    local v_u_80 = v79.Character
    local v81
    if v_u_80 then
        v81 = v_u_80:FindFirstChildOfClass("Humanoid")
    else
        v81 = v_u_80
    end
    local v82 = v79:FindFirstChildOfClass("Backpack")
    if v82 then
        v82 = v82:FindFirstChild(p_u_77)
    end
    local v83 = {
        ["name"] = nil,
        ["kind"] = nil,
        ["hud"] = "-",
        ["errs"] = nil,
        ["name"] = p_u_77
    }
    local v84
    if p_u_77 == "Flamethrower" then
        v84 = "metered"
    elseif p_u_77 == "NecroStaff" then
        v84 = "mana"
    elseif p_u_77 == "RPG" or p_u_77 == "GrenadeLauncher" then
        v84 = "counted"
    else
        local v85 = v_u_5.Guns[p_u_77]
        if v85 then
            v84 = v85.InfiniteAmmo and "none" or "counted"
        else
            local v86 = v_u_5.Arsenal[p_u_77]
            v84 = v86 and ((v86.MaxAmmo or 0) <= 0 and "melee" or ((v86.PerSecond or p_u_77 == "SaltRing") and "metered" or "counted")) or "none"
        end
    end
    v83.kind = v84
    v83.errs = {}
    if not (v81 and (v82 and v82:IsA("Tool"))) then
        v83.note = "missing"
        return v83
    end
    local v_u_87 = v83.errs
    p_u_76:InvokeServer("reset")
    local v92 = v_u_4.MessageOut:Connect(function(p88, p89)
        -- upvalues: (copy) v_u_87
        if (p89 == Enum.MessageType.MessageError or p89 == Enum.MessageType.MessageWarning) and #v_u_87 < 20 then
            local v90 = v_u_87
            local v91 = string.sub(p88, 1, 160)
            table.insert(v90, v91)
        end
    end)
    v81:EquipTool(v82)
    task.wait(1.6)
    local function v93()
        -- upvalues: (copy) p_u_77, (ref) v_u_12, (ref) v_u_1, (ref) v_u_5, (ref) v_u_13
        if p_u_77 == "Flamethrower" then
            return v_u_12.GetFuel()
        elseif p_u_77 == "NecroStaff" then
            return v_u_1.LocalPlayer:GetAttribute("NecroMana")
        elseif p_u_77 == "RPG" then
            return v_u_12.GetRocket() and 1 or 0
        elseif p_u_77 == "GrenadeLauncher" then
            return v_u_12.GetGrenades()
        elseif v_u_5.Guns[p_u_77] then
            return v_u_12.GetAmmo(p_u_77)
        elseif v_u_5.Arsenal[p_u_77] then
            return v_u_13.Get(p_u_77)
        else
            return nil
        end
    end
    local v94, v95 = pcall(v93)
    if not v94 or type(v95) ~= "number" then
        v95 = nil
    end
    v83.before = v95
    local v96 = nil
    if v_u_8[p_u_77] then
        v83.note = v_u_8[p_u_77]
    else
        local v97 = v_u_20(p_u_77)
        v83.reach = v97
        local v_u_98 = v83.kind == "melee" and 2 or 6
        local v99, v100 = p_u_76:InvokeServer("target", v_u_98)
        local v101 = os.clock() + 4
        while (v100 == nil or v97 < v100) and os.clock() < v101 do
            task.wait(0.25)
            v99, v100 = p_u_76:InvokeServer("target", v_u_98)
        end
        if v100 == nil or v100 > v97 then
            v100 = nil
        end
        v83.dist = v100
        if not v83.dist then
            v99 = nil
        end
        v_u_14 = v99
        local v_u_102 = v83.dist ~= nil
        task.spawn(function()
            -- upvalues: (ref) v_u_102, (copy) p_u_76, (copy) v_u_98, (ref) v_u_14
            while v_u_102 do
                local v103 = p_u_76:InvokeServer("target", v_u_98)
                if v_u_102 and v103 then
                    v_u_14 = v103
                end
                task.wait(0.15)
            end
        end)
        task.wait(0.5)
        local v104 = p_u_76:InvokeServer("dmg") or 0
        local v105 = os.clock() + 5
        local v_u_106 = v_u_102
        while true do
            task.wait(0.5)
            local v_u_107 = p_u_76:InvokeServer("dmg") or 0
            local v108 = (v_u_107 - v104) / 0.5
            local v_u_109 = math.max(0, v108)
            if v_u_109 == 0 or v105 < os.clock() then
                break
            end
            v104 = v_u_107
        end
        local v_u_110 = os.clock()
        local v_u_111 = v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay")
        local v112 = v_u_111:WaitForChild("Fire")
        if v_u_80 then
            v_u_80 = v_u_80:FindFirstChild("HumanoidRootPart")
        end
        local v113
        if p_u_77 == "SaltRing" and v_u_80 then
            local v_u_114 = p78 and Vector3.new(-1, 0, 0) or Vector3.new(1, 0, 0)
            v113 = v_u_3.Heartbeat:Connect(function(p115)
                -- upvalues: (copy) v_u_80, (copy) v_u_114
                local v116 = v_u_80
                v116.CFrame = v116.CFrame + v_u_114 * 10 * p115
            end)
        else
            v113 = nil
        end
        v112:Fire(true)
        task.wait(v_u_7[p_u_77] or 1)
        v112:Fire(false)
        if v113 then
            v113:Disconnect()
        end
        local v117 = v_u_5.Guns[p_u_77]
        if v117 then
            v117 = v_u_5.Guns[p_u_77].Heat
        end
        local v118 = task.wait
        local v119
        if v117 then
            local v120 = v117.Delay * 0.4
            v119 = math.min(0.12, v120)
        else
            v119 = 0.35
        end
        v118(v119)
        local function v121()
            -- upvalues: (copy) p_u_77, (ref) v_u_12, (ref) v_u_1, (ref) v_u_5, (ref) v_u_13
            if p_u_77 == "Flamethrower" then
                return v_u_12.GetFuel()
            elseif p_u_77 == "NecroStaff" then
                return v_u_1.LocalPlayer:GetAttribute("NecroMana")
            elseif p_u_77 == "RPG" then
                return v_u_12.GetRocket() and 1 or 0
            elseif p_u_77 == "GrenadeLauncher" then
                return v_u_12.GetGrenades()
            elseif v_u_5.Guns[p_u_77] then
                return v_u_12.GetAmmo(p_u_77)
            elseif v_u_5.Arsenal[p_u_77] then
                return v_u_13.Get(p_u_77)
            else
                return nil
            end
        end
        local v122, v123 = pcall(v121)
        if not v122 or type(v123) ~= "number" then
            v123 = nil
        end
        v83.after = v123
        v83.hud = v_u_23()
        v96 = function()
            -- upvalues: (ref) v_u_11, (copy) p_u_77, (copy) v_u_111, (ref) v_u_10, (copy) p_u_76, (ref) v_u_107, (ref) v_u_109, (copy) v_u_110, (ref) v_u_106, (ref) v_u_14
            if v_u_11[p_u_77] then
                local v124 = v_u_111:WaitForChild("Aim")
                task.wait(0.4)
                v124:Fire(true)
                task.wait(0.1)
                v124:Fire(false)
            end
            local v125 = os.clock() + (v_u_10[p_u_77] or 3.5)
            local v126 = (p_u_76:InvokeServer("dmg") or v_u_107) - v_u_107 - v_u_109 * (os.clock() - v_u_110)
            if v126 <= 1 then
                task.wait(0.2)
                if v125 >= os.clock() then
                    continue
                end
            end
            v_u_106 = false
            v_u_14 = nil
            return v126
        end
    end
    local v127 = p_u_76.InvokeServer
    local v128, v129, v130 = pcall(v127, p_u_76, "state", p_u_77)
    if v128 then
        v83.server = v129
        for _, v131 in v130 or {} do
            local v132 = "[server] " .. v131
            table.insert(v_u_87, v132)
        end
    else
        local v133 = "[remote] " .. tostring(v129)
        table.insert(v_u_87, v133)
    end
    if v96 then
        v83.dmg = v96()
    end
    v92:Disconnect()
    v81:UnequipTools()
    task.wait(0.3)
    return v83
end
local function v_u_152(p135) -- name: run
    -- upvalues: (copy) v_u_2, (copy) v_u_24, (copy) v_u_3, (ref) v_u_14, (copy) v_u_134, (copy) v_u_75
    local v136 = v_u_2:FindFirstChild("WeaponSmokeRemote")
    if v136 then
        local v137 = v136:InvokeServer("setup", p135.worms)
        local v138 = p135.names or v137
        task.wait(1)
        v_u_24.total = #v138
        v_u_3:BindToRenderStep("WeaponSmokeAim", Enum.RenderPriority.Camera.Value + 10, function()
            -- upvalues: (ref) v_u_14
            local v139 = v_u_14
            local v140 = workspace.CurrentCamera
            if v139 and v140 then
                v140.CFrame = CFrame.lookAt(v140.CFrame.Position, v139)
            end
        end)
        for v141, v142 in v138 do
            v_u_24.at = v141
            local v143 = v_u_134
            local v144 = v141 % 2 == 0
            local v145, v146 = pcall(v143, v136, v142, v144)
            if v145 then
                local v147 = v_u_24.rows
                table.insert(v147, v146)
            else
                local v148 = v_u_24.rows
                local v149 = {
                    ["name"] = nil,
                    ["kind"] = "none",
                    ["hud"] = "-",
                    ["errs"] = nil,
                    ["name"] = v142,
                    ["errs"] = { "harness: " .. tostring(v146) }
                }
                table.insert(v148, v149)
            end
        end
        v_u_3:UnbindFromRenderStep("WeaponSmokeAim")
        v_u_14 = nil
        v_u_24.report = v_u_75()
        local v150 = v_u_24
        v_u_24.done = true
        v150.running = false
    else
        v_u_24.report = "WeaponSmokeRemote missing (server half not booted?)"
        local v151 = v_u_24
        v_u_24.done = true
        v151.running = false
    end
end
function v6.Init(p153) -- name: Init
    -- upvalues: (copy) v_u_3, (ref) v_u_12, (ref) v_u_13, (copy) v_u_24, (copy) v_u_152, (copy) v_u_75, (copy) v_u_1
    if v_u_3:IsStudio() then
        local v154 = p153.Combat
        local v155 = p153.Arsenal
        v_u_12 = v154
        v_u_13 = v155
        local v156 = Instance.new("BindableFunction")
        v156.Name = "WeaponSmoke"
        function v156.OnInvoke(p157, p158)
            -- upvalues: (ref) v_u_24, (ref) v_u_152, (ref) v_u_75
            if p157 ~= "start" then
                if p157 ~= "status" then
                    return nil
                end
                local v159 = {
                    ["done"] = v_u_24.done,
                    ["at"] = v_u_24.at,
                    ["total"] = v_u_24.total
                }
                local v160
                if v_u_24.done then
                    v160 = v_u_24.report
                else
                    v160 = v_u_75()
                end
                v159.report = v160
                return v159
            end
            if v_u_24.running then
                return "already running"
            end
            local v161 = v_u_24
            local v162 = v_u_24
            local v163 = v_u_24
            local v164 = v_u_24
            v_u_24.running = true
            v161.done = false
            v162.at = 0
            v163.total = 0
            v164.report = ""
            v_u_24.rows = {}
            task.spawn(v_u_152, type(p158) ~= "table" and {} or p158)
            return "started"
        end
        v156.Parent = v_u_1.LocalPlayer
    end
end
return v6
