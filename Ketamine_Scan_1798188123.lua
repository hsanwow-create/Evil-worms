local v_u_1 = {}
local v_u_2 = 0
local v_u_3 = -1
local v_u_4 = Vector3.new(0, 0, 0)
local v_u_5 = Vector3.new(0, 0, 1)
local v_u_6 = 0.5
local v_u_7 = 1
local v_u_8 = false
local v_u_9 = true
function v_u_1.IsEnabled() -- name: IsEnabled
    -- upvalues: (ref) v_u_9
    return v_u_9
end
function v_u_1.BeginFrame() -- name: BeginFrame
    -- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_4, (ref) v_u_5, (ref) v_u_7, (ref) v_u_6, (ref) v_u_8, (ref) v_u_9
    local v10 = os.clock()
    if v10 ~= v_u_3 then
        v_u_3 = v10
        v_u_2 = v_u_2 + 1
        local v11 = workspace.CurrentCamera
        if v11 then
            local v12 = v11.CFrame
            local v13 = v12.Position
            local v14 = v12.LookVector
            v_u_4 = v13
            v_u_5 = v14
            local v15 = v11.ViewportSize
            local v16 = v15.Y <= 0 and 1.7777777777777777 or v15.X / v15.Y
            local v17 = v11.FieldOfView
            local v18 = math.rad(v17) / 2
            local v19 = math.tan(v18)
            local v20 = 1 + v16 * v16
            v_u_7 = v19 * math.sqrt(v20)
            local v21 = v_u_7
            local v22 = math.atan(v21)
            v_u_6 = math.cos(v22)
        end
        local v23 = workspace:FindFirstChild("WormSwarm_Local")
        local v24
        if v23 then
            v24 = v23:GetAttribute("Quality")
        else
            v24 = v23
        end
        v_u_8 = v24 == "Low" and true or v24 == "Minimum"
        if v23 then
            v23 = v23:GetAttribute("CreatureLodOff")
        end
        v_u_9 = not v23
    end
end
function v_u_1.Interval(p25, p26) -- name: Interval
    -- upvalues: (ref) v_u_9, (ref) v_u_4, (ref) v_u_5, (ref) v_u_6, (ref) v_u_8
    if not v_u_9 then
        return 1
    end
    local v27 = p25 - v_u_4
    local v28 = v27.Magnitude
    if v28 <= p26 + 8 then
        return 1
    end
    if v27:Dot(v_u_5) / v28 < v_u_6 - p26 / v28 - 0.05 then
        return 8
    end
    local v29 = v28 < 70 and 1 or (v28 < 140 and 2 or (v28 < 250 and 3 or 4))
    if v_u_8 and v28 >= 70 then
        v29 = v29 + 1
    end
    return v29
end
function v_u_1.Due(p30, p31, p32, p33, p34) -- name: Due
    -- upvalues: (copy) v_u_1
    local v35 = (p30.LodDt or 0) + p33
    local v36 = p30.LodWait
    if v36 == nil then
        v36 = math.random(0, 3)
    end
    if p34 or v36 <= 0 then
        p30.LodWait = v_u_1.Interval(p31, p32) - 1
        p30.LodDt = 0
        return true, math.min(v35, 0.15)
    else
        p30.LodWait = v36 - 1
        p30.LodDt = v35
        return false, v35
    end
end
function v_u_1.Reset(p37) -- name: Reset
    p37.LodDt = nil
    p37.LodWait = nil
end
return v_u_1
