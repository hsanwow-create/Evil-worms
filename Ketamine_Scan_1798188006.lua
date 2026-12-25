local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v5 = require(v_u_2:WaitForChild("Packages"):WaitForChild("Signal"))
local v_u_6 = require(script.Parent.ToolConfig)
local v_u_7 = require(script.Parent.ToolRegistry)
require(script.Parent.ToolTypes)
local v_u_8 = require(script.Parent.MoveSpeed)
local v_u_9 = require(v_u_2:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("CombatController"))
local v_u_10 = require(v_u_2:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("ArsenalController"))
local v_u_11 = require(v_u_2:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_12 = require(v_u_2:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("PlayBounds"))
local v_u_13 = require(v_u_2:WaitForChild("Services"):WaitForChild("SettingsService"):WaitForChild("ClientSettings"))
local v_u_14 = {
    ["Equipped"] = v5.new(),
    ["Unequipped"] = v5.new(),
    ["AimChanged"] = v5.new(),
    ["SprintChanged"] = v5.new(),
    ["SprintCancelled"] = v5.new()
}
local v_u_15 = v_u_1.LocalPlayer
local v_u_16 = nil
local v_u_17 = nil
local v_u_18 = false
local v_u_19 = false
local v_u_20 = false
local v_u_21 = false
local v_u_22 = false
local v_u_23 = false
local v_u_24 = 0
local v_u_25 = RaycastParams.new()
v_u_25.FilterType = Enum.RaycastFilterType.Exclude
v_u_25.IgnoreWater = true
local function v_u_32() -- name: aimExclusions
    -- upvalues: (ref) v_u_16, (copy) v_u_1, (copy) v_u_12
    local v26 = v_u_16.GetInstances()
    for _, v27 in v_u_1:GetPlayers() do
        if not v27.Character then
            continue
        end
        local v28 = v27.Character
        table.insert(v26, v28)
    end
    for _, v29 in { "WormSwarm_Local", "CombatFX" } do
        local v30 = workspace:FindFirstChild(v29)
        if not v30 then
            continue
        end
        table.insert(v26, v30)
    end
    local v31 = v_u_12.Border()
    if v31 then
        table.insert(v26, v31)
    end
    return v26
end
local function v_u_45() -- name: getAimRay
    -- upvalues: (copy) v_u_15, (ref) v_u_16, (copy) v_u_25, (copy) v_u_32, (copy) v_u_6
    local v33 = workspace.CurrentCamera
    local v34 = v33.ViewportSize
    local v35 = v33:ViewportPointToRay(v34.X / 2, v34.Y / 2)
    local v36 = v_u_15.Character
    if v36 then
        v36 = v36:FindFirstChild("Head")
    end
    if v_u_16.IsFirstPerson() or v36 == nil then
        return v35
    else
        local v37 = v35.Direction.Unit
        local v38 = v35.Origin
        local v39 = v36.Position - v35.Origin
        local v40 = v38 + v37 * math.max(0, v39:Dot(v37))
        v_u_25.FilterDescendantsInstances = v_u_32()
        local v41 = workspace:Raycast(v40, v37 * v_u_6.MaxAimDistance, v_u_25)
        local v42
        if v41 then
            v42 = v41.Position
        else
            v42 = v40 + v37 * v_u_6.MaxAimDistance
        end
        local v43 = v36.Position
        local v44 = v42 - v43
        if v44.Magnitude < 1 then
            return Ray.new(v43, v37)
        else
            return Ray.new(v43, v44.Unit)
        end
    end
end
local function v_u_49() -- name: getAimPoint
    -- upvalues: (copy) v_u_25, (copy) v_u_32, (copy) v_u_45, (copy) v_u_6
    v_u_25.FilterDescendantsInstances = v_u_32()
    local v46 = v_u_45()
    local v47 = workspace:Raycast(v46.Origin, v46.Direction * v_u_6.MaxAimDistance, v_u_25)
    if v47 then
        return v47.Position
    end
    local v48 = v_u_45()
    return v48.Origin + v48.Direction * v_u_6.MaxAimDistance
end
local function v_u_54(p50, p51) -- name: makeContext
    -- upvalues: (ref) v_u_16, (copy) v_u_45, (copy) v_u_49, (copy) v_u_25, (copy) v_u_32, (copy) v_u_6
    return {
        ["Tool"] = p50,
        ["Definition"] = p51,
        ["GetAttachment"] = v_u_16.GetAttachment,
        ["GetAimRay"] = v_u_45,
        ["GetAimPoint"] = v_u_49,
        ["GetAimHit"] = function() -- name: GetAimHit
            -- upvalues: (ref) v_u_25, (ref) v_u_32, (ref) v_u_45, (ref) v_u_6
            v_u_25.FilterDescendantsInstances = v_u_32()
            local v52 = v_u_45()
            local v53 = workspace:Raycast(v52.Origin, v52.Direction * v_u_6.MaxAimDistance, v_u_25)
            if v53 then
                return v53.Position, v53.Normal
            else
                return nil, nil
            end
        end,
        ["PlayClip"] = v_u_16.PlayClip,
        ["Kick"] = v_u_16.Kick,
        ["IsAiming"] = v_u_16.IsAiming,
        ["GetPart"] = v_u_16.GetPart,
        ["HoldPart"] = v_u_16.HoldPart,
        ["ReleasePart"] = v_u_16.ReleasePart,
        ["IsDrawn"] = v_u_16.IsDrawn,
        ["IsFirstPerson"] = v_u_16.IsFirstPerson,
        ["GetEffectPart"] = v_u_16.GetEffectPart
    }
end
local function v_u_64() -- name: currentReloading
    -- upvalues: (ref) v_u_17, (copy) v_u_9, (copy) v_u_11, (copy) v_u_10
    local v55 = v_u_17
    if v55 == nil then
        return false
    end
    local v56 = v55.Definition.Id
    if v56 == "RPG" then
        local _, v57 = v_u_9.GetRocket()
        return v57
    end
    if v56 == "Flamethrower" then
        local _, v58 = v_u_9.GetFuel()
        return v58
    end
    if v56 == "GrenadeLauncher" then
        local _, v59 = v_u_9.GetGrenades()
        return v59
    end
    if v_u_11.Arsenal[v56] then
        local _, v60 = v_u_10.Get(v56)
        return v60
    end
    local v61 = v_u_9.GetAmmo
    local v62, _, v63 = pcall(v61, v56)
    if v62 then
        v62 = v63 == true
    end
    return v62
end
local v_u_65 = false
local v_u_66 = nil
v_u_14.QuickUsed = v5.new()
local v_u_67 = {}
local function v_u_78() -- name: tryUse
    -- upvalues: (ref) v_u_17, (ref) v_u_19, (ref) v_u_23, (ref) v_u_65, (ref) v_u_24, (copy) v_u_67, (copy) v_u_11, (copy) v_u_15, (copy) v_u_9, (copy) v_u_1
    local v68 = v_u_17
    if v68 == nil or (v_u_19 or (v_u_23 or v_u_65)) then
        return false
    end
    local v69 = os.clock()
    if v69 < v_u_24 then
        return false
    end
    local v70 = v_u_67[v68.Definition.Id]
    if not (v70 and (v70.Rev or v70.Heads)) then
        local v71 = v68.Definition
        local v72 = v_u_67[v71.Id]
        local v73, v74
        if v72 then
            local v75 = v72.FireInterval
            if type(v75) == "number" then
                v73 = v72.FireInterval
                v74 = v68.Definition.Id
                v_u_24 = v69 + v73 * (not (v74 and v_u_11.RallyRated(v74)) and 1 or v_u_11.RateScale(v_u_1.LocalPlayer))
            else
                v73 = v71.Cooldown
                v74 = v68.Definition.Id
                v_u_24 = v69 + v73 * (not (v74 and v_u_11.RallyRated(v74)) and 1 or v_u_11.RateScale(v_u_1.LocalPlayer))
            end
        else
            v73 = v71.Cooldown
            v74 = v68.Definition.Id
            v_u_24 = v69 + v73 * (not (v74 and v_u_11.RallyRated(v74)) and 1 or v_u_11.RateScale(v_u_1.LocalPlayer))
        end
        v68.Definition.OnUse(v68.Context)
        return true
    end
    if v69 - v_u_24 < 0.035 then
        v69 = v_u_24
    end
    local v76 = v_u_11.FireIntervalAt(v_u_15, v68.Definition.Id, (v_u_9.GetAmmo(v68.Definition.Id)))
    local v77 = v68.Definition.Id
    v_u_24 = v69 + v76 * (not (v77 and v_u_11.RallyRated(v77)) and 1 or v_u_11.RateScale(v_u_1.LocalPlayer))
    v68.Definition.OnUse(v68.Context)
    return true
end
local v_u_79 = false
local function v_u_80() -- name: press
    -- upvalues: (ref) v_u_19, (ref) v_u_23, (ref) v_u_65, (ref) v_u_18, (ref) v_u_79, (copy) v_u_78
    if not (v_u_19 or (v_u_23 or v_u_65)) then
        v_u_18 = true
        v_u_79 = not v_u_78()
    end
end
local function v_u_88() -- name: tryAltUse
    -- upvalues: (ref) v_u_17, (ref) v_u_19, (ref) v_u_23, (ref) v_u_65, (ref) v_u_24, (copy) v_u_67, (copy) v_u_11, (copy) v_u_1
    local v81 = v_u_17
    if v81 == nil or (v81.Definition.OnAltUse == nil or (v_u_19 or (v_u_23 or v_u_65))) then
        return false
    end
    local v82 = os.clock()
    if v82 < v_u_24 then
        return false
    end
    local v83 = v81.Definition
    local v84 = v_u_67[v83.Id]
    local v85, v86
    if v84 then
        local v87 = v84.FireInterval
        if type(v87) == "number" then
            v85 = v84.FireInterval
            v86 = v81.Definition.Id
            v_u_24 = v82 + v85 * (not (v86 and v_u_11.RallyRated(v86)) and 1 or v_u_11.RateScale(v_u_1.LocalPlayer))
            v81.Definition.OnAltUse(v81.Context)
            return true
        else
            v85 = v83.Cooldown
            v86 = v81.Definition.Id
            v_u_24 = v82 + v85 * (not (v86 and v_u_11.RallyRated(v86)) and 1 or v_u_11.RateScale(v_u_1.LocalPlayer))
            v81.Definition.OnAltUse(v81.Context)
            return true
        end
    else
        v85 = v83.Cooldown
        v86 = v81.Definition.Id
        v_u_24 = v82 + v85 * (not (v86 and v_u_11.RallyRated(v86)) and 1 or v_u_11.RateScale(v_u_1.LocalPlayer))
        v81.Definition.OnAltUse(v81.Context)
        return true
    end
end
local v_u_89 = nil
local v_u_90 = nil
local function v_u_97(p91) -- name: equip
    -- upvalues: (ref) v_u_65, (ref) v_u_17, (ref) v_u_89, (copy) v_u_7, (ref) v_u_66, (copy) v_u_54, (ref) v_u_24, (ref) v_u_18, (ref) v_u_16, (ref) v_u_23, (ref) v_u_20, (ref) v_u_19, (copy) v_u_64, (copy) v_u_14
    if v_u_65 then
        return
    else
        if v_u_17 and v_u_17.Tool ~= p91 then
            v_u_89(v_u_17.Tool)
        elseif v_u_17 then
            return
        end
        local v92 = v_u_7.Get(p91) or v_u_7.GetDefault()
        if v92 ~= nil then
            if v_u_66 and (v_u_66.Stage == "draw" and v_u_66.Tool ~= p91) then
                v_u_66 = nil
            end
            local v93 = v_u_54(p91, v92)
            v_u_17 = {
                ["Tool"] = p91,
                ["Definition"] = v92,
                ["Context"] = v93
            }
            local v94 = v_u_24
            local v95 = os.clock() + (v92.Cooldown or 0)
            v_u_24 = math.min(v94, v95)
            v_u_18 = false
            v_u_16.Show(p91, v92)
            v_u_16.SetSprinting(v_u_23)
            if v92.OnEquip then
                v92.OnEquip(v93)
            end
            if v_u_20 and (not v_u_19 and v92.OnAltUse == nil) then
                local v96 = true
                if v96 and (v_u_64() or v_u_23) then
                    v96 = false
                end
                if v_u_16.SetAiming(v96) then
                    v_u_14.AimChanged:Fire(v96)
                end
            end
            v_u_14.Equipped:Fire(p91, v92)
        end
    end
end
v_u_89 = function(p98) -- name: unequip
    -- upvalues: (ref) v_u_17, (ref) v_u_18, (ref) v_u_66, (ref) v_u_21, (ref) v_u_20, (copy) v_u_64, (ref) v_u_23, (ref) v_u_16, (copy) v_u_14
    local v99 = v_u_17
    if v99 ~= nil and v99.Tool == p98 then
        if v_u_18 then
            v_u_18 = false
            local v100 = v_u_17
            if v100 ~= nil then
                if v100.Definition.OnCancel then
                    v100.Definition.OnCancel(v100.Context)
                elseif v100.Definition.OnRelease then
                    v100.Definition.OnRelease(v100.Context)
                end
            end
        end
        if v_u_66 and v_u_66.Tool == p98 then
            v_u_66 = nil
        end
        if v_u_21 then
            v_u_21 = false
            v_u_20 = false
        end
        local v101 = false
        if v101 and (v_u_64() or v_u_23) then
            v101 = false
        end
        if v_u_16.SetAiming(v101) then
            v_u_14.AimChanged:Fire(v101)
        end
        v_u_17 = nil
        if v99.Definition.OnUnequip then
            v99.Definition.OnUnequip(v99.Context)
        end
        v_u_16.Hide()
        v_u_14.Unequipped:Fire(p98)
    end
end
local function v_u_107(p102) -- name: watchCharacter
    -- upvalues: (ref) v_u_65, (ref) v_u_17, (ref) v_u_89, (copy) v_u_97
    v_u_65 = false
    local v_u_103 = p102:WaitForChild("Humanoid", 5)
    if v_u_103 then
        v_u_103.Died:Connect(function()
            -- upvalues: (ref) v_u_65, (ref) v_u_17, (ref) v_u_89, (copy) v_u_103
            v_u_65 = true
            if v_u_17 then
                v_u_89(v_u_17.Tool)
            end
            v_u_103:UnequipTools()
        end)
    end
    p102.ChildAdded:Connect(function(p104)
        -- upvalues: (ref) v_u_97
        if p104:IsA("Tool") then
            v_u_97(p104)
        end
    end)
    p102.ChildRemoved:Connect(function(p105)
        -- upvalues: (ref) v_u_89
        if p105:IsA("Tool") then
            v_u_89(p105)
        end
    end)
    local v106 = p102:FindFirstChildOfClass("Tool")
    if v106 then
        v_u_97(v106)
    end
end
local function v_u_114(p108) -- name: setSprinting
    -- upvalues: (ref) v_u_23, (copy) v_u_8, (ref) v_u_18, (ref) v_u_17, (ref) v_u_66, (ref) v_u_21, (ref) v_u_20, (copy) v_u_64, (ref) v_u_16, (copy) v_u_14, (ref) v_u_19
    if v_u_23 ~= p108 then
        v_u_23 = p108
        if p108 then
            v_u_8.Set("Sprint", 1, 6)
            if v_u_18 then
                v_u_18 = false
                local v109 = v_u_17
                if v109 ~= nil then
                    if v109.Definition.OnCancel then
                        v109.Definition.OnCancel(v109.Context)
                    elseif v109.Definition.OnRelease then
                        v109.Definition.OnRelease(v109.Context)
                    end
                end
            end
            local v110 = v_u_66
            if v110 and v110.Stage == "aiming" then
                v_u_66 = nil
                local v111 = v_u_17
                if v111 and (v111.Tool == v110.Tool and v111.Definition.OnCancel) then
                    v111.Definition.OnCancel(v111.Context)
                end
            end
            if v_u_21 then
                v_u_21 = false
                v_u_20 = false
            end
            local v112 = false
            if v112 and (v_u_64() or v_u_23) then
                v112 = false
            end
            if v_u_16.SetAiming(v112) then
                v_u_14.AimChanged:Fire(v112)
            end
        else
            v_u_8.Clear("Sprint")
            if v_u_20 and (not v_u_19 and v_u_17) then
                local v113 = true
                if v113 and (v_u_64() or v_u_23) then
                    v113 = false
                end
                if v_u_16.SetAiming(v113) then
                    v_u_14.AimChanged:Fire(v113)
                end
            end
        end
        v_u_16.SetSprinting(p108)
        v_u_14.SprintChanged:Fire(p108)
    end
end
local function v_u_119() -- name: updateSprint
    -- upvalues: (ref) v_u_22, (copy) v_u_4, (copy) v_u_15, (copy) v_u_114, (ref) v_u_19, (copy) v_u_64
    if v_u_22 and (v_u_4.PreferredInput == Enum.PreferredInput.KeyboardAndMouse and not (v_u_4:IsKeyDown(Enum.KeyCode.LeftShift) or v_u_4:IsKeyDown(Enum.KeyCode.RightShift))) then
        v_u_22 = false
    end
    local v115 = v_u_15.Character
    if v115 then
        v115 = v115:FindFirstChildOfClass("Humanoid")
    end
    local v116
    if v115 == nil or v115.Health <= 0 then
        v116 = false
    else
        v116 = v115.MoveDirection.Magnitude > 0.1
    end
    local v117 = v_u_114
    local v118 = v_u_22 and (v116 and not v_u_19)
    if v118 then
        v118 = not v_u_64()
    end
    v117(v118)
end
function v_u_14.RequestSwitch(p120) -- name: RequestSwitch
    -- upvalues: (ref) v_u_17
    local v121 = v_u_17
    return (not v121 or (not v121.Definition.OnSwitchRequested or p120 == v121.Tool)) and true or v121.Definition.OnSwitchRequested(v121.Context, p120)
end
local function v_u_124() -- name: gadgetTool
    -- upvalues: (copy) v_u_15
    for _, v122 in { v_u_15:FindFirstChildOfClass("Backpack"), v_u_15.Character } do
        if not v122 then
            continue
        end
        for _, v123 in v122:GetChildren() do
            if not v123:IsA("Tool") or v123:GetAttribute("LoadoutSlot") ~= "Gadget" then
                continue
            end
            return v123
        end
    end
    return nil
end
function v_u_14.QuickUse() -- name: QuickUse
    -- upvalues: (copy) v_u_124, (ref) v_u_19, (ref) v_u_65, (ref) v_u_66, (ref) v_u_90, (copy) v_u_7, (ref) v_u_17, (copy) v_u_15, (copy) v_u_14, (copy) v_u_78
    local v125 = v_u_124()
    if v125 == nil or (v_u_19 or (v_u_65 or v_u_66 ~= nil)) then
        return
    else
        v_u_90()
        local v126 = v_u_7.Get(v125)
        if v126 and v126.QuickEquip then
            local v127 = v_u_17
            local v128 = v_u_15.Character
            if v128 then
                v128 = v128:FindFirstChildOfClass("Humanoid")
            end
            if (v127 == nil or v127.Tool ~= v125) and (v128 and (v128.Health > 0 and v_u_14.RequestSwitch(v125))) then
                v128:EquipTool(v125)
            end
            return
        elseif v126 == nil or v126.QuickDelay == nil then
            return
        elseif v126.CanUse and not v126.CanUse(v125) then
            v_u_14.QuickUsed:Fire(v125, false)
            return
        else
            local v129 = v_u_17
            if v129 and v129.Tool == v125 then
                local v130 = v_u_78()
                v_u_14.QuickUsed:Fire(v125, v130)
                if v130 and v126.HoldToThrow then
                    local v131 = os.clock()
                    v_u_66 = {
                        ["Tool"] = nil,
                        ["Prev"] = nil,
                        ["Stage"] = "aiming",
                        ["At"] = nil,
                        ["Started"] = nil,
                        ["Held"] = true,
                        ["Stay"] = true,
                        ["Tool"] = v125,
                        ["At"] = v131,
                        ["Started"] = v131
                    }
                end
                return
            else
                local v132 = v_u_15.Character
                if v132 then
                    v132 = v132:FindFirstChildOfClass("Humanoid")
                end
                if v132 ~= nil and (v132.Health > 0 and v_u_14.RequestSwitch(v125)) then
                    local v133 = os.clock()
                    local v134 = {
                        ["Tool"] = nil,
                        ["Prev"] = nil,
                        ["Stage"] = "draw",
                        ["At"] = nil,
                        ["Started"] = nil,
                        ["Held"] = true,
                        ["Tool"] = v125
                    }
                    local v135
                    if v129 then
                        v135 = v129.Tool
                    else
                        v135 = nil
                    end
                    v134.Prev = v135
                    v134.At = v133
                    v134.Started = v133
                    v_u_66 = v134
                    v132:EquipTool(v125)
                end
            end
        end
    end
end
local function v_u_141(p136) -- name: finishQuick
    -- upvalues: (ref) v_u_66, (ref) v_u_17, (ref) v_u_65, (copy) v_u_15
    v_u_66 = nil
    if p136.Stay then
        return
    else
        local v137 = v_u_17
        if v137 == nil or (v137.Tool ~= p136.Tool or v_u_65) then
            return
        else
            local v138 = v_u_15.Character
            if v138 then
                v138 = v138:FindFirstChildOfClass("Humanoid")
            end
            if v138 == nil then
                return
            else
                local v139 = p136.Prev
                local v140 = v_u_15:FindFirstChildOfClass("Backpack")
                if v139 and (v140 and v139.Parent == v140) then
                    v138:EquipTool(v139)
                else
                    v138:UnequipTools()
                end
            end
        end
    end
end
local function v_u_147() -- name: stepQuick
    -- upvalues: (ref) v_u_66, (ref) v_u_17, (ref) v_u_65, (copy) v_u_141, (ref) v_u_16, (ref) v_u_23, (ref) v_u_19, (copy) v_u_78, (copy) v_u_14
    local v142 = v_u_66
    if v142 == nil then
        return
    else
        local v143 = os.clock()
        local v144 = v_u_17
        if v142.Stage == "draw" and v143 - v142.Started > 4 or v_u_65 then
            if v_u_65 or (not v144 or v144.Tool ~= v142.Tool) then
                v_u_66 = nil
            else
                v_u_141(v142)
            end
        elseif v144 == nil or v144.Tool ~= v142.Tool then
            if v142.Stage ~= "draw" then
                v_u_66 = nil
            end
        else
            local v145 = v144.Definition
            if v142.Stage == "draw" then
                if v_u_16.IsDrawn() and (v143 - v142.At >= (v145.QuickDelay or 0) and not (v_u_23 or v_u_19)) then
                    local v146 = v_u_78()
                    v_u_14.QuickUsed:Fire(v142.Tool, v146)
                    v142.Stage = "used"
                    v142.At = v143
                    if not v146 then
                        v_u_141(v142)
                        return
                    end
                    if v145.HoldToThrow then
                        if v142.Held then
                            v142.Stage = "aiming"
                            return
                        end
                        if v145.OnRelease then
                            v145.OnRelease(v144.Context)
                            return
                        end
                    end
                elseif not v_u_16.IsDrawn() then
                    v142.At = v143
                    return
                end
            elseif v142.Stage == "used" and v143 - v142.At >= (v145.QuickReturn or 0.5) then
                v_u_141(v142)
            end
        end
    end
end
function v_u_14.IsSprinting() -- name: IsSprinting
    -- upvalues: (ref) v_u_23
    return v_u_23
end
function v_u_14.IsAiming() -- name: IsAiming
    -- upvalues: (ref) v_u_16
    local v148
    if v_u_16 == nil then
        v148 = false
    else
        v148 = v_u_16.IsAiming()
    end
    return v148
end
v_u_90 = function() -- name: cancelTouchSprint
    -- upvalues: (ref) v_u_22, (copy) v_u_4, (copy) v_u_119, (copy) v_u_14
    if v_u_22 and v_u_4.PreferredInput == Enum.PreferredInput.Touch then
        v_u_22 = false
        v_u_119()
        v_u_14.SprintCancelled:Fire()
    end
end
function v_u_14.SetLocked(p149) -- name: SetLocked
    -- upvalues: (ref) v_u_19, (ref) v_u_90, (ref) v_u_18, (ref) v_u_17, (ref) v_u_66, (ref) v_u_21, (ref) v_u_20, (copy) v_u_64, (ref) v_u_23, (ref) v_u_16, (copy) v_u_14
    v_u_19 = p149
    if p149 then
        v_u_90()
        if v_u_18 then
            v_u_18 = false
            local v150 = v_u_17
            if v150 ~= nil then
                if v150.Definition.OnCancel then
                    v150.Definition.OnCancel(v150.Context)
                elseif v150.Definition.OnRelease then
                    v150.Definition.OnRelease(v150.Context)
                end
            end
        end
        local v151 = v_u_66
        if v151 and v151.Stage == "aiming" then
            v_u_66 = nil
            local v152 = v_u_17
            if v152 and (v152.Tool == v151.Tool and v152.Definition.OnCancel) then
                v152.Definition.OnCancel(v152.Context)
            end
        end
        if v_u_21 then
            v_u_21 = false
            v_u_20 = false
        end
        local v153 = false
        if v153 and (v_u_64() or v_u_23) then
            v153 = false
        end
        if v_u_16.SetAiming(v153) then
            v_u_14.AimChanged:Fire(v153)
        end
    end
end
function v_u_14.ReloadPressed() -- name: ReloadPressed
    -- upvalues: (ref) v_u_17, (ref) v_u_19, (ref) v_u_90, (ref) v_u_23
    local v154 = v_u_17
    if v154 ~= nil and (not v_u_19 and v154.Definition.OnReload ~= nil) then
        v_u_90()
        if not v_u_23 then
            v154.Definition.OnReload(v154.Context)
        end
    end
end
function v_u_14.Press() -- name: Press
    -- upvalues: (ref) v_u_19, (ref) v_u_23, (ref) v_u_65, (ref) v_u_18, (ref) v_u_79, (copy) v_u_78
    if not (v_u_19 or v_u_23) then
        if v_u_65 then
            return
        end
        v_u_18 = true
        v_u_79 = not v_u_78()
    end
end
function v_u_14.Release(p155) -- name: Release
    -- upvalues: (ref) v_u_18, (ref) v_u_17
    if v_u_18 then
        v_u_18 = false
        local v156 = v_u_17
        if v156 == nil then
            return
        elseif p155 and v156.Definition.OnCancel then
            v156.Definition.OnCancel(v156.Context)
        elseif v156.Definition.OnRelease then
            v156.Definition.OnRelease(v156.Context)
        end
    else
        return
    end
end
function v_u_14.FireLatches() -- name: FireLatches
    -- upvalues: (ref) v_u_17
    local v157
    if v_u_17 == nil then
        v157 = false
    else
        v157 = v_u_17.Definition.Automatic == true and true or v_u_17.Definition.OnRelease ~= nil
    end
    return v157
end
function v_u_14.IsHolding() -- name: IsHolding
    -- upvalues: (ref) v_u_18
    return v_u_18
end
function v_u_14.HasAltUse() -- name: HasAltUse
    -- upvalues: (ref) v_u_17
    local v158
    if v_u_17 == nil then
        v158 = false
    else
        v158 = v_u_17.Definition.OnAltUse ~= nil
    end
    return v158
end
function v_u_14.CanAim() -- name: CanAim
    -- upvalues: (ref) v_u_17
    local v159
    if v_u_17 == nil then
        v159 = false
    else
        v159 = v_u_17.Definition.AimOffset ~= nil and true or v_u_17.Definition.OnAltUse ~= nil
    end
    return v159
end
function v_u_14.AltUse() -- name: AltUse
    -- upvalues: (copy) v_u_88
    v_u_88()
end
function v_u_14.QuickRelease() -- name: QuickRelease
    -- upvalues: (ref) v_u_66, (ref) v_u_17
    local v160 = v_u_66
    if v160 == nil then
        return
    else
        v160.Held = false
        if v160.Stage == "aiming" then
            local v161 = v_u_17
            local v162 = os.clock()
            v160.Stage = "used"
            v160.At = v162
            if v161 and (v161.Tool == v160.Tool and v161.Definition.OnRelease) then
                v161.Definition.OnRelease(v161.Context)
            end
        end
    end
end
function v_u_14.SetAimHeld(p163) -- name: SetAimHeld
    -- upvalues: (ref) v_u_21, (ref) v_u_20, (ref) v_u_19, (copy) v_u_64, (ref) v_u_23, (ref) v_u_16, (copy) v_u_14
    v_u_21 = false
    v_u_20 = p163
    if p163 then
        p163 = not v_u_19
    end
    if p163 and (v_u_64() or v_u_23) then
        p163 = false
    end
    if v_u_16.SetAiming(p163) then
        v_u_14.AimChanged:Fire(p163)
    end
end
function v_u_14.SetSprintHeld(p164) -- name: SetSprintHeld
    -- upvalues: (ref) v_u_22, (copy) v_u_119
    v_u_22 = p164
    v_u_119()
end
function v_u_14.Init(p165) -- name: Init
    -- upvalues: (ref) v_u_16, (copy) v_u_7, (copy) v_u_11, (copy) v_u_67, (copy) v_u_15, (copy) v_u_107, (ref) v_u_17, (ref) v_u_89, (copy) v_u_2, (copy) v_u_80, (ref) v_u_18, (ref) v_u_66, (copy) v_u_141, (copy) v_u_88, (copy) v_u_13, (ref) v_u_21, (ref) v_u_20, (copy) v_u_64, (ref) v_u_23, (copy) v_u_14, (ref) v_u_19, (copy) v_u_9, (copy) v_u_10, (ref) v_u_22, (copy) v_u_3, (copy) v_u_119, (copy) v_u_4, (copy) v_u_147, (ref) v_u_79, (copy) v_u_78
    v_u_16 = p165
    v_u_7.Init()
    for v166, v167 in v_u_11.Guns do
        local v168 = v_u_7.ById(v166)
        if not v168 or (v168.Channeled or v168.Cooldown ~= v167.FireInterval) then
            continue
        end
        v_u_67[v166] = v167
    end
    v_u_15.CharacterAdded:Connect(v_u_107)
    v_u_15.CharacterRemoving:Connect(function()
        -- upvalues: (ref) v_u_17, (ref) v_u_89
        if v_u_17 then
            v_u_89(v_u_17.Tool)
        end
    end)
    if v_u_15.Character then
        v_u_107(v_u_15.Character)
    end
    local v169 = v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay"):WaitForChild("Fire")
    v169.Pressed:Connect(v_u_80)
    local v_u_170 = v169.Parent
    v_u_170:GetPropertyChangedSignal("Enabled"):Connect(function()
        -- upvalues: (copy) v_u_170, (ref) v_u_18, (ref) v_u_17, (ref) v_u_66, (ref) v_u_141
        if not v_u_170.Enabled then
            if v_u_18 then
                v_u_18 = false
                local v171 = v_u_17
                if v171 ~= nil then
                    if v171.Definition.OnCancel then
                        v171.Definition.OnCancel(v171.Context)
                    elseif v171.Definition.OnRelease then
                        v171.Definition.OnRelease(v171.Context)
                    end
                end
            end
            local v172 = v_u_66
            if v172 and v172.Stage == "aiming" then
                v_u_66 = nil
                local v173 = v_u_17
                if v173 and (v173.Tool == v172.Tool and v173.Definition.OnCancel) then
                    v173.Definition.OnCancel(v173.Context)
                end
            end
            local v174 = v_u_66
            if v174 and (v174.Stage == "draw" and v174.Held) then
                v_u_141(v174)
            end
        end
    end)
    v169.Released:Connect(function()
        -- upvalues: (copy) v_u_170, (ref) v_u_18, (ref) v_u_17, (ref) v_u_66, (ref) v_u_141
        if v_u_170.Enabled then
            if not v_u_18 then
                return
            end
            v_u_18 = false
            local v175 = v_u_17
            if v175 == nil then
                return
            end
            if v175.Definition.OnRelease then
                v175.Definition.OnRelease(v175.Context)
                return
            end
        else
            if v_u_18 then
                v_u_18 = false
                local v176 = v_u_17
                if v176 ~= nil then
                    if v176.Definition.OnCancel then
                        v176.Definition.OnCancel(v176.Context)
                    elseif v176.Definition.OnRelease then
                        v176.Definition.OnRelease(v176.Context)
                    end
                end
            end
            local v177 = v_u_66
            if v177 and v177.Stage == "aiming" then
                v_u_66 = nil
                local v178 = v_u_17
                if v178 and (v178.Tool == v177.Tool and v178.Definition.OnCancel) then
                    v178.Definition.OnCancel(v178.Context)
                end
            end
            local v179 = v_u_66
            if v179 and (v179.Stage == "draw" and v179.Held) then
                v_u_141(v179)
            end
        end
    end)
    local v180 = v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay"):WaitForChild("Aim")
    v180.Pressed:Connect(function()
        -- upvalues: (ref) v_u_17, (ref) v_u_88, (ref) v_u_13, (ref) v_u_21, (ref) v_u_20, (ref) v_u_64, (ref) v_u_23, (ref) v_u_16, (ref) v_u_14, (ref) v_u_19
        if v_u_17 and v_u_17.Definition.OnAltUse then
            v_u_88()
        else
            if v_u_13.AimToggle() then
                if v_u_21 then
                    if v_u_21 then
                        v_u_21 = false
                        v_u_20 = false
                    end
                    local v181 = false
                    if v181 and (v_u_64() or v_u_23) then
                        v181 = false
                    end
                    if v_u_16.SetAiming(v181) then
                        v_u_14.AimChanged:Fire(v181)
                    end
                    return
                end
                if v_u_19 or v_u_17 == nil then
                    return
                end
                v_u_21 = true
            end
            v_u_20 = true
            if not v_u_19 then
                local v182 = true
                if v182 and (v_u_64() or v_u_23) then
                    v182 = false
                end
                if v_u_16.SetAiming(v182) then
                    v_u_14.AimChanged:Fire(v182)
                end
            end
        end
    end)
    v180.Released:Connect(function()
        -- upvalues: (ref) v_u_21, (ref) v_u_20, (ref) v_u_64, (ref) v_u_23, (ref) v_u_16, (ref) v_u_14
        if not v_u_21 then
            v_u_20 = false
            local v183 = false
            if v183 and (v_u_64() or v_u_23) then
                v183 = false
            end
            if v_u_16.SetAiming(v183) then
                v_u_14.AimChanged:Fire(v183)
            end
        end
    end)
    v_u_13.Changed:Connect(function(p184)
        -- upvalues: (ref) v_u_13, (ref) v_u_21, (ref) v_u_20, (ref) v_u_64, (ref) v_u_23, (ref) v_u_16, (ref) v_u_14
        if p184 == "AimToggle" and not v_u_13.AimToggle() then
            local v185
            if v_u_21 then
                v_u_21 = false
                v_u_20 = false
                v185 = true
            else
                v185 = false
            end
            if v185 then
                local v186 = false
                if v186 and (v_u_64() or v_u_23) then
                    v186 = false
                end
                if v_u_16.SetAiming(v186) then
                    v_u_14.AimChanged:Fire(v186)
                end
            end
        end
    end)
    local function v189() -- name: onReloadState
        -- upvalues: (ref) v_u_64, (ref) v_u_23, (ref) v_u_16, (ref) v_u_14, (ref) v_u_20, (ref) v_u_19, (ref) v_u_17
        if v_u_64() then
            local v187 = false
            if v187 and (v_u_64() or v_u_23) then
                v187 = false
            end
            if v_u_16.SetAiming(v187) then
                v_u_14.AimChanged:Fire(v187)
                return
            end
        elseif v_u_20 and (not v_u_19 and v_u_17) then
            local v188 = true
            if v188 and (v_u_64() or v_u_23) then
                v188 = false
            end
            if v_u_16.SetAiming(v188) then
                v_u_14.AimChanged:Fire(v188)
            end
        end
    end
    v_u_9.AmmoChanged:Connect(v189)
    v_u_9.RocketChanged:Connect(v189)
    v_u_9.FuelChanged:Connect(v189)
    v_u_9.GrenadeChanged:Connect(v189)
    v_u_10.Changed:Connect(v189)
    v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay"):WaitForChild("Reload").Pressed:Connect(v_u_14.ReloadPressed)
    local v190 = v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay"):WaitForChild("Sprint")
    v190.Pressed:Connect(function()
        -- upvalues: (ref) v_u_22
        v_u_22 = true
    end)
    v190.Released:Connect(function()
        -- upvalues: (ref) v_u_22
        v_u_22 = false
    end)
    v_u_3.RenderStepped:Connect(v_u_119)
    v_u_4.WindowFocusReleased:Connect(function()
        -- upvalues: (ref) v_u_66, (ref) v_u_17, (ref) v_u_18, (ref) v_u_4, (ref) v_u_22, (ref) v_u_20, (ref) v_u_21, (ref) v_u_64, (ref) v_u_23, (ref) v_u_16, (ref) v_u_14
        local v191 = v_u_66
        if v191 and v191.Stage == "aiming" then
            v_u_66 = nil
            local v192 = v_u_17
            if v192 and (v192.Tool == v191.Tool and v192.Definition.OnCancel) then
                v192.Definition.OnCancel(v192.Context)
            end
        end
        if v_u_18 then
            v_u_18 = false
            local v193 = v_u_17
            if v193 ~= nil then
                if v193.Definition.OnCancel then
                    v193.Definition.OnCancel(v193.Context)
                elseif v193.Definition.OnRelease then
                    v193.Definition.OnRelease(v193.Context)
                end
            end
        end
        if v_u_4.PreferredInput ~= Enum.PreferredInput.Touch then
            v_u_22 = false
            if v_u_20 and not v_u_21 then
                v_u_20 = false
                local v194 = false
                if v194 and (v_u_64() or v_u_23) then
                    v194 = false
                end
                if v_u_16.SetAiming(v194) then
                    v_u_14.AimChanged:Fire(v194)
                end
            end
        end
    end)
    local v195 = v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay"):FindFirstChild("Gadget")
    if v195 then
        v195.Pressed:Connect(v_u_14.QuickUse)
        v195.Released:Connect(function()
            -- upvalues: (copy) v_u_170, (ref) v_u_66, (ref) v_u_17, (ref) v_u_18, (ref) v_u_141
            if v_u_170.Enabled then
                local v196 = v_u_66
                if v196 == nil then
                    return
                end
                v196.Held = false
                if v196.Stage ~= "aiming" then
                    return
                end
                local v197 = v_u_17
                local v198 = os.clock()
                v196.Stage = "used"
                v196.At = v198
                if v197 and (v197.Tool == v196.Tool and v197.Definition.OnRelease) then
                    v197.Definition.OnRelease(v197.Context)
                    return
                end
            else
                if v_u_18 then
                    v_u_18 = false
                    local v199 = v_u_17
                    if v199 ~= nil then
                        if v199.Definition.OnCancel then
                            v199.Definition.OnCancel(v199.Context)
                        elseif v199.Definition.OnRelease then
                            v199.Definition.OnRelease(v199.Context)
                        end
                    end
                end
                local v200 = v_u_66
                if v200 and v200.Stage == "aiming" then
                    v_u_66 = nil
                    local v201 = v_u_17
                    if v201 and (v201.Tool == v200.Tool and v201.Definition.OnCancel) then
                        v201.Definition.OnCancel(v201.Context)
                    end
                end
                local v202 = v_u_66
                if v202 and (v202.Stage == "draw" and v202.Held) then
                    v_u_141(v202)
                end
            end
        end)
    end
    v_u_3.Heartbeat:Connect(v_u_147)
    v_u_3.Heartbeat:Connect(function()
        -- upvalues: (ref) v_u_17, (ref) v_u_18, (ref) v_u_79, (ref) v_u_78
        local v203 = v_u_17
        if v_u_18 and (v203 and (v203.Definition.Automatic or v_u_79)) and v_u_78() then
            v_u_79 = false
        end
    end)
end
return v_u_14
