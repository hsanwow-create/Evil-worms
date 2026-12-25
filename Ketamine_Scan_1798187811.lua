local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v4 = {}
local v_u_5 = v1.LocalPlayer
local v_u_6 = v_u_2:IsStudio()
local v_u_7 = UserSettings():GetService("UserGameSettings")
local v_u_8 = v_u_7.RotationType
local v_u_9 = false
local v_u_10 = false
local v_u_11 = (1 / 0)
local v_u_12 = false
local v_u_13 = (-1 / 0)
local v_u_14 = 0
local v_u_15 = false
local v_u_16 = nil
local v_u_17 = nil
local v_u_18 = 0
local v_u_19 = false
local v_u_20 = {}
local v_u_21 = 9
local v_u_22 = (-1 / 0)
local v_u_23 = nil
local v_u_24 = 0
local v_u_25 = 9
local v_u_26 = RaycastParams.new()
v_u_26.FilterType = Enum.RaycastFilterType.Exclude
local v_u_27 = {}
local v_u_28 = { "WormSwarm_Local", "CombatFX" }
local v_u_29 = true
local v_u_30 = nil
local v_u_31 = 0
local v_u_32 = -1
local function v_u_42(p33) -- name: buildExclude
    -- upvalues: (ref) v_u_29, (ref) v_u_30, (copy) v_u_27, (copy) v_u_28, (ref) v_u_31, (ref) v_u_32, (copy) v_u_26
    if v_u_29 or p33 ~= v_u_30 then
        v_u_29 = false
        v_u_30 = p33
        local v34 = v_u_27
        table.clear(v34)
        local v35 = v_u_27
        table.insert(v35, p33)
        for _, v36 in v_u_28 do
            local v37 = workspace:FindFirstChild(v36)
            if not v37 then
                continue
            end
            local v38 = v_u_27
            table.insert(v38, v37)
        end
        for _, v39 in workspace.CurrentCamera:GetChildren() do
            local v40 = v_u_27
            table.insert(v40, v39)
        end
        v_u_31 = #v_u_27
        v_u_32 = -1
    else
        for v41 = #v_u_27, v_u_31 + 1, -1 do
            v_u_27[v41] = nil
        end
    end
    if v_u_32 ~= v_u_31 then
        v_u_26.FilterDescendantsInstances = v_u_27
        v_u_32 = v_u_31
    end
end
local function v_u_52(p43, p44) -- name: firstBlock
    -- upvalues: (copy) v_u_26, (copy) v_u_27, (ref) v_u_32
    local v45 = workspace:Raycast(p43, p44, v_u_26)
    for _ = 1, 4 do
        if v45 == nil then
            break
        end
        local v46 = v45.Instance
        local v47 = not v46:IsA("Terrain") and v46:IsA("BasePart")
        if v47 then
            if v46.Transparency < 0.25 then
                v47 = v46.CanCollide
            else
                v47 = false
            end
        end
        if v47 then
            break
        end
        local v48 = v_u_27
        local v49 = v45.Instance
        table.insert(v48, v49)
        v_u_26.FilterDescendantsInstances = v_u_27
        v_u_32 = #v_u_27
        v45 = workspace:Raycast(p43, p44, v_u_26)
    end
    if v45 then
        local v50 = v45.Instance
        local v51 = not v50:IsA("Terrain") and v50:IsA("BasePart")
        if v51 then
            if v50.Transparency < 0.25 then
                v51 = v50.CanCollide
            else
                v51 = false
            end
        end
        if v51 then
            return v45
        end
    end
    return nil
end
local function v_u_56() -- name: pinLock
    -- upvalues: (ref) v_u_16, (copy) v_u_20, (copy) v_u_5, (ref) v_u_22
    local v53 = v_u_16
    if v53 == nil or next(v_u_20) ~= nil then
        return
    end
    local v54 = v_u_5.CameraMinZoomDistance - v53
    if math.abs(v54) > 0.01 then
        v_u_22 = os.clock()
        if v_u_5.CameraMaxZoomDistance < v53 then
            v_u_5.CameraMaxZoomDistance = v53
            v_u_5.CameraMinZoomDistance = v53
            return
        end
        v_u_5.CameraMinZoomDistance = v53
        v_u_5.CameraMaxZoomDistance = v53
        return
    else
        local v55 = v_u_5.CameraMaxZoomDistance - v53
        if math.abs(v55) > 0.01 then
            v_u_22 = os.clock()
            if v_u_5.CameraMaxZoomDistance < v53 then
                v_u_5.CameraMaxZoomDistance = v53
                v_u_5.CameraMinZoomDistance = v53
                return
            end
            v_u_5.CameraMinZoomDistance = v53
            v_u_5.CameraMaxZoomDistance = v53
        end
    end
