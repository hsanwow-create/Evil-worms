local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(v2:WaitForChild("WormSwarm"):WaitForChild("Config")).Snake
local _ = math.rad
local v_u_4 = math.sin
local v5 = {}
local v_u_6 = {}
local v_u_7 = Random.new()
local v_u_8 = false
local v_u_9 = {
    "Waist",
    "Neck",
    "LeftShoulder",
    "RightShoulder",
    "LeftElbow",
    "RightElbow",
    "LeftWrist",
    "RightWrist",
    "LeftHip",
    "RightHip",
    "LeftKnee",
    "RightKnee"
}
local function v_u_13(p10) -- name: findJoints
    -- upvalues: (copy) v_u_9
    local v11 = {}
    for _, v12 in p10:GetDescendants() do
        if not (v12:IsA("AnimationConstraint") or v12:IsA("Motor6D")) or (not table.find(v_u_9, v12.Name) or (v12:FindFirstAncestorWhichIsA("Accessory") or v12:FindFirstAncestorWhichIsA("Tool"))) then
            continue
        end
        v11[v12.Name] = v12
    end
    return v11
end
local function v_u_43(p14, p15) -- name: pose
    -- upvalues: (copy) v_u_3, (copy) v_u_4
    local v16 = p15 + p14.Seed
    local v17 = v_u_4(p15 * 6.283185307179586 * v_u_3.SqueezePulse)
    local v18 = math.max(0, v17) ^ 3
    local v19 = p14.Heave
    local v20
    if p14.Burst > 0 then
        local v21 = (p15 - p14.Burst) / 0.45
        v20 = v21 >= 1 and 0 or v_u_4(math.min(v21, 1) * 3.141592653589793)
    else
        v20 = 0
    end
    local v22 = v_u_4(v16 * 6.283185307179586 * 0.85) * 0.3141592653589793 + v_u_4(v16 * 6.283185307179586 * 2.1) * 0.10471975511965978
    local v23 = v_u_4(v16 * 6.283185307179586 * 0.62 + 1.1) * 0.13962634015954636
    local v24 = v_u_4(v16 * 6.283185307179586 * 1.3) * 0.08726646259971647 + v19 * 0.24434609527920614 - v18 * 0.15707963267948966 + v20 * 0.17453292519943295
    local v25 = v16 - 0.14
    local v26 = v_u_4(v25 * 6.283185307179586 * 0.85) * 0.3141592653589793 * -0.5 + v_u_4(v25 * 6.283185307179586 * 1.35 + 0.4) * 0.2792526803190927
    local v27 = v_u_4(v25 * 6.283185307179586 * 1.7) * 0.10471975511965978 + 0.13962634015954636 + v18 * 0.3490658503988659 + v19 * 0.17453292519943295
    local v28 = 10.681415022205297 * v16
    local v29 = v_u_4(v28)
    local v30 = math.max(0, v29)
    local v31 = v_u_4(v28 + 3.141592653589793)
    local v32 = math.max(0, v31)
    local v33 = v18 * 0.3490658503988659
    local v34 = v19 * 0.2617993877991494 + v20 * 0.9599310885968813
    local v35 = v_u_4(v16 * 6.283185307179586 * 1.7)
    local v36 = {
        ["Waist"] = CFrame.Angles(v24, v22, v23),
        ["Neck"] = CFrame.Angles(v27, v26, 0)
    }
    local v37 = 0.6981317007977318 - v30 * 0.4886921905584123 - v19 * 0.3141592653589793 + v20 * 0.6108652381980153
    local v38 = v30 * 0.13962634015954636 + 0.6632251157578453 - v33 + v34
    v36.RightShoulder = CFrame.Angles(v37, 0, v38 * 1)
    local v39 = 0.6981317007977318 - v32 * 0.4886921905584123 - v19 * 0.3141592653589793 + v20 * 0.6108652381980153
    local v40 = v32 * 0.13962634015954636 + 0.6632251157578453 - v33 + v34
    v36.LeftShoulder = CFrame.Angles(v39, 0, v40 * -1)
    v36.RightElbow = CFrame.Angles(1.0471975511965976 - v30 * 0.6632251157578453 - v19 * 0.5235987755982988 - v20 * 0.6981317007977318 + v18 * 0.2617993877991494, 0, 0)
    v36.LeftElbow = CFrame.Angles(1.0471975511965976 - v32 * 0.6632251157578453 - v19 * 0.5235987755982988 - v20 * 0.6981317007977318 + v18 * 0.2617993877991494, 0, 0)
    v36.RightWrist = CFrame.Angles(v30 * -0.4363323129985824, 0, 0)
    v36.LeftWrist = CFrame.Angles(v32 * -0.4363323129985824, 0, 0)
    v36.RightHip = CFrame.Angles(v35 * 0.13962634015954636, 0, 0.05235987755982989)
    v36.LeftHip = CFrame.Angles(v35 * -0.13962634015954636, 0, -0.05235987755982989)
    v36.RightKnee = CFrame.Angles(-0.20943951023931956 - math.max(0, v35) * 0.17453292519943295, 0, 0)
    local v41 = CFrame.Angles
    local v42 = -v35
    v36.LeftKnee = v41(-0.20943951023931956 - math.max(0, v42) * 0.17453292519943295, 0, 0)
    return v36
