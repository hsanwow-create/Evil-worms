local v_u_1 = game:GetService("CollectionService")
local v_u_2 = game:GetService("RunService")
local v_u_3 = require(script.Settings)
local v4 = require(script.VectorMap)
local v_u_5 = Instance.new("BindableEvent")
local v_u_6 = Instance.new("BindableEvent")
local v_u_7 = Instance.new("BindableEvent")
local v_u_8 = Instance.new("BindableEvent")
local v_u_9 = Instance.new("BindableEvent")
return {
    ["RenderDistance"] = 150,
    ["MaxRefreshRate"] = 0.016666666666666666,
    ["SharedSettings"] = nil,
    ["ObjectMetadata"] = nil,
    ["VectorMap"] = nil,
    ["Handled"] = 0,
    ["Active"] = 0,
    ["_partList"] = nil,
    ["_cframeList"] = nil,
    ["ObjectShakeAdded"] = nil,
    ["ObjectShakeRemoved"] = nil,
    ["ObjectShakeUpdated"] = nil,
    ["Paused"] = nil,
    ["Resumed"] = nil,
    ["SharedSettings"] = v_u_3.new(script),
    ["ObjectMetadata"] = {},
    ["VectorMap"] = v4.new(),
    ["_partList"] = table.create(500),
    ["_cframeList"] = table.create(500),
    ["ObjectShakeAdded"] = v_u_5.Event,
    ["ObjectShakeRemoved"] = v_u_6.Event,
    ["ObjectShakeUpdated"] = v_u_7.Event,
    ["Paused"] = v_u_8.Event,
    ["Resumed"] = v_u_9.Event,
    ["Connect"] = function(p_u_10, p11, p12) -- name: Connect
        local v_u_13 = p_u_10[p11]
        local v14 = typeof(v_u_13) == "function"
        local v15 = "Unknown function: " .. p11
        assert(v14, v15)
        return p12:Connect(function(...)
            -- upvalues: (copy) v_u_13, (copy) p_u_10
            return v_u_13(p_u_10, ...)
        end)
    end,
    ["AddObjectShake"] = function(p16, p17, p18) -- name: AddObjectShake
        -- upvalues: (copy) v_u_3, (copy) v_u_5
        if typeof(p17) == "Instance" then
            if p17:IsA("BasePart") or p17:IsA("Bone") then
                local v19 = p16.ObjectMetadata
                if not v19[p17] then
                    p16.Handled = p16.Handled + 1
                    local v20 = {}
                    local v21 = p16.VectorMap
                    local v22
                    if p17:IsA("Bone") then
                        v22 = p17.WorldPosition
                    else
                        v22 = p17.Position
                    end
                    v20.ChunkKey = v21:AddObject(v22, p17)
                    v20.Settings = v_u_3.new(p17)
                    v20.Seed = math.random(5000) * 0.32
                    local v23
                    if p17:IsA("Bone") then
                        v23 = p17.WorldCFrame
                    else
                        v23 = p17.CFrame
                    end
                    v20.Origin = v23
                    v20.LastUpdate = os.clock()
                    v19[p17] = v20
                    if p18 then
                        p16:UpdateObjectSettings(p17, p18)
                    end
                    v_u_5:Fire(p17)
                end
            else
                return
            end
        else
            return
        end
    end,
    ["RemoveObjectShake"] = function(p24, p25) -- name: RemoveObjectShake
        -- upvalues: (copy) v_u_6
        if typeof(p25) == "Instance" then
            local v26 = p24.ObjectMetadata
            local v27 = v26[p25]
            if v27 then
                p24.Handled = p24.Handled - 1
                v26[p25] = nil
                v27.Settings:Destroy()
                p24.VectorMap:RemoveObject(v27.ChunkKey, p25)
                if p25:IsA("BasePart") then
                    p25.CFrame = v27.Origin
                elseif p25:IsA("Bone") then
                    p25.WorldCFrame = v27.Origin
                end
            end
            v_u_6:Fire(p25)
        end
    end,
    ["Update"] = function(p28, p29) -- name: Update
        debug.profilebegin("WindShake")
        local v_u_30 = 0
        debug.profilebegin("Update")
        local v_u_31 = os.clock()
        local v_u_32 = p29 * 3
        local v33 = p29 * 5
        local v_u_34 = math.min(1, v33)
        local v_u_35 = 0
        local v_u_36 = p28._partList
        local v_u_37 = p28._cframeList
        table.clear(v_u_36)
        table.clear(v_u_37)
        local v_u_38 = p28.ObjectMetadata
        local v39 = workspace.CurrentCamera
        local v_u_40 = v39.CFrame.Position
        local v_u_41 = p28.RenderDistance
        local v_u_42 = p28.MaxRefreshRate
        local v43 = p28.SharedSettings
        local v_u_44 = v43.WindPower
        local v_u_45 = v43.WindSpeed
        local v_u_46 = v43.WindDirection
        p28.VectorMap:ForEachObjectInView(v39, v_u_41, function(p47, p48)
            -- upvalues: (copy) v_u_38, (copy) v_u_40, (copy) v_u_41, (copy) v_u_32, (copy) v_u_42, (copy) v_u_31, (ref) v_u_30, (copy) v_u_46, (copy) v_u_44, (copy) v_u_45, (copy) v_u_34, (ref) v_u_35, (copy) v_u_36, (copy) v_u_37
            local v49 = v_u_38[p48]
            local v50 = v49.LastUpdate or 0
            local v51 = p47 == "Bone"
            local v52
            if v51 then
                v52 = p48.WorldCFrame
            else
                v52 = p48.CFrame
            end
            local v53 = (v_u_40 - v52.Position).Magnitude / v_u_41
            local v54 = v53 * v53
            local v55 = 1 / math.random(60, 120)
            if v_u_32 * v54 + v_u_42 >= v_u_31 - v50 + v55 then
                return
            else
                v49.LastUpdate = v_u_31
                v_u_30 = v_u_30 + 1
                local v56 = v49.Settings
                local v57 = v56.WindDirection or v_u_46
                if v57.Magnitude < 0.00001 then
                    return
                else
                    local v58 = (v56.WindPower or v_u_44) * 0.2
                    if v58 < 0.00001 then
                        return
                    else
                        local v59 = v_u_31 * ((v56.WindSpeed or v_u_45) * 0.08)
                        if v59 < 0.00001 then
                            return
                        else
                            local v60 = v49.Seed
                            local v61 = (math.noise(v59, 0, v60) + 0.4) * v58
                            local v62 = v_u_34 + v54
                            local v63 = math.clamp(v62, 0.1, 0.5)
                            local v64 = v58 / 3
                            local v65 = v49.Origin * (v56.PivotOffset or CFrame.identity)
                            local v66 = v65:VectorToObjectSpace(v57)
                            if v51 then
                                p48.Transform = p48.Transform:Lerp(CFrame.fromAxisAngle(v66:Cross(Vector3.new(0, 1, 0)), -v61) * CFrame.Angles(math.noise(v60, 0, v59) * v64, math.noise(v60, v59, 0) * v64, math.noise(v59, v60, 0) * v64) + v66 * v61 * v58, v63)
                            else
                                v_u_35 = v_u_35 + 1
                                v_u_36[v_u_35] = p48
                                v_u_37[v_u_35] = v52:Lerp(v65 * CFrame.fromAxisAngle(v66:Cross(Vector3.new(0, 1, 0)), -v61) * CFrame.Angles(math.noise(v60, 0, v59) * v64, math.noise(v60, v59, 0) * v64, math.noise(v59, v60, 0) * v64) * (v56.PivotOffsetInverse or CFrame.identity) + v57 * v61 * (v58 * 2), v63)
                            end
                        end
                    end
                end
            end
        end)
        p28.Active = v_u_30
        debug.profileend()
        workspace:BulkMoveTo(v_u_36, v_u_37, Enum.BulkMoveMode.FireCFrameChanged)
        debug.profileend()
    end,
    ["Pause"] = function(p67) -- name: Pause
        -- upvalues: (copy) v_u_8
        if p67.UpdateConnection then
            p67.UpdateConnection:Disconnect()
            p67.UpdateConnection = nil
        end
        p67.Active = 0
        p67.Running = false
        v_u_8:Fire()
    end,
    ["Resume"] = function(p68) -- name: Resume
        -- upvalues: (copy) v_u_2, (copy) v_u_9
        if not p68.Running then
            p68.Running = true
            p68.UpdateConnection = p68:Connect("Update", v_u_2.Heartbeat)
            v_u_9:Fire()
        end
    end,
    ["Init"] = function(p_u_69, p70) -- name: Init
        -- upvalues: (copy) v_u_1
        if not p_u_69.Initialized then
            local v71 = script:GetAttribute("WindPower")
            local v72 = script:GetAttribute("WindSpeed")
            local v73 = script:GetAttribute("WindDirection")
            if typeof(v71) ~= "number" then
                script:SetAttribute("WindPower", 0.5)
            end
            if typeof(v72) ~= "number" then
                script:SetAttribute("WindSpeed", 20)
            end
            if typeof(v73) ~= "Vector3" then
                script:SetAttribute("WindDirection", Vector3.new(0.5, 0, 0.5))
            end
            p_u_69:Cleanup()
            p_u_69.Initialized = true
            p_u_69.AddedConnection = p_u_69:Connect("AddObjectShake", (v_u_1:GetInstanceAddedSignal("WindShake")))
            p_u_69.RemovedConnection = p_u_69:Connect("RemoveObjectShake", (v_u_1:GetInstanceRemovedSignal("WindShake")))
            for _, v74 in v_u_1:GetTagged("WindShake") do
                p_u_69:AddObjectShake(v74)
            end
            if p70 and p70.MatchWorkspaceWind then
                p_u_69:MatchWorkspaceWind()
                p_u_69.WorkspaceWindConnection = workspace:GetPropertyChangedSignal("GlobalWind"):Connect(function()
                    -- upvalues: (copy) p_u_69
                    p_u_69:MatchWorkspaceWind()
                end)
            end
            p_u_69:Resume()
        end
    end,
    ["Cleanup"] = function(p75) -- name: Cleanup
        if p75.Initialized then
            p75:Pause()
            if p75.AddedConnection then
                p75.AddedConnection:Disconnect()
                p75.AddedConnection = nil
            end
            if p75.RemovedConnection then
                p75.RemovedConnection:Disconnect()
                p75.RemovedConnection = nil
            end
            if p75.WorkspaceWindConnection then
                p75.WorkspaceWindConnection:Disconnect()
                p75.WorkspaceWindConnection = nil
            end
            local v76 = p75.ObjectMetadata
            table.clear(v76)
            p75.VectorMap:ClearAll()
            p75.Handled = 0
            p75.Active = 0
            p75.Initialized = false
        end
    end,
    ["UpdateObjectSettings"] = function(p77, p78, p79) -- name: UpdateObjectSettings
        -- upvalues: (copy) v_u_7
        if typeof(p78) == "Instance" then
            if typeof(p79) == "table" then
                if p77.ObjectMetadata[p78] or p78 == script then
                    for v80, v81 in p79 do
                        p78:SetAttribute(v80, v81)
                    end
                    v_u_7:Fire(p78)
                end
            else
                return
            end
        else
            return
        end
    end,
    ["UpdateAllObjectSettings"] = function(p82, p83) -- name: UpdateAllObjectSettings
        -- upvalues: (copy) v_u_7
        if typeof(p83) == "table" then
            for v84, _ in p82.ObjectMetadata do
                for v85, v86 in p83 do
                    v84:SetAttribute(v85, v86)
                end
                v_u_7:Fire(v84)
            end
        end
    end,
    ["SetDefaultSettings"] = function(p87, p88) -- name: SetDefaultSettings
        p87:UpdateObjectSettings(script, p88)
    end,
    ["MatchWorkspaceWind"] = function(p89) -- name: MatchWorkspaceWind
        local v90 = workspace.GlobalWind
        local v91 = v90.Unit
        local v92 = v90.Magnitude
        local v93, v94
        if v92 > 0 then
            v93 = v92 <= 1 and 0.3 or math.log10(v92) + 0.2
            if v92 < 100 then
                v94 = v92 * 1.2 + 5
            else
                v94 = 125
            end
        else
            v94 = 0
            v93 = 0
        end
        p89:SetDefaultSettings({
            ["WindDirection"] = v91,
            ["WindSpeed"] = v94,
            ["WindPower"] = v93
        })
    end
}