end
local function v_u_75(p57) -- name: step
    -- upvalues: (copy) v_u_5, (ref) v_u_17, (ref) v_u_18, (ref) v_u_16, (copy) v_u_20, (ref) v_u_22, (ref) v_u_9, (copy) v_u_3, (copy) v_u_8, (copy) v_u_7, (ref) v_u_12, (copy) v_u_42, (copy) v_u_52, (ref) v_u_15
    local v58 = v_u_5.Character
    local v59
    if v58 then
        v59 = v58:FindFirstChildOfClass("Humanoid")
    else
        v59 = v58
    end
    if v58 == nil or v59 == nil then
        if v_u_17 then
            v_u_18 = v_u_18 + 1
            if v_u_17 ~= nil then
                v_u_17 = nil
                if v_u_16 == nil and next(v_u_20) == nil then
                    v_u_22 = os.clock()
                    if v_u_5.CameraMaxZoomDistance < 0.5 then
                        v_u_5.CameraMaxZoomDistance = 14
                        v_u_5.CameraMinZoomDistance = 0.5
                    else
                        v_u_5.CameraMinZoomDistance = 0.5
                        v_u_5.CameraMaxZoomDistance = 14
                    end
                end
            end
        end
        if v_u_9 then
            v_u_3.MouseBehavior = Enum.MouseBehavior.Default
            local v60 = v_u_8
            if v_u_7.RotationType ~= v60 then
                v_u_7.RotationType = v60
            end
        end
        v_u_9 = false
    else
        local v61 = workspace.CurrentCamera
        local v62 = v59.Health > 0 and v58:FindFirstChildOfClass("Tool") ~= nil and not v58:GetAttribute("WormBallCaught")
        if v62 then
            v62 = not v58:GetAttribute("WormSnakeSqueezed")
        end
        local v63 = v62 and not v_u_12
        if v63 then
            v63 = v61.CameraType == Enum.CameraType.Custom
        end
        local v64 = v59.CameraOffset
        local v65 = p57 * 10
        local v66 = v64:Lerp(v63 and Vector3.new(1.9, 0.35, 0) or Vector3.new(0, 0, 0), (math.min(1, v65)))
        if v63 and v66.Magnitude > 0.05 then
            local v67 = v58:FindFirstChild("Head")
            local v68 = v58:FindFirstChild("HumanoidRootPart")
            if v67 and v68 then
                v_u_42(v58)
                local v69 = v68.CFrame:VectorToWorldSpace(v66)
                local v70 = v69.Magnitude
                local v71 = v_u_52(v67.Position, v69.Unit * (v70 + 0.6))
                if v71 then
                    local v72 = v71.Distance - 0.6
                    v66 = v66 * (math.max(0, v72) / v70)
                end
            end
        end
        v59.CameraOffset = v66
        if v63 and v_u_15 then
            v_u_3.MouseBehavior = Enum.MouseBehavior.Default
        elseif v63 then
            v_u_3.MouseBehavior = Enum.MouseBehavior.LockCenter
            local v73 = Enum.RotationType.CameraRelative
            if v_u_7.RotationType ~= v73 then
                v_u_7.RotationType = v73
            end
        elseif v_u_9 then
            v_u_3.MouseBehavior = Enum.MouseBehavior.Default
            local v74 = v_u_8
            if v_u_7.RotationType ~= v74 then
                v_u_7.RotationType = v74
            end
        end
        v_u_9 = v63
    end
