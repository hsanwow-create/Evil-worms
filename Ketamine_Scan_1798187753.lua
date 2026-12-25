local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
local v_u_4 = require(script.Parent.Parent.WeaponKit)
local v_u_5 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v6 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_7 = require(v6:WaitForChild("CombatController"))
local v8 = require(v6:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_9 = require(v6:WaitForChild("VFX"))
local v_u_10 = v8.Railgun
local _ = math.rad
local v_u_11 = Color3.fromRGB(46, 40, 90)
local v_u_12 = Color3.fromRGB(149, 134, 255)
local v_u_13 = nil
local v_u_14 = nil
local v_u_15 = nil
local v_u_16 = 0
local v_u_17 = 0
local v_u_18 = RaycastParams.new()
v_u_18.FilterType = Enum.RaycastFilterType.Exclude
v_u_18.IgnoreWater = true
local function v_u_23(p19, p20) -- name: setCells
    -- upvalues: (copy) v_u_11, (copy) v_u_12
    local v21 = p19.GetPart("Capacitors")
    if v21 then
        v21.Color = v_u_11:Lerp(v_u_12, (math.clamp(p20, 0, 1)))
    end
    local v22 = p19.Tool:FindFirstChild("Capacitors")
    if v22 then
        v22.Color = v21 and v21.Color or v22.Color
    end
end
local v24 = v3.Build
local v34 = {
    ["Id"] = "Railgun",
    ["Hold"] = Vector3.new(1.3, -1.6, -3),
    ["Roll"] = -3,
    ["Scale"] = 1.6,
    ["RightShoulder"] = Vector3.new(2.4, -3.6, 1.4),
    ["LeftShoulder"] = Vector3.new(-0.6, -6.2, -1.2),
    ["Aim"] = nil,
    ["AimFov"] = 15,
    ["Scope"] = nil,
    ["Weight"] = 1.3,
    ["Kick"] = nil,
    ["Climb"] = 4,
    ["Shake"] = 1.1,
    ["Push"] = 0.35,
    ["FlashSize"] = 1.4,
    ["FlashEffect"] = "MuzzleRail",
    ["Sounds"] = nil,
    ["Mag"] = nil,
    ["Aim"] = CFrame.new(0, -1.62, -1.45),
    ["Scope"] = {
        ["Style"] = "Rail",
        ["Info"] = nil,
        ["Info"] = function() -- name: Info
            -- upvalues: (copy) v_u_18, (ref) v_u_17, (copy) v_u_7
            local v25 = workspace.CurrentCamera
            local v26 = { v25 }
            local v27 = game:GetService("Players").LocalPlayer.Character
            if v27 then
                table.insert(v26, v27)
            end
            for _, v28 in { "WormSwarm_Local", "CombatFX" } do
                local v29 = workspace:FindFirstChild(v28)
                if not v29 then
                    continue
                end
                table.insert(v26, v29)
            end
            local v30 = workspace:FindFirstChild("Map")
            if v30 then
                v30 = v30:FindFirstChild("Border")
            end
            if v30 then
                table.insert(v26, v30)
            end
            v_u_18.FilterDescendantsInstances = v26
            local v31 = workspace:Raycast(v25.CFrame.Position, v25.CFrame.LookVector * 1000, v_u_18)
            local v32 = {
                ["Charge"] = v_u_17,
                ["Ammo"] = v_u_7.GetAmmo("Railgun")
            }
            local v33
            if v31 then
                v33 = v31.Distance
            else
                v33 = nil
            end
            v32.Range = v33
            return v32
        end
    },
    ["Kick"] = {
        ["Pitch"] = 5.5,
        ["YawMin"] = -0.6,
        ["YawMax"] = 0.6,
        ["Back"] = 0.35
    },
    ["Sounds"] = {
        ["Out"] = "Railgun.SlugOut",
        ["In"] = "Railgun.SlugIn"
    },
    ["Mag"] = {
        ["Part"] = "Slug",
        ["Joint"] = "SlugJoint",
        ["Out"] = Vector3.new(0, -0.55, 0)
    }
}
local v35 = v24(v34)
local v_u_36 = table.clone(v35)
local v_u_37 = v35.OnUse
v_u_36.Channeled = true
v_u_36.Cooldown = 0.1
local v_u_38 = 0
function v_u_36.OnUse(p_u_39)
    -- upvalues: (copy) v_u_7, (ref) v_u_13, (copy) v_u_37, (ref) v_u_38, (ref) v_u_16, (copy) v_u_36, (ref) v_u_14, (copy) v_u_5, (copy) v_u_9, (copy) v_u_4, (ref) v_u_15, (copy) v_u_2, (copy) v_u_10, (ref) v_u_17, (copy) v_u_11, (copy) v_u_12
    local v40, v41 = v_u_7.GetAmmo("Railgun")
    if v41 or v_u_13 then
        return
    elseif v40 <= 0 then
        v_u_37(p_u_39)
        return
    else
        v_u_38 = v_u_38 + 1
        if os.clock() < v_u_16 then
            local v_u_42 = v_u_38
            task.delay(v_u_16 - os.clock() + 0.01, function()
                -- upvalues: (copy) v_u_42, (ref) v_u_38, (ref) v_u_36, (copy) p_u_39
                if v_u_42 == v_u_38 then
                    v_u_36.OnUse(p_u_39)
                end
            end)
        else
            v_u_14 = v_u_5.Loop("Railgun.Charge")
            local v43 = p_u_39.GetEffectPart("Handle")
            local v44
            if v43 then
                v44 = v43:FindFirstChild("Muzzle")
            else
                v44 = v43
            end
            if v43 and (v44 and v_u_9.Has("RailCharge")) then
                local v45 = v_u_9.AttachOnce("RailCharge", v43, v44.CFrame, v_u_4.EffectScale(p_u_39))
                v_u_15 = v45
                v45:SetEnabled(true)
            end
            local v_u_46 = os.clock()
            v_u_13 = v_u_2.RenderStepped:Connect(function()
                -- upvalues: (copy) v_u_46, (ref) v_u_10, (ref) v_u_17, (copy) p_u_39, (ref) v_u_11, (ref) v_u_12, (ref) v_u_13, (ref) v_u_14, (ref) v_u_15, (ref) v_u_37, (ref) v_u_16, (ref) v_u_2
                local v47 = (os.clock() - v_u_46) / v_u_10.ChargeTime
                v_u_17 = math.min(v47, 1)
                local v48 = p_u_39
                local v49 = 0.2 + 0.8 * v47
                local v50 = v48.GetPart("Capacitors")
                if v50 then
                    v50.Color = v_u_11:Lerp(v_u_12, (math.clamp(v49, 0, 1)))
                end
                local v51 = v48.Tool:FindFirstChild("Capacitors")
                if v51 then
                    v51.Color = v50 and v50.Color or v51.Color
                end
                local v52 = p_u_39.Kick
                local v53 = (math.random() - 0.5) * 0.12 * v47
                local v54 = (math.random() - 0.5) * 0.12 * v47
                v52((Vector3.new(v53, v54, 0)))
                if v47 >= 1 then
                    v_u_17 = 0
                    if v_u_13 then
                        v_u_13:Disconnect()
                        v_u_13 = nil
                    end
                    if v_u_14 then
                        v_u_14:Stop(0.08)
                        v_u_14 = nil
                    end
                    if v_u_15 then
                        v_u_15:SetEnabled(false)
                        v_u_15 = nil
                    end
                    v_u_37(p_u_39)
                    v_u_16 = os.clock() + 0.35
                    local v55 = p_u_39
                    local v56 = v55.GetPart("Capacitors")
                    if v56 then
                        v56.Color = v_u_11:Lerp(v_u_12, 0.1)
                    end
                    local v57 = v55.Tool:FindFirstChild("Capacitors")
                    if v57 then
                        v57.Color = v56 and v56.Color or v57.Color
                    end
                    task.delay(0.35, function()
                        -- upvalues: (ref) v_u_2, (ref) v_u_10, (ref) p_u_39, (ref) v_u_11, (ref) v_u_12
                        local v_u_58 = os.clock()
                        local v_u_59 = nil
                        v_u_59 = v_u_2.RenderStepped:Connect(function()
                            -- upvalues: (copy) v_u_58, (ref) v_u_10, (ref) p_u_39, (ref) v_u_11, (ref) v_u_12, (ref) v_u_59
                            local v60 = (os.clock() - v_u_58) / (v_u_10.FireInterval - 0.35)
                            local v61 = p_u_39
                            local v62 = math.min(v60, 1) * 0.3 + 0.1
                            local v63 = v61.GetPart("Capacitors")
                            if v63 then
                                v63.Color = v_u_11:Lerp(v_u_12, (math.clamp(v62, 0, 1)))
                            end
                            local v64 = v61.Tool:FindFirstChild("Capacitors")
                            if v64 then
                                v64.Color = v63 and v63.Color or v64.Color
                            end
                            if v60 >= 1 then
                                v_u_59:Disconnect()
                            end
                        end)
                    end)
                end
            end)
        end
    end
end
function v_u_36.OnRelease(p65)
    -- upvalues: (ref) v_u_38, (ref) v_u_13, (ref) v_u_17, (ref) v_u_14, (ref) v_u_15, (copy) v_u_11, (copy) v_u_12
    v_u_38 = v_u_38 + 1
    if v_u_13 then
        v_u_17 = 0
        if v_u_13 then
            v_u_13:Disconnect()
            v_u_13 = nil
        end
        if v_u_14 then
            v_u_14:Stop(0.08)
            v_u_14 = nil
        end
        if v_u_15 then
            v_u_15:SetEnabled(false)
            v_u_15 = nil
        end
        local v66 = p65.GetPart("Capacitors")
        if v66 then
            v66.Color = v_u_11:Lerp(v_u_12, 0.4)
        end
        local v67 = p65.Tool:FindFirstChild("Capacitors")
        if v67 then
            v67.Color = v66 and v66.Color or v67.Color
        end
    end
end
local v_u_68 = v35.OnReload
function v_u_36.OnReload(p69)
    -- upvalues: (copy) v_u_68, (copy) v_u_7, (ref) v_u_13, (ref) v_u_17, (ref) v_u_14, (ref) v_u_15, (copy) v_u_11, (copy) v_u_12
    if v_u_68 then
        v_u_68(p69)
    end
    local _, v70 = v_u_7.GetAmmo("Railgun")
    if v70 and v_u_13 then
        v_u_17 = 0
        if v_u_13 then
            v_u_13:Disconnect()
            v_u_13 = nil
        end
        if v_u_14 then
            v_u_14:Stop(0.08)
            v_u_14 = nil
        end
        if v_u_15 then
            v_u_15:SetEnabled(false)
            v_u_15 = nil
        end
        local v71 = p69.GetPart("Capacitors")
        if v71 then
            v71.Color = v_u_11:Lerp(v_u_12, 0.4)
        end
        local v72 = p69.Tool:FindFirstChild("Capacitors")
        if v72 then
            v72.Color = v71 and v71.Color or v72.Color
        end
    end
end
local v_u_73 = v35.OnEquip
function v_u_36.OnEquip(p74)
    -- upvalues: (copy) v_u_73, (copy) v_u_23
    if v_u_73 then
        v_u_73(p74)
    end
    task.defer(v_u_23, p74, 0.4)
end
local v_u_75 = v35.OnUnequip
function v_u_36.OnUnequip()
    -- upvalues: (ref) v_u_38, (ref) v_u_17, (ref) v_u_13, (ref) v_u_14, (ref) v_u_15, (copy) v_u_75
    v_u_38 = v_u_38 + 1
    v_u_17 = 0
    if v_u_13 then
        v_u_13:Disconnect()
        v_u_13 = nil
    end
    if v_u_14 then
        v_u_14:Stop(0.08)
        v_u_14 = nil
    end
    if v_u_15 then
        v_u_15:SetEnabled(false)
        v_u_15 = nil
    end
    if v_u_75 then
        v_u_75()
    end
end
return v_u_36