end
local function v_u_63(p44) -- name: step
    -- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_43
    local v45 = os.clock()
    for v46, v47 in v_u_6 do
        if v46.Parent == nil then
            v_u_6[v46] = nil
        else
            local v48 = v47.On and 1 or 0
            local v49 = p44 / (v47.On and 0.25 or 0.35)
            local v50
            if v47.Weight < v48 then
                local v51 = v47.Weight + v49
                v50 = math.min(1, v51)
            else
                local v52 = v47.Weight - v49
                v50 = math.max(0, v52)
            end
            v47.Weight = v50
            if v47.On or (v47.Weight > 0 or v47.Burst ~= 0 and v45 - v47.Burst <= 0.45) then
                if v47.Auto and (v47.On and v47.NextAutoHeave <= v45) then
                    v47.Heave = 1
                    v47.NextAutoHeave = v45 + v_u_7:NextNumber(0.45, 1.1)
                end
                local v53 = v47.Heave
                local v54 = -p44 / 0.22
                v47.Heave = v53 * math.exp(v54)
                local v55 = v47.Weight
                local v56 = math.clamp(v55, 0, 1)
                local v57 = v56 * v56 * (3 - v56 * 2)
                local v58 = (v47.Burst > 0 and v45 - v47.Burst < 0.45 and 1 or 0) * 0.9
                local v59 = math.max(v57, v58)
                if v59 <= 0 then
                    continue
                end
                for v60, v61 in v_u_43(v47, v45) do
                    local v62 = v47.Joints[v60]
                    if not (v62 and v62.Parent) then
                        continue
                    end
                    v62.Transform = v62.Transform:Lerp(v61, v59)
                end
            else
                v_u_6[v46] = nil
            end
        end
    end
end
function v5.Start(p64, p65) -- name: Start
    -- upvalues: (ref) v_u_8, (copy) v_u_1, (copy) v_u_63, (copy) v_u_6, (copy) v_u_13, (copy) v_u_7
    if not v_u_8 then
        v_u_8 = true
        v_u_1.PreSimulation:Connect(v_u_63)
    end
    local v66 = v_u_6[p64]
    if v66 == nil then
        v66 = {
            ["Character"] = nil,
            ["Joints"] = nil,
            ["Weight"] = 0,
            ["On"] = true,
            ["Started"] = nil,
            ["Seed"] = nil,
            ["Heave"] = 0,
            ["NextAutoHeave"] = nil,
            ["Auto"] = nil,
            ["Burst"] = 0,
            ["Character"] = p64,
            ["Joints"] = v_u_13(p64),
            ["Started"] = os.clock(),
            ["Seed"] = v_u_7:NextNumber(0, 10),
            ["NextAutoHeave"] = os.clock() + 0.5,
            ["Auto"] = not p65
        }
        v_u_6[p64] = v66
    end
    v66.On = true
    v66.Burst = 0
end
function v5.Stop(p67, p68) -- name: Stop
    -- upvalues: (copy) v_u_6
    local v69 = v_u_6[p67]
    if v69 ~= nil then
        v69.On = false
        if p68 then
            v69.Burst = os.clock()
        end
    end
end
function v5.Heave(p70) -- name: Heave
    -- upvalues: (copy) v_u_6
    local v71 = v_u_6[p70]
    if v71 and v71.On then
        v71.Heave = 1
    end
end
return v5