end
local function v_u_88() -- name: unclip
    -- upvalues: (ref) v_u_11, (ref) v_u_16, (ref) v_u_12, (copy) v_u_5, (copy) v_u_42, (copy) v_u_52, (ref) v_u_21, (ref) v_u_13, (ref) v_u_25, (ref) v_u_14, (ref) v_u_23, (copy) v_u_20, (copy) v_u_6, (ref) v_u_9
    local v76 = workspace.CurrentCamera
    local v77 = v76.CFrame
    v_u_11 = (v77.Position - v76.Focus.Position).Magnitude
    local v78 = os.clock()
    local v79 = v76.CameraType == Enum.CameraType.Custom
    local v80 = false
    if v_u_16 == nil and (not v_u_12 and (v79 and v_u_5.Character)) then
        local v81 = v76.Focus.Position
        local v82 = v77.Position - v81
        if v82.Magnitude > 0.1 then
            v_u_42(v_u_5.Character)
            if v_u_52(v81, v82.Unit * (v82.Magnitude + 1.5)) == nil then
                v_u_21 = v_u_11
                v80 = true
                if v78 - v_u_13 > 1 and v_u_11 >= 4 then
                    v_u_25 = v_u_11
                end
            end
        end
    end
    if v78 - v_u_13 < 1 and v79 then
        local v83
        if v_u_14 < 0 then
            v83 = false
        else
            v83 = v_u_11 < 0.8
        end
        v_u_12 = v83
        v_u_23 = nil
    elseif v_u_16 == nil and (next(v_u_20) == nil and (v79 and (v_u_5.Character and not (v_u_6 and v_u_5:GetAttribute("CamSelfHealOff"))))) then
        if v_u_12 then
            v80 = v_u_11 > 2.4000000000000004
        elseif v80 then
            v80 = v_u_11 < 0.8
        end
        if v80 then
            v_u_23 = v_u_23 or v78
            if v78 - v_u_23 >= 0.5 then
                v_u_12 = not v_u_12
                v_u_23 = nil
            end
        else
            v_u_23 = nil
        end
    else
        v_u_23 = nil
    end
    if v_u_9 then
        local v84 = v_u_5.Character
        local v85
        if v84 then
            v85 = v84:FindFirstChild("Head")
        else
            v85 = v84
        end
        if v84 == nil or v85 == nil then
            return
        else
            local v86 = v77.Position - v85.Position
            if v86.Magnitude >= 0.1 then
                v_u_42(v84)
                local v87 = v_u_52(v85.Position, v86)
                if v87 then
                    v76.CFrame = CFrame.new(v87.Position - v86.Unit * 0.4) * v77.Rotation
                end
            end
        end
    else
        return
    end
end
function v4.SetCursorFree(p89) -- name: SetCursorFree
    -- upvalues: (ref) v_u_15
    v_u_15 = p89
end
function v4.IsFirstPerson() -- name: IsFirstPerson
    -- upvalues: (ref) v_u_12
    return v_u_12
end
function v4.IsActive() -- name: IsActive
    -- upvalues: (ref) v_u_9
    return v_u_9
end
function v4.SetZoomLocked(p90) -- name: SetZoomLocked
    -- upvalues: (ref) v_u_16, (ref) v_u_12, (ref) v_u_21, (ref) v_u_13, (copy) v_u_20, (copy) v_u_5, (ref) v_u_22
    if p90 == (v_u_16 ~= nil) then
        return
    end
    if p90 then
        local v91
        if v_u_12 then
            v91 = 0.5
        else
            local v92 = v_u_21
            v91 = math.clamp(v92, 1.3, 14)
        end
        local v93 = v91 * 100 + 0.5
        v_u_16 = math.floor(v93) / 100
        v_u_13 = (-1 / 0)
        local v94 = v_u_16
        if v94 == nil then
            return
        else
            if next(v_u_20) ~= nil then
                return
            end
            local v95 = v_u_5.CameraMinZoomDistance - v94
            if math.abs(v95) > 0.01 then
                v_u_22 = os.clock()
                if v_u_5.CameraMaxZoomDistance < v94 then
                    v_u_5.CameraMaxZoomDistance = v94
                    v_u_5.CameraMinZoomDistance = v94
                else
                    v_u_5.CameraMinZoomDistance = v94
                    v_u_5.CameraMaxZoomDistance = v94
                end
            else
                local v96 = v_u_5.CameraMaxZoomDistance - v94
                if math.abs(v96) > 0.01 then
                    v_u_22 = os.clock()
                    if v_u_5.CameraMaxZoomDistance < v94 then
                        v_u_5.CameraMaxZoomDistance = v94
                        v_u_5.CameraMinZoomDistance = v94
                    else
                        v_u_5.CameraMinZoomDistance = v94
                        v_u_5.CameraMaxZoomDistance = v94
                    end
                else
                    return
                end
            end
        end
    else
        v_u_16 = nil
        if next(v_u_20) == nil then
            v_u_22 = os.clock()
            if v_u_5.CameraMaxZoomDistance < 0.5 then
                v_u_5.CameraMaxZoomDistance = 14
                v_u_5.CameraMinZoomDistance = 0.5
                return
            end
            v_u_5.CameraMinZoomDistance = 0.5
            v_u_5.CameraMaxZoomDistance = 14
        end
        return
    end
end
function v4.IsZoomLocked() -- name: IsZoomLocked
    -- upvalues: (ref) v_u_16
    return v_u_16 ~= nil
end
function v4.SetFiring(p97) -- name: SetFiring
    -- upvalues: (ref) v_u_18, (ref) v_u_17, (ref) v_u_16, (copy) v_u_20, (copy) v_u_5, (ref) v_u_12, (ref) v_u_19, (ref) v_u_21, (ref) v_u_13, (ref) v_u_22
    v_u_18 = v_u_18 + 1
    if p97 then
        if v_u_17 or (v_u_16 or (next(v_u_20) ~= nil or v_u_5.Character == nil)) then
            return
        else
            local v98
            if v_u_12 or v_u_19 then
                v98 = 0.5
            else
                local v99 = v_u_21
                v98 = math.clamp(v99, 1.3, 14)
            end
            local v100 = v98 * 100 + 0.5
            v_u_17 = math.floor(v100) / 100
            v_u_13 = (-1 / 0)
            local v101 = v_u_17
            local v102 = v_u_17
            v_u_22 = os.clock()
            if v_u_5.CameraMaxZoomDistance < v101 then
                v_u_5.CameraMaxZoomDistance = v102
                v_u_5.CameraMinZoomDistance = v101
            else
                v_u_5.CameraMinZoomDistance = v101
                v_u_5.CameraMaxZoomDistance = v102
            end
        end
    else
        if v_u_17 then
            local v_u_103 = v_u_18
            task.delay(0.3, function()
                -- upvalues: (copy) v_u_103, (ref) v_u_18, (ref) v_u_17, (ref) v_u_16, (ref) v_u_20, (ref) v_u_22, (ref) v_u_5
                if v_u_103 == v_u_18 then
                    if v_u_17 == nil then
                        return
                    end
                    v_u_17 = nil
                    if v_u_16 == nil and next(v_u_20) == nil then
                        v_u_22 = os.clock()
                        if v_u_5.CameraMaxZoomDistance < 0.5 then
                            v_u_5.CameraMaxZoomDistance = 14
                            v_u_5.CameraMinZoomDistance = 0.5
                            return
                        end
                        v_u_5.CameraMinZoomDistance = 0.5
                        v_u_5.CameraMaxZoomDistance = 14
                    end
                end
            end)
        end
        return
    end
end
function v4.SetFirstPerson(p_u_104) -- name: SetFirstPerson
    -- upvalues: (copy) v_u_5, (copy) v_u_20, (ref) v_u_16, (ref) v_u_24, (ref) v_u_25, (ref) v_u_17, (ref) v_u_12, (ref) v_u_22, (ref) v_u_13, (ref) v_u_14, (ref) v_u_11
    local v105 = workspace.CurrentCamera
    local v_u_106 = v_u_5.Character
    if next(v_u_20) ~= nil or (v_u_16 ~= nil or (v_u_106 == nil or v105.CameraType ~= Enum.CameraType.Custom)) then
        return false
    end
    v_u_24 = v_u_24 + 1
    local v_u_107 = v_u_24
    local v_u_108
    if p_u_104 then
        v_u_108 = 0.5
    else
        local v109 = v_u_25
        local v110 = math.clamp(v109, 4, 14) * 100 + 0.5
        v_u_108 = math.floor(v110) / 100
    end
    if v_u_17 then
        v_u_17 = v_u_108
    end
    if not p_u_104 then
        v_u_12 = false
    end
    v_u_22 = os.clock()
    if v_u_5.CameraMaxZoomDistance < v_u_108 then
        v_u_5.CameraMaxZoomDistance = v_u_108
        v_u_5.CameraMinZoomDistance = v_u_108
    else
        v_u_5.CameraMinZoomDistance = v_u_108
        v_u_5.CameraMaxZoomDistance = v_u_108
    end
    task.spawn(function()
        -- upvalues: (copy) v_u_107, (ref) v_u_24, (ref) v_u_20, (ref) v_u_5, (copy) v_u_106, (ref) v_u_13, (ref) v_u_14, (copy) p_u_104, (ref) v_u_12, (ref) v_u_11, (copy) v_u_108, (ref) v_u_17, (ref) v_u_16, (ref) v_u_22
        local v111 = os.clock()
        while os.clock() - v111 < 1.5 and (v_u_107 == v_u_24 and (next(v_u_20) == nil and v_u_5.Character == v_u_106)) do
            v_u_13 = os.clock()
            v_u_14 = p_u_104 and 1 or -1
            if p_u_104 and (v_u_12 and v_u_11 < 0.8) or not p_u_104 and v_u_11 > v_u_108 * 0.7 then
                break
            end
            task.wait()
        end
        if v_u_107 == v_u_24 and (not v_u_17 and (v_u_16 == nil and next(v_u_20) == nil)) then
            if v_u_5.Character == v_u_106 then
                v_u_22 = os.clock()
                if v_u_5.CameraMaxZoomDistance < 0.5 then
                    v_u_5.CameraMaxZoomDistance = 14
                    v_u_5.CameraMinZoomDistance = 0.5
                    return
                end
                v_u_5.CameraMinZoomDistance = 0.5
                v_u_5.CameraMaxZoomDistance = 14
            end
        end
    end)
    return true
end
function v4.HoldZoom(p112, p113) -- name: HoldZoom
    -- upvalues: (copy) v_u_20, (ref) v_u_16, (copy) v_u_5, (ref) v_u_22
    v_u_20[p112] = p113 and true or nil
    if p113 then
        return
    else
        local v114 = v_u_16
        if v114 ~= nil then
            if next(v_u_20) ~= nil then
                return
            end
            local v115 = v_u_5.CameraMinZoomDistance - v114
            if math.abs(v115) > 0.01 then
                v_u_22 = os.clock()
                if v_u_5.CameraMaxZoomDistance < v114 then
                    v_u_5.CameraMaxZoomDistance = v114
                    v_u_5.CameraMinZoomDistance = v114
                    return
                end
                v_u_5.CameraMinZoomDistance = v114
                v_u_5.CameraMaxZoomDistance = v114
            else
                local v116 = v_u_5.CameraMaxZoomDistance - v114
                if math.abs(v116) <= 0.01 then
                    return
                end
                v_u_22 = os.clock()
                if v_u_5.CameraMaxZoomDistance < v114 then
                    v_u_5.CameraMaxZoomDistance = v114
                    v_u_5.CameraMinZoomDistance = v114
                    return
                end
                v_u_5.CameraMinZoomDistance = v114
                v_u_5.CameraMaxZoomDistance = v114
            end
        end
    end
end
function v4.Debug() -- name: Debug
    -- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_9, (ref) v_u_16, (ref) v_u_17, (ref) v_u_21, (copy) v_u_5
    return {
        ["RawZoom"] = v_u_11,
        ["FirstPerson"] = v_u_12,
        ["Active"] = v_u_9,
        ["ZoomLock"] = v_u_16,
        ["FirePin"] = v_u_17,
        ["ClearZoom"] = v_u_21,
        ["MinZoom"] = v_u_5.CameraMinZoomDistance,
        ["MaxZoom"] = v_u_5.CameraMaxZoomDistance
    }
end
function v4.Init() -- name: Init
    -- upvalues: (copy) v_u_5, (ref) v_u_16, (copy) v_u_56, (ref) v_u_22, (ref) v_u_17, (ref) v_u_13, (ref) v_u_14, (ref) v_u_12, (copy) v_u_20, (ref) v_u_10, (ref) v_u_19, (ref) v_u_24, (ref) v_u_11, (copy) v_u_3, (ref) v_u_29, (copy) v_u_28, (copy) v_u_2, (copy) v_u_75, (copy) v_u_88
    v_u_5.CameraMinZoomDistance = 0.5
    v_u_5.CameraMaxZoomDistance = 14
    for _, v117 in { "CameraMinZoomDistance", "CameraMaxZoomDistance", "CameraMode" } do
        v_u_5:GetPropertyChangedSignal(v117):Connect(function()
            -- upvalues: (ref) v_u_16, (ref) v_u_56, (ref) v_u_22, (ref) v_u_17, (ref) v_u_13, (ref) v_u_14
            if v_u_16 then
                task.defer(v_u_56)
            elseif os.clock() - v_u_22 > 0.1 and not v_u_16 then
                if v_u_17 then
                    return
                end
                v_u_13 = os.clock()
                v_u_14 = 0
            end
        end)
    end
    local function v126(p_u_118) -- name: onCharacter
        -- upvalues: (ref) v_u_16, (ref) v_u_12, (ref) v_u_20, (ref) v_u_5, (ref) v_u_22, (ref) v_u_10, (ref) v_u_19, (ref) v_u_24, (ref) v_u_13, (ref) v_u_14, (ref) v_u_11, (ref) v_u_17
        if not v_u_16 then
            if not v_u_10 then
                local v_u_119 = nil
                v_u_119 = p_u_118.ChildAdded:Connect(function(p120)
                    -- upvalues: (ref) v_u_10, (ref) v_u_119, (ref) v_u_16, (ref) v_u_20, (ref) v_u_22, (ref) v_u_5, (ref) v_u_19, (ref) v_u_24, (copy) p_u_118, (ref) v_u_13, (ref) v_u_14, (ref) v_u_12, (ref) v_u_11, (ref) v_u_17
                    if p120:IsA("Tool") and not v_u_10 then
                        v_u_10 = true
                        v_u_119:Disconnect()
                        if v_u_16 then
                            return
                        elseif next(v_u_20) == nil then
                            task.spawn(function()
                                -- upvalues: (ref) v_u_22, (ref) v_u_5, (ref) v_u_19, (ref) v_u_24, (ref) v_u_16, (ref) v_u_20, (ref) p_u_118, (ref) v_u_13, (ref) v_u_14, (ref) v_u_12, (ref) v_u_11, (ref) v_u_17
                                v_u_22 = os.clock()
                                if v_u_5.CameraMaxZoomDistance < 0.5 then
                                    v_u_5.CameraMaxZoomDistance = 0.5
                                    v_u_5.CameraMinZoomDistance = 0.5
                                else
                                    v_u_5.CameraMinZoomDistance = 0.5
                                    v_u_5.CameraMaxZoomDistance = 0.5
                                end
                                v_u_19 = true
                                local v121 = v_u_24
                                local v122 = os.clock()
                                while os.clock() - v122 < 2 and (v_u_16 == nil and (next(v_u_20) == nil and (v_u_5.Character == p_u_118 and v121 == v_u_24))) do
                                    v_u_13 = os.clock()
                                    v_u_14 = 1
                                    if v_u_12 and v_u_11 < 0.8 then
                                        break
                                    end
                                    task.wait()
                                end
                                v_u_19 = false
                                if not v_u_17 and v121 == v_u_24 then
                                    if v_u_16 == nil and next(v_u_20) == nil then
                                        if v_u_5.Character == p_u_118 then
                                            v_u_22 = os.clock()
                                            if v_u_5.CameraMaxZoomDistance < 0.5 then
                                                v_u_5.CameraMaxZoomDistance = 14
                                                v_u_5.CameraMinZoomDistance = 0.5
                                            else
                                                v_u_5.CameraMinZoomDistance = 0.5
                                                v_u_5.CameraMaxZoomDistance = 14
                                            end
                                        end
                                        v_u_5.CameraMaxZoomDistance = 14
                                    end
                                end
                            end)
                        end
                    else
                        return
                    end
                end)
            end
            v_u_12 = false
            v_u_5.CameraMinZoomDistance = 9
            task.delay(0.2, function()
                -- upvalues: (ref) v_u_16, (ref) v_u_5
                if v_u_16 == nil then
                    v_u_5.CameraMinZoomDistance = 0.5
                end
            end)
            return
        end
        v_u_12 = v_u_16 <= 0.8
        local v123 = v_u_16
        if v123 ~= nil then
            if next(v_u_20) ~= nil then
                return
            end
            local v124 = v_u_5.CameraMinZoomDistance - v123
            if math.abs(v124) > 0.01 then
                v_u_22 = os.clock()
                if v_u_5.CameraMaxZoomDistance < v123 then
                    v_u_5.CameraMaxZoomDistance = v123
                    v_u_5.CameraMinZoomDistance = v123
                    return
                end
                v_u_5.CameraMinZoomDistance = v123
                v_u_5.CameraMaxZoomDistance = v123
            else
                local v125 = v_u_5.CameraMaxZoomDistance - v123
                if math.abs(v125) <= 0.01 then
                    return
                end
                v_u_22 = os.clock()
                if v_u_5.CameraMaxZoomDistance < v123 then
                    v_u_5.CameraMaxZoomDistance = v123
                    v_u_5.CameraMinZoomDistance = v123
                    return
                end
                v_u_5.CameraMinZoomDistance = v123
                v_u_5.CameraMaxZoomDistance = v123
            end
        end
    end
    v_u_5.CharacterAdded:Connect(v126)
    if v_u_5.Character then
        task.spawn(v126, v_u_5.Character)
    end
    v_u_3.InputChanged:Connect(function(p127, p128)
        -- upvalues: (ref) v_u_16, (ref) v_u_17, (ref) v_u_13, (ref) v_u_14
        if not p128 and (p127.UserInputType == Enum.UserInputType.MouseWheel and p127.Position.Z ~= 0) then
            local v129 = p127.Position.Z > 0 and 1 or -1
            if not v_u_16 then
                if v_u_17 then
                    return
                end
                v_u_13 = os.clock()
                v_u_14 = v129
            end
        end
    end)
    v_u_3.InputBegan:Connect(function(p130, p131)
        -- upvalues: (ref) v_u_16, (ref) v_u_17, (ref) v_u_13, (ref) v_u_14
        if not p131 then
            if p130.KeyCode == Enum.KeyCode.I then
                if not v_u_16 then
                    if not v_u_17 then
                        v_u_13 = os.clock()
                        v_u_14 = 1
                    end
                end
            elseif p130.KeyCode == Enum.KeyCode.O then
                if not v_u_16 then
                    if not v_u_17 then
                        v_u_13 = os.clock()
                        v_u_14 = -1
                    end
                end
            elseif p130.KeyCode == Enum.KeyCode.ButtonR3 and not v_u_16 then
                if v_u_17 then
                    return
                end
                v_u_13 = os.clock()
                v_u_14 = 0
            end
        end
    end)
    v_u_3.TouchPinch:Connect(function(_, p132)
        -- upvalues: (ref) v_u_16, (ref) v_u_17, (ref) v_u_13, (ref) v_u_14
        if p132 > 1.01 then
            if not v_u_16 then
                if not v_u_17 then
                    v_u_13 = os.clock()
                    v_u_14 = 1
                end
            end
        elseif p132 < 0.99 and not v_u_16 then
            if v_u_17 then
                return
            end
            v_u_13 = os.clock()
            v_u_14 = -1
        end
    end)
    local v_u_133 = {}
    local function v_u_134() -- name: markDirty
        -- upvalues: (ref) v_u_29
        v_u_29 = true
    end
    local function v144() -- name: watchCamera
        -- upvalues: (copy) v_u_133, (ref) v_u_29, (copy) v_u_134
        for _, v135 in v_u_133 do
            v135:Disconnect()
        end
        local v136 = v_u_133
        table.clear(v136)
        v_u_29 = true
        local v137 = workspace.CurrentCamera
        if v137 then
            local v138 = v_u_133
            local v139 = v137.ChildAdded
            local v140 = v_u_134
            table.insert(v138, v139:Connect(v140))
            local v141 = v_u_133
            local v142 = v137.ChildRemoved
            local v143 = v_u_134
            table.insert(v141, v142:Connect(v143))
        end
    end
    v144()
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v144)
    local function v146(p145) -- name: folderChanged
        -- upvalues: (ref) v_u_28, (ref) v_u_29
        if table.find(v_u_28, p145.Name) then
            v_u_29 = true
        end
    end
    workspace.ChildAdded:Connect(v146)
    workspace.ChildRemoved:Connect(v146)
    v_u_2:BindToRenderStep("ShoulderCamera", Enum.RenderPriority.Camera.Value - 1, v_u_75)
    v_u_2:BindToRenderStep("ShoulderCameraClip", Enum.RenderPriority.Camera.Value + 1, v_u_88)
end
return v4
