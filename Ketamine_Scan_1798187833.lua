local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("GuiService")
local v_u_3 = game:GetService("Players")
local v_u_4 = game:GetService("ReplicatedStorage")
local v_u_5 = game:GetService("RunService")
game:GetService("StarterGui")
local v_u_6 = game:GetService("UserInputService")
local v_u_7 = require(script.Parent:WaitForChild("CinemaWorld"))
local v_u_8 = require(script.Parent:WaitForChild("CinemaShots"))
local v_u_9 = require(script.Parent:WaitForChild("CinemaPackets"))
local v_u_10 = require(script.Parent.Parent:WaitForChild("UIService"):WaitForChild("HideUi"))
local v_u_11 = v_u_3.LocalPlayer
local v_u_12 = Color3.fromRGB(200, 242, 90)
local v_u_13 = Color3.fromRGB(22, 32, 10)
local v_u_14 = Color3.fromRGB(58, 46, 68)
local v_u_15 = Color3.fromRGB(255, 77, 94)
local v_u_16 = Color3.new(1, 1, 1)
local v_u_17 = {}
local v_u_18 = {}
local v_u_19 = {
    ["Speed"] = 1,
    ["Length"] = 10,
    ["Fov"] = 0,
    ["Subject"] = "Auto",
    ["Mode"] = "Shots",
    ["Transition"] = "Cut",
    ["Dof"] = true,
    ["Letterbox"] = false
}
for _, v20 in v_u_8.Order do
    v_u_17[v20] = true
end
local v_u_21 = nil
local v_u_22 = nil
local v_u_23 = false
local v_u_24 = false
local v_u_25 = false
local v_u_26 = false
local v_u_27 = true
local v_u_28 = nil
local v_u_29 = 0
local v_u_30 = nil
local v_u_31 = Random.new()
local v_u_32 = nil
local v_u_33 = 0
local v_u_34 = nil
local v_u_35 = 0
local v_u_36 = nil
local v_u_37 = 0
local v_u_38 = 0
local v_u_39 = nil
local v_u_40 = 0
local v_u_41 = 0
local v_u_42 = nil
local v_u_43 = 50
local v_u_44 = nil
local v_u_45 = {}
local function v_u_46() end
local function v_u_47() end
local function v_u_56() -- name: layoutBars
    -- upvalues: (ref) v_u_21, (ref) v_u_25, (copy) v_u_19
    local v48 = v_u_21
    if v48 == nil then
        return
    else
        local v49 = v48:FindFirstChild("Letterbox")
        if v49 == nil then
            return
        else
            local v50 = v_u_25
            if v50 then
                v50 = v_u_19.Letterbox
            end
            v49.Visible = v50
            local v51 = workspace.CurrentCamera.ViewportSize
            if v51.X > 0 then
                local v52 = (1 - v51.X / 2.39 / v51.Y) / 2
                local v53 = math.max(0, v52)
                for _, v54 in { "Top", "Bottom" } do
                    local v55 = v49:FindFirstChild(v54)
                    if not v55 then
                        continue
                    end
                    v55.Size = UDim2.fromScale(1, v53)
                end
            end
        end
    end
end
local function v_u_64() -- name: chooseKind
    -- upvalues: (ref) v_u_28, (copy) v_u_8, (copy) v_u_17, (ref) v_u_34, (copy) v_u_31
    if v_u_28 then
        return v_u_28
    end
    local v57 = {}
    local v58 = 0
    for _, v59 in v_u_8.Order do
        if not v_u_17[v59] or v59 == v_u_34 and #v57 ~= 0 then
            continue
        end
        table.insert(v57, v59)
    end
    if #v57 > 1 then
        for v60 = #v57, 1, -1 do
            if v57[v60] ~= v_u_34 then
                continue
            end
            table.remove(v57, v60)
        end
    end
    for _, v61 in v57 do
        v58 = v58 + (v_u_8.Weight[v61] or 1)
    end
    local v62 = v_u_31:NextNumber() * v58
    for _, v63 in v57 do
        v62 = v62 - (v_u_8.Weight[v63] or 1)
        if v62 > 0 then
            continue
        end
        return v63
    end
    return v57[#v57] or "Orbit"
end
local function v_u_70() -- name: nextShot
    -- upvalues: (ref) v_u_30, (copy) v_u_31, (copy) v_u_19, (copy) v_u_64, (copy) v_u_8, (ref) v_u_28, (ref) v_u_32, (ref) v_u_36, (ref) v_u_37, (ref) v_u_38, (ref) v_u_33, (ref) v_u_34, (ref) v_u_35
    local v65 = v_u_30
    if v65 == nil then
        return
    end
    local v66 = {
        ["World"] = v65,
        ["Rng"] = v_u_31,
        ["Speed"] = v_u_19.Speed,
        ["Length"] = v_u_19.Length,
        ["SubjectKind"] = v_u_19.Subject
    }
    local v67 = nil
    for _ = 1, 8 do
        local v68 = v_u_64()
        v67 = v_u_8.Build(v68, v66)
        if v67 then
            break
        end
        if not v_u_28 or v_u_19.Subject == "Auto" then
            continue
        end
        v66.SubjectKind = "Auto"
    end
    if v67 == nil then
        v67 = v_u_8.Fallback(v66)
    end
    if v_u_19.Transition == "Blend" and v_u_32 ~= nil then
        local v69 = v_u_33
        v_u_36 = v_u_32
        v_u_37 = v69
        v_u_38 = 0
    else
        v_u_36 = nil
    end
    v_u_32 = v67
    v_u_33 = 0
    v_u_34 = v67.Name
    v_u_35 = v_u_35 + 1
end
local function v_u_80(p71, p72, p73) -- name: finishFrame
    -- upvalues: (ref) v_u_39, (ref) v_u_42, (ref) v_u_43, (ref) v_u_40, (copy) v_u_9, (ref) v_u_41, (ref) v_u_46, (ref) v_u_47
    v_u_39 = p71
    local v74 = v_u_42
    if v74 then
        local v75 = v_u_43
        local v76 = (p72 - p71.Position).Magnitude - v_u_43
        local v77 = p73 * 4
        v_u_43 = v75 + v76 * math.min(1, v77)
        local v78 = v_u_43
        v74.FocusDistance = math.clamp(v78, 2, 500)
        local v79 = v_u_43 * 0.35
        v74.InFocusRadius = math.clamp(v79, 6, 60)
    end
    v_u_40 = v_u_40 + p73
    if v_u_40 >= 0.25 then
        v_u_40 = 0
        v_u_9.Focus:Fire(p72)
    end
    v_u_41 = v_u_41 + p73
    if v_u_41 >= 0.25 then
        v_u_41 = 0
        v_u_46()
    else
        v_u_47()
    end
end
local v_u_81 = false
local v_u_82 = Vector3.new(0, 0, 0)
local v_u_83 = Vector3.new(0, 0, 0)
local v_u_84 = 0
local v_u_85 = 0
local v_u_86 = 0
local v_u_87 = 0
local v_u_88 = 24
local v_u_89 = false
local v_u_90 = false
local v_u_91 = {
    Enum.KeyCode.W,
    Enum.KeyCode.A,
    Enum.KeyCode.S,
    Enum.KeyCode.D,
    Enum.KeyCode.Up,
    Enum.KeyCode.Down,
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
    Enum.KeyCode.Space,
    Enum.KeyCode.Thumbstick1,
    Enum.KeyCode.ButtonA
}
local function v_u_121(p92) -- name: stepFree
    -- upvalues: (copy) v_u_6, (ref) v_u_89, (ref) v_u_86, (ref) v_u_87, (ref) v_u_84, (ref) v_u_85, (ref) v_u_26, (copy) v_u_19, (ref) v_u_88, (ref) v_u_83, (ref) v_u_82, (ref) v_u_30, (copy) v_u_80
    local v93 = workspace.CurrentCamera
    local v94 = math.min(p92, 0.1)
    local v95 = v_u_6:GetFocusedTextBox() ~= nil
    local v96 = not v95
    if v96 then
        v96 = v_u_6:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
    end
    if v96 ~= v_u_89 then
        v_u_89 = v96
        local v97 = v_u_6
        local v98
        if v96 then
            v98 = Enum.MouseBehavior.LockCurrentPosition
        else
            v98 = Enum.MouseBehavior.Default
        end
        v97.MouseBehavior = v98
    end
    if v_u_89 then
        local v99 = v_u_6:GetMouseDelta()
        local v100 = v_u_86
        local v101 = v99.X * 0.25
        v_u_86 = v100 - math.rad(v101)
        local v102 = v_u_87
        local v103 = v99.Y * 0.25
        local v104 = v102 - math.rad(v103)
        v_u_87 = math.clamp(v104, -1.45, 1.45)
    end
    local v105 = v94 * -10
    local v106 = 1 - math.exp(v105)
    v_u_84 = v_u_84 + (v_u_86 - v_u_84) * v106
    v_u_85 = v_u_85 + (v_u_87 - v_u_85) * v106
    local v107 = CFrame.Angles(0, v_u_84, 0) * CFrame.Angles(v_u_85, 0, 0)
    local v108 = Vector3.new(0, 0, 0)
    if not (v95 or v_u_26) then
        if v_u_6:IsKeyDown(Enum.KeyCode.W) then
            v108 = v108 + v107.LookVector
        end
        if v_u_6:IsKeyDown(Enum.KeyCode.S) then
            v108 = v108 - v107.LookVector
        end
        if v_u_6:IsKeyDown(Enum.KeyCode.D) then
            v108 = v108 + v107.RightVector
        end
        if v_u_6:IsKeyDown(Enum.KeyCode.A) then
            v108 = v108 - v107.RightVector
        end
        if v_u_6:IsKeyDown(Enum.KeyCode.E) then
            v108 = v108 + Vector3.new(0, 1, 0)
        end
        if v_u_6:IsKeyDown(Enum.KeyCode.Q) then
            v108 = v108 - Vector3.new(0, 1, 0)
        end
    end
    local v109 = v_u_19.Speed
    if v_u_6:IsKeyDown(Enum.KeyCode.LeftShift) then
        v109 = v109 * 3
    elseif v_u_6:IsKeyDown(Enum.KeyCode.LeftControl) then
        v109 = v109 * 0.3
    end
    local v110 = v_u_83
    local v111 = (v108.Magnitude <= 0.001 and Vector3.new(0, 0, 0) or v108.Unit * v_u_88 * v109) - v_u_83
    local v112 = v94 * -5
    v_u_83 = v110 + v111 * (1 - math.exp(v112))
    v_u_82 = v_u_82 + v_u_83 * v94
    local v113 = v_u_30
    if v113 then
        local v114 = workspace:Raycast(v_u_82 + Vector3.new(0, 1, 0), Vector3.new(-0, -1.8, -0), v113.Params)
        if v114 and v_u_82.Y < v114.Position.Y + 0.8 then
            local v115 = v_u_82.X
            local v116 = v114.Position.Y + 0.8
            local v117 = v_u_82.Z
            v_u_82 = Vector3.new(v115, v116, v117)
        end
    end
    local v118 = CFrame.new(v_u_82) * v107
    v93.CameraType = Enum.CameraType.Scriptable
    v93.CFrame = v118
    v93.FieldOfView = v_u_19.Fov <= 0 and 70 or v_u_19.Fov
    local v119 = v_u_82 + v107.LookVector * 60
    local v120
    if v113 then
        v120 = workspace:Raycast(v_u_82, v107.LookVector * 500, v113.Params)
    else
        v120 = nil
    end
    if v120 then
        v119 = v120.Position
    end
    v_u_80(v118, v119, v94)
end
local function v_u_141(p122) -- name: step
    -- upvalues: (ref) v_u_81, (copy) v_u_121, (ref) v_u_32, (ref) v_u_30, (ref) v_u_39, (ref) v_u_26, (copy) v_u_19, (ref) v_u_33, (ref) v_u_36, (ref) v_u_37, (ref) v_u_38, (copy) v_u_8, (copy) v_u_80, (copy) v_u_70
    if v_u_81 then
        v_u_121(p122)
        return
    else
        local v123 = v_u_32
        local v124 = v_u_30
        local v125 = workspace.CurrentCamera
        if v123 == nil or v124 == nil then
            if v_u_39 then
                v125.CameraType = Enum.CameraType.Scriptable
                v125.CFrame = v_u_39
            end
        else
            local v126 = math.min(p122, 0.1)
            local v127 = v_u_26 and 0 or v126 * v_u_19.Speed
            v_u_33 = v_u_33 + v127
            local v128, v129, v130 = v123.Step(v_u_33, v127)
            local v131 = v_u_36
            if v131 then
                v_u_37 = v_u_37 + v127
                local v132, v133, v134 = v131.Step(v_u_37, v127)
                if not v_u_26 then
                    v_u_38 = v_u_38 + v126
                end
                local v135 = v_u_8.Smoother
                local v136 = v_u_38 / 1.5
                local v137 = v135((math.clamp(v136, 0, 1)))
                v128 = v132:Lerp(v128, v137)
                v129 = v133 + (v129 - v133) * v137
                v130 = v134:Lerp(v130, v137)
                if v_u_38 >= 1.5 then
                    v_u_36 = nil
                end
            end
            local v138 = v128.Position
            local v139 = workspace:Raycast(v138 + Vector3.new(0, 1, 0), Vector3.new(-0, -1.8, -0), v124.Params)
            if v139 and v138.Y < v139.Position.Y + 0.8 then
                v128 = v128 + Vector3.new(0, 1, 0) * (v139.Position.Y + 0.8 - v138.Y)
            end
            v125.CameraType = Enum.CameraType.Scriptable
            v125.CFrame = v128
            if v_u_19.Fov > 0 then
                v129 = v_u_19.Fov
            end
            v125.FieldOfView = v129
            v_u_80(v128, v130, v126)
            if not v_u_26 then
                local v140 = v123.Lost
                if v_u_33 >= v123.Duration or v140 and v140() then
                    v_u_70()
                end
            end
        end
    end
end
local function v_u_153(p142) -- name: onMapChanged
    -- upvalues: (ref) v_u_25, (ref) v_u_29, (copy) v_u_7, (ref) v_u_30, (ref) v_u_36, (ref) v_u_81, (ref) v_u_82, (ref) v_u_83, (ref) v_u_84, (ref) v_u_85, (ref) v_u_86, (ref) v_u_87, (copy) v_u_70
    if p142.Name == "Map" and v_u_25 then
        v_u_29 = v_u_29 + 1
        local v_u_143 = v_u_29
        task.delay(1, function()
            -- upvalues: (copy) v_u_143, (ref) v_u_29, (ref) v_u_25, (ref) v_u_7, (ref) v_u_30, (ref) v_u_36, (ref) v_u_81, (ref) v_u_82, (ref) v_u_83, (ref) v_u_84, (ref) v_u_85, (ref) v_u_86, (ref) v_u_87, (ref) v_u_70
            if v_u_143 == v_u_29 and v_u_25 then
                local v144 = v_u_7.Build()
                if v_u_143 == v_u_29 and (v_u_25 and v144) then
                    v_u_30 = v144
                    v_u_36 = nil
                    if v_u_81 then
                        local v145 = v144.Center
                        local v146 = v144.FieldHalf * 0.8
                        v_u_82 = v145 + Vector3.new(0, 60, v146)
                        v_u_83 = Vector3.new(0, 0, 0)
                        local v147 = (v144.Center - v_u_82).Unit
                        local v148 = -v147.X
                        local v149 = -v147.Z
                        v_u_84 = math.atan2(v148, v149)
                        local v150 = v147.Y
                        local v151 = math.clamp(v150, -0.99, 0.99)
                        v_u_85 = math.asin(v151)
                        local v152 = v_u_85
                        v_u_86 = v_u_84
                        v_u_87 = v152
                        return
                    end
                    v_u_70()
                end
            end
        end)
    end
end
local function v_u_168() -- name: begin
    -- upvalues: (ref) v_u_44, (copy) v_u_6, (ref) v_u_25, (ref) v_u_26, (copy) v_u_11, (ref) v_u_39, (copy) v_u_10, (ref) v_u_21, (copy) v_u_19, (ref) v_u_42, (ref) v_u_43, (copy) v_u_56, (copy) v_u_45, (copy) v_u_153, (ref) v_u_81, (ref) v_u_88, (ref) v_u_46, (copy) v_u_5, (copy) v_u_141, (ref) v_u_27
    local v154 = workspace.CurrentCamera
    v_u_44 = {
        ["CameraType"] = v154.CameraType,
        ["Fov"] = v154.FieldOfView,
        ["Mouse"] = v_u_6.MouseIconEnabled
    }
    v_u_25 = true
    v_u_26 = false
    v_u_11:SetAttribute("CinemaCam", true)
    v_u_39 = v154.CFrame
    v_u_10.Set("cinema", true, v_u_21 and { v_u_21 } or nil)
    local v155 = v_u_19.Dof
    if v155 and v_u_42 == nil then
        local v156 = Instance.new("DepthOfFieldEffect")
        v156.Name = "CinemaDof"
        v156.FarIntensity = 0.32
        v156.NearIntensity = 0.18
        v156.FocusDistance = v_u_43
        v156.InFocusRadius = 20
        v156.Parent = workspace.CurrentCamera
        v_u_42 = v156
    elseif not v155 and v_u_42 then
        v_u_42:Destroy()
        v_u_42 = nil
    end
    v_u_56()
    local v157 = v_u_45
    local v158 = workspace.ChildAdded
    local v159 = v_u_153
    table.insert(v157, v158:Connect(v159))
    local v160 = v_u_45
    local v161 = v154:GetPropertyChangedSignal("ViewportSize")
    local v162 = v_u_56
    table.insert(v160, v161:Connect(v162))
    local v163 = v_u_45
    local v164 = v_u_6.InputChanged
    local function v167(p165)
        -- upvalues: (ref) v_u_81, (ref) v_u_88, (ref) v_u_46
        if v_u_81 and p165.UserInputType == Enum.UserInputType.MouseWheel then
            local v166 = v_u_88 * 1.2 ^ p165.Position.Z
            v_u_88 = math.clamp(v166, 2, 300)
            v_u_46()
        end
    end
    table.insert(v163, v164:Connect(v167))
    v_u_5:BindToRenderStep("CinemaCamera", Enum.RenderPriority.Last.Value, v_u_141)
    v_u_27 = false
end
local function v_u_171() -- name: ensureWorld
    -- upvalues: (ref) v_u_30, (ref) v_u_29, (copy) v_u_7, (ref) v_u_25
    if v_u_30 == nil or v_u_30.Map.Parent == nil then
        v_u_29 = v_u_29 + 1
        local v169 = v_u_29
        local v170 = v_u_7.Build()
        if v169 ~= v_u_29 or not v_u_25 then
            return false
        end
        v_u_30 = v170
    end
    return true
end
function v_u_18.Start(p172) -- name: Start
    -- upvalues: (ref) v_u_28, (copy) v_u_19, (ref) v_u_81, (ref) v_u_89, (copy) v_u_6, (ref) v_u_90, (copy) v_u_1, (ref) v_u_25, (copy) v_u_168, (ref) v_u_36, (ref) v_u_46, (ref) v_u_30, (ref) v_u_29, (copy) v_u_7, (copy) v_u_70
    v_u_28 = p172
    v_u_19.Mode = "Shots"
    if v_u_81 then
        v_u_81 = false
        if v_u_89 then
            v_u_89 = false
            v_u_6.MouseBehavior = Enum.MouseBehavior.Default
        end
        if not v_u_90 ~= true then
            v_u_1:UnbindAction("CinemaFreeCamBlockMove")
            v_u_90 = false
        end
    end
    if not v_u_25 then
        v_u_168()
    end
    v_u_36 = nil
    v_u_46()
    local v173
    if v_u_30 == nil or v_u_30.Map.Parent == nil then
        v_u_29 = v_u_29 + 1
        local v174 = v_u_29
        local v175 = v_u_7.Build()
        if v174 == v_u_29 and v_u_25 then
            v_u_30 = v175
            v173 = true
        else
            v173 = false
        end
    else
        v173 = true
    end
    if v173 then
        v_u_70()
        v_u_46()
    end
end
function v_u_18.StartFree() -- name: StartFree
    -- upvalues: (copy) v_u_19, (ref) v_u_28, (ref) v_u_25, (copy) v_u_168, (ref) v_u_81, (ref) v_u_32, (ref) v_u_36, (ref) v_u_82, (ref) v_u_83, (ref) v_u_84, (ref) v_u_85, (ref) v_u_86, (ref) v_u_87, (ref) v_u_90, (copy) v_u_1, (copy) v_u_91, (ref) v_u_46, (ref) v_u_30, (copy) v_u_171
    v_u_19.Mode = "Free"
    v_u_28 = nil
    if not v_u_25 then
        v_u_168()
    end
    local v176 = workspace.CurrentCamera.CFrame
    v_u_81 = true
    v_u_32 = nil
    v_u_36 = nil
    v_u_82 = v176.Position
    v_u_83 = Vector3.new(0, 0, 0)
    local v177 = v176.LookVector
    local v178 = -v177.X
    local v179 = -v177.Z
    v_u_84 = math.atan2(v178, v179)
    local v180 = v177.Y
    local v181 = math.clamp(v180, -0.99, 0.99)
    v_u_85 = math.asin(v181)
    local v182 = v_u_85
    v_u_86 = v_u_84
    v_u_87 = v182
    if not v_u_90 ~= false then
        local v183 = v_u_91
        v_u_1:BindActionAtPriority("CinemaFreeCamBlockMove", function()
            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value + 100, table.unpack(v183))
        v_u_90 = true
    end
    v_u_46()
    if v_u_30 == nil or v_u_30.Map.Parent == nil then
        task.spawn(v_u_171)
    end
end
function v_u_18.Stop() -- name: Stop
    -- upvalues: (ref) v_u_25, (ref) v_u_81, (ref) v_u_89, (copy) v_u_6, (ref) v_u_90, (copy) v_u_1, (ref) v_u_26, (ref) v_u_29, (copy) v_u_5, (copy) v_u_45, (copy) v_u_10, (ref) v_u_42, (copy) v_u_56, (ref) v_u_32, (ref) v_u_36, (copy) v_u_11, (copy) v_u_9, (ref) v_u_44, (ref) v_u_27, (ref) v_u_46
    if v_u_25 then
        if v_u_81 then
            v_u_81 = false
            if v_u_89 then
                v_u_89 = false
                v_u_6.MouseBehavior = Enum.MouseBehavior.Default
            end
            if not v_u_90 ~= true then
                v_u_1:UnbindAction("CinemaFreeCamBlockMove")
                v_u_90 = false
            end
        end
        v_u_25 = false
        v_u_26 = false
        v_u_29 = v_u_29 + 1
        v_u_5:UnbindFromRenderStep("CinemaCamera")
        for _, v184 in v_u_45 do
            v184:Disconnect()
        end
        local v185 = v_u_45
        table.clear(v185)
        v_u_10.Set("cinema", false)
        if v_u_42 then
            v_u_42:Destroy()
            v_u_42 = nil
        end
        v_u_56()
        v_u_32 = nil
        v_u_36 = nil
        v_u_11:SetAttribute("CinemaCam", nil)
        v_u_9.Stop:Fire()
        local v186 = workspace.CurrentCamera
        local v187 = v_u_11.Character
        if v187 then
            v187 = v187:FindFirstChildOfClass("Humanoid")
        end
        local v188 = v_u_44
        if v187 then
            v186.CameraType = Enum.CameraType.Custom
            v186.CameraSubject = v187
        elseif v188 then
            v186.CameraType = v188.CameraType
        end
        if v188 then
            v186.FieldOfView = v188.Fov
            v_u_6.MouseIconEnabled = v188.Mouse
        end
        v_u_44 = nil
        v_u_27 = true
        v_u_46()
    end
end
function v_u_18.Next() -- name: Next
    -- upvalues: (ref) v_u_25, (ref) v_u_81, (copy) v_u_70, (ref) v_u_46
    if v_u_25 and not v_u_81 then
        v_u_70()
        v_u_46()
    end
end
function v_u_18.IsPlaying() -- name: IsPlaying
    -- upvalues: (ref) v_u_25
    return v_u_25
end
local v_u_189 = Color3.fromRGB(44, 33, 52)
local v_u_190 = Color3.fromRGB(15, 10, 19)
local v_u_191 = Color3.fromRGB(201, 191, 211)
local v_u_192 = {
    ["PushIn"] = "Push in",
    ["TopDown"] = "Top down"
}
local v_u_193 = {
    ["Auto"] = "Auto",
    ["Swarm"] = "The swarm",
    ["Player"] = "Players",
    ["Copter"] = "Worm copter",
    ["Snake"] = "Worm snakes",
    ["Spider"] = "Spiders",
    ["Ball"] = "Worm balls",
    ["Flyer"] = "Flyers",
    ["Spitter"] = "Spitters",
    ["Burrower"] = "Burrower"
}
local v_u_194 = {
    ["Copter"] = "the worm copter",
    ["Snake"] = "a worm snake",
    ["Spider"] = "a spider",
    ["Ball"] = "a worm ball",
    ["Flyer"] = "a flyer",
    ["Spitter"] = "a spitter",
    ["Burrower"] = "the burrower"
}
local function v_u_231(p195, p196, p197, p_u_198, p_u_199, p_u_200, p_u_201, p_u_202, p_u_203) -- name: slider
    -- upvalues: (copy) v_u_6
    local v204 = p195:FindFirstChild("Templates"):FindFirstChild("SliderRow"):Clone()
    v204.Name = p197
    v204.LayoutOrder = p196
    v204.Visible = true
    v204:FindFirstChild("Name").Text = p197
    local v_u_205 = v204:FindFirstChild("Track")
    local v_u_206 = v_u_205:FindFirstChild("Fill")
    local v_u_207 = v_u_205:FindFirstChild("Knob")
    local v_u_208 = v204:FindFirstChild("Value")
    local function v_u_210() -- name: show
        -- upvalues: (copy) p_u_201, (copy) p_u_198, (copy) p_u_199, (copy) v_u_206, (copy) v_u_207, (copy) v_u_208, (copy) p_u_203
        local v209 = (p_u_201() - p_u_198) / (p_u_199 - p_u_198)
        v_u_206.Size = UDim2.fromScale(math.clamp(v209, 0, 1), 1)
        v_u_207.Position = UDim2.fromScale(math.clamp(v209, 0, 1), 0.5)
        v_u_208.Text = p_u_203(p_u_201())
    end
    local v_u_211 = false
    v_u_205.InputBegan:Connect(function(p212)
        -- upvalues: (ref) v_u_211, (copy) v_u_205, (copy) p_u_198, (copy) p_u_199, (copy) p_u_200, (copy) p_u_202, (copy) v_u_210
        if p212.UserInputType == Enum.UserInputType.MouseButton1 or p212.UserInputType == Enum.UserInputType.Touch then
            v_u_211 = true
            local v213 = p212.Position.X - v_u_205.AbsolutePosition.X
            local v214 = v_u_205.AbsoluteSize.X
            local v215 = v213 / math.max(1, v214)
            local v216 = math.clamp(v215, 0, 1)
            local v217 = (p_u_198 + (p_u_199 - p_u_198) * v216) / p_u_200 + 0.5
            local v218 = math.floor(v217) * p_u_200
            local v219 = p_u_198
            local v220 = p_u_199
            p_u_202((math.clamp(v218, v219, v220)))
            v_u_210()
        end
    end)
    v_u_6.InputChanged:Connect(function(p221)
        -- upvalues: (ref) v_u_211, (copy) v_u_205, (copy) p_u_198, (copy) p_u_199, (copy) p_u_200, (copy) p_u_202, (copy) v_u_210
        if v_u_211 and (p221.UserInputType == Enum.UserInputType.MouseMovement or p221.UserInputType == Enum.UserInputType.Touch) then
            local v222 = p221.Position.X - v_u_205.AbsolutePosition.X
            local v223 = v_u_205.AbsoluteSize.X
            local v224 = v222 / math.max(1, v223)
            local v225 = math.clamp(v224, 0, 1)
            local v226 = (p_u_198 + (p_u_199 - p_u_198) * v225) / p_u_200 + 0.5
            local v227 = math.floor(v226) * p_u_200
            local v228 = p_u_198
            local v229 = p_u_199
            p_u_202((math.clamp(v227, v228, v229)))
            v_u_210()
        end
    end)
    v_u_6.InputEnded:Connect(function(p230)
        -- upvalues: (ref) v_u_211
        if p230.UserInputType == Enum.UserInputType.MouseButton1 or p230.UserInputType == Enum.UserInputType.Touch then
            v_u_211 = false
        end
    end)
    v204.Parent = p195
    v_u_210()
end
local function v_u_246(p232, p233, p234, p_u_235, p_u_236) -- name: switch
    -- upvalues: (copy) v_u_12, (copy) v_u_14
    local v237 = p232:FindFirstChild("Templates"):FindFirstChild("SwitchRow"):Clone()
    v237.Name = p234
    v237.LayoutOrder = p233
    v237.Visible = true
    v237:FindFirstChild("Name").Text = p234
    local v_u_238 = v237:FindFirstChild("Switch")
    local v_u_239 = v_u_238:FindFirstChild("Knob")
    local function v243() -- name: flip
        -- upvalues: (copy) p_u_236, (copy) p_u_235, (copy) v_u_238, (ref) v_u_12, (ref) v_u_14, (copy) v_u_239
        p_u_236(not p_u_235())
        local v240 = p_u_235()
        local v241 = v_u_238
        local v242
        if v240 then
            v242 = v_u_12
        else
            v242 = v_u_14
        end
        v241.BackgroundColor3 = v242
        v_u_239.AnchorPoint = Vector2.new(v240 and 1 or 0, 0.5)
        v_u_239.Position = UDim2.fromScale(v240 and 0.94 or 0.06, 0.5)
    end
    v_u_238.Activated:Connect(v243)
    if v237:IsA("GuiButton") then
        v237.Activated:Connect(v243)
    end
    v237.Parent = p232
    local v244 = p_u_235()
    local v245
    if v244 then
        v245 = v_u_12
    else
        v245 = v_u_14
    end
    v_u_238.BackgroundColor3 = v245
    v_u_239.AnchorPoint = Vector2.new(v244 and 1 or 0, 0.5)
    v_u_239.Position = UDim2.fromScale(v244 and 0.94 or 0.06, 0.5)
end
local function v_u_267(p247, p248, p249, p_u_250, p_u_251, p_u_252) -- name: segmented
    -- upvalues: (copy) v_u_12, (copy) v_u_190, (copy) v_u_13, (copy) v_u_191
    local v253 = p247:FindFirstChild("Templates"):FindFirstChild("SegRow"):Clone()
    v253.Name = p249
    v253.LayoutOrder = p248
    v253.Visible = true
    v253:FindFirstChild("Name").Text = p249
    local v254 = v253:FindFirstChild("Seg")
    local v_u_255 = {}
    local function v_u_262() -- name: show
        -- upvalues: (copy) v_u_255, (copy) p_u_251, (copy) p_u_250, (ref) v_u_12, (ref) v_u_190, (ref) v_u_13, (ref) v_u_191
        for v256, v257 in v_u_255 do
            local v258 = p_u_251() == p_u_250[v256]
            local v259
            if v258 then
                v259 = v_u_12
            else
                v259 = v_u_190
            end
            v257.BackgroundColor3 = v259
            local v260 = v257:FindFirstChild("Label")
            if not v260 then
                continue
            end
            local v261
            if v258 then
                v261 = v_u_13
            else
                v261 = v_u_191
            end
            v260.TextColor3 = v261
        end
    end
    for v263, v_u_264 in p_u_250 do
        local v265 = v254:FindFirstChild("Opt" .. v263)
        if not v265 then
            continue
        end
        local v266 = v265:FindFirstChild("Label")
        if v266 then
            v266.Text = v_u_264
        end
        v_u_255[v263] = v265
        v265.Activated:Connect(function()
            -- upvalues: (copy) p_u_252, (copy) v_u_264, (copy) v_u_262
            p_u_252(v_u_264)
            v_u_262()
        end)
    end
    v253.Parent = p247
    v_u_262()
    return v_u_262
end
local v_u_268 = nil
local v_u_269 = nil
local v_u_270 = {}
local v_u_271 = nil
local function v_u_289() -- name: showSubject
    -- upvalues: (ref) v_u_268, (copy) v_u_19, (copy) v_u_193, (ref) v_u_271, (copy) v_u_15, (copy) v_u_191, (copy) v_u_270, (copy) v_u_189, (copy) v_u_12, (copy) v_u_16
    local v272 = v_u_268
    if v272 ~= nil then
        local v273 = v272:FindFirstChild("Value")
        local v274 = v_u_19.Subject
        v273.Text = v_u_193[v274] or v274
        local v275 = v272:FindFirstChild("Count")
        local v276 = v_u_19.Subject
        local v277
        if v276 == "Auto" then
            v277 = "anything in view"
        else
            local v278 = v_u_271
            if v278 then
                v278 = v278[v276]
            end
            v277 = v278 == nil and "" or (v278 == 0 and "none right now" or (v276 == "Swarm" and "on the map" or string.format("%d on the map", v278)))
        end
        v275.Text = v277
        local v279
        if v_u_271 and v_u_271[v_u_19.Subject] == 0 then
            v279 = v_u_15
        else
            v279 = v_u_191
        end
        v275.TextColor3 = v279
        for v280, v281 in v_u_270 do
            local v282 = v280 == v_u_19.Subject
            v281.BackgroundTransparency = v282 and 0.1 or 1
            v281.BackgroundColor3 = v_u_189
            local v283 = v281:FindFirstChild("Name")
            local v284
            if v282 then
                v284 = v_u_12
            else
                v284 = v_u_16
            end
            v283.TextColor3 = v284
            local v285 = v281:FindFirstChild("Count")
            local v286
            if v280 == "Auto" then
                v286 = "anything in view"
            else
                local v287 = v_u_271
                if v287 then
                    v287 = v287[v280]
                end
                v286 = v287 == nil and "" or (v287 == 0 and "none right now" or (v280 == "Swarm" and "on the map" or string.format("%d on the map", v287)))
            end
            v285.Text = v286
            local v288
            if v_u_271 == nil then
                v288 = false
            else
                v288 = v_u_271[v280] == 0
            end
            v285.TextColor3 = v_u_191
            v283.TextTransparency = v288 and 0.45 or 0
            v285.TextTransparency = v288 and 0.45 or 0
        end
    end
end
local function v_u_293() -- name: recount
    -- upvalues: (ref) v_u_30, (copy) v_u_7, (ref) v_u_271, (copy) v_u_289
    local v290 = v_u_30
    if v290 == nil or v290.Map.Parent == nil then
        v290 = v_u_7.Build()
        if v290 == nil then
            return
        end
        if v_u_30 == nil or v_u_30.Map.Parent == nil then
            v_u_30 = v290
        end
    end
    local v291 = {}
    for _, v292 in v_u_7.Kinds do
        if v292 == "Auto" then
            continue
        end
        v291[v292] = #v290:Subjects(v292)
    end
    v_u_271 = v291
    v_u_289()
end
local function v_u_321(p294) -- name: buildSubject
    -- upvalues: (ref) v_u_268, (ref) v_u_269, (copy) v_u_7, (copy) v_u_193, (copy) v_u_19, (copy) v_u_289, (ref) v_u_25, (copy) v_u_18, (copy) v_u_270, (copy) v_u_293, (copy) v_u_6, (copy) v_u_2
    local v295 = p294:WaitForChild("Subject")
    local v_u_296 = v295:WaitForChild("Box")
    local v_u_297 = v295:WaitForChild("List")
    v_u_268 = v_u_296
    v_u_269 = v_u_297
    for v298, v_u_299 in v_u_7.Kinds do
        local v_u_300 = p294:FindFirstChild("Templates"):FindFirstChild("SubjectOption"):Clone()
        v_u_300.Name = v_u_299
        v_u_300.LayoutOrder = v298
        v_u_300.Visible = true
        v_u_300:FindFirstChild("Name").Text = v_u_193[v_u_299] or v_u_299
        v_u_300.MouseEnter:Connect(function()
            -- upvalues: (copy) v_u_299, (ref) v_u_19, (copy) v_u_300
            if v_u_299 ~= v_u_19.Subject then
                v_u_300.BackgroundTransparency = 0.5
            end
        end)
        v_u_300.MouseLeave:Connect(v_u_289)
        v_u_300.Activated:Connect(function()
            -- upvalues: (ref) v_u_19, (copy) v_u_299, (ref) v_u_269, (ref) v_u_268, (ref) v_u_289, (ref) v_u_25, (ref) v_u_18
            v_u_19.Subject = v_u_299
            local v301 = v_u_269
            if v301 ~= nil then
                v301.Visible = false
                local v302 = v_u_268
                if v302 then
                    v302 = v302:FindFirstChild("Chevron")
                end
                if v302 then
                    v302.Rotation = 0
                end
            end
            v_u_289()
            if v_u_25 then
                v_u_18.Next()
            end
        end)
        v_u_300.Parent = v_u_297
        v_u_270[v_u_299] = v_u_300
    end
    v_u_296.Activated:Connect(function()
        -- upvalues: (copy) v_u_297, (ref) v_u_269, (ref) v_u_268, (ref) v_u_293
        local v303 = not v_u_297.Visible
        local v304 = v_u_269
        if v304 ~= nil then
            v304.Visible = v303
            local v305 = v_u_268
            if v305 then
                v305 = v305:FindFirstChild("Chevron")
            end
            if v305 then
                v305.Rotation = v303 and 180 or 0
            end
            if v303 then
                task.spawn(v_u_293)
            end
        end
    end)
    v_u_6.InputBegan:Connect(function(p306)
        -- upvalues: (copy) v_u_297, (ref) v_u_2, (copy) v_u_296, (ref) v_u_269, (ref) v_u_268
        if v_u_297.Visible then
            local v307 = p306.UserInputType
            if v307 == Enum.UserInputType.MouseButton1 or v307 == Enum.UserInputType.Touch then
                local v308 = Vector2.new(p306.Position.X, p306.Position.Y)
                local v309 = v_u_297
                local v310 = v309.AbsolutePosition
                local v311 = v309.AbsoluteSize
                local v312 = v308.Y + v_u_2:GetGuiInset().Y
                local v313
                if v308.X >= v310.X and (v308.X <= v310.X + v311.X and v310.Y <= v312) then
                    v313 = v312 <= v310.Y + v311.Y
                else
                    v313 = false
                end
                if not v313 then
                    local v314 = v_u_296
                    local v315 = v314.AbsolutePosition
                    local v316 = v314.AbsoluteSize
                    local v317 = v308.Y + v_u_2:GetGuiInset().Y
                    local v318
                    if v308.X >= v315.X and (v308.X <= v315.X + v316.X and v315.Y <= v317) then
                        v318 = v317 <= v315.Y + v316.Y
                    else
                        v318 = false
                    end
                    if not v318 then
                        local v319 = v_u_269
                        if v319 == nil then
                            return
                        end
                        v319.Visible = false
                        local v320 = v_u_268
                        if v320 then
                            v320 = v320:FindFirstChild("Chevron")
                        end
                        if v320 then
                            v320.Rotation = 0
                        end
                    end
                end
            end
        else
            return
        end
    end)
    v_u_289()
end
local v_u_322 = {}
local v_u_323 = nil
local function v_u_336(p324) -- name: buildShots
    -- upvalues: (ref) v_u_323, (copy) v_u_8, (copy) v_u_192, (copy) v_u_322, (copy) v_u_17, (ref) v_u_46, (ref) v_u_25, (ref) v_u_28, (copy) v_u_18
    local v325 = p324:WaitForChild("Shots")
    local v326 = p324:FindFirstChild("ShotsHint")
    if v326 then
        v326 = v326:FindFirstChild("Text")
    end
    v_u_323 = v326
    for v327, v_u_328 in v_u_8.Order do
        local v329 = p324:FindFirstChild("Templates"):FindFirstChild("ShotChip"):Clone()
        v329.Name = v_u_328
        v329.LayoutOrder = v327
        v329.Visible = true
        v329:FindFirstChild("Name").Text = v_u_192[v_u_328] or v_u_328
        local v330 = v329:FindFirstChild("Film")
        v_u_322[v_u_328] = {
            ["Chip"] = v329,
            ["Check"] = v329:FindFirstChild("Check"),
            ["Film"] = v330
        }
        v329.Activated:Connect(function()
            -- upvalues: (ref) v_u_17, (copy) v_u_328, (ref) v_u_46
            if v_u_17[v_u_328] then
                local v331 = 0
                for _, v332 in v_u_17 do
                    v331 = v331 + (v332 and 1 or 0)
                end
                if v331 <= 1 then
                    return
                end
            end
            v_u_17[v_u_328] = not v_u_17[v_u_328]
            v_u_46()
        end)
        v330.Activated:Connect(function()
            -- upvalues: (ref) v_u_25, (ref) v_u_28, (copy) v_u_328, (ref) v_u_18, (ref) v_u_46
            if v_u_25 and v_u_28 == v_u_328 then
                v_u_18.Start(nil)
            else
                task.spawn(v_u_18.Start, v_u_328)
            end
            v_u_46()
        end)
        v329.MouseEnter:Connect(function()
            -- upvalues: (ref) v_u_323, (copy) v_u_328, (ref) v_u_192, (ref) v_u_8
            local v333 = v_u_323
            if v333 then
                local v334 = v_u_328
                v333.Text = (v_u_192[v334] or v334) .. ": " .. (v_u_8.Info[v_u_328] or "")
            end
        end)
        v329.MouseLeave:Connect(function()
            -- upvalues: (ref) v_u_323
            local v335 = v_u_323
            if v335 then
                v335.Text = "Film plays just that shot. Hover a shot to see what it does."
            end
        end)
        v329.Parent = v325
    end
end
local function v_u_337() -- name: togglePause
    -- upvalues: (ref) v_u_25, (ref) v_u_26, (ref) v_u_46
    if v_u_25 then
        v_u_26 = not v_u_26
        v_u_46()
    end
end
local function v_u_338() end
local function v_u_356() -- name: build
    -- upvalues: (ref) v_u_23, (copy) v_u_11, (ref) v_u_21, (ref) v_u_22, (ref) v_u_338, (copy) v_u_267, (copy) v_u_19, (ref) v_u_25, (copy) v_u_18, (ref) v_u_46, (copy) v_u_321, (copy) v_u_336, (copy) v_u_231, (copy) v_u_246, (ref) v_u_42, (ref) v_u_43, (copy) v_u_56, (copy) v_u_337
    if v_u_23 then
        return true
    end
    local v339 = v_u_11:WaitForChild("PlayerGui")
    local v340 = v339:FindFirstChild("CinemaGui") or v339:WaitForChild("CinemaGui", 5)
    if v340 == nil then
        warn("[Cinema] StarterGui.CinemaGui is missing (run MapBuild/CinemaGuiBuild.luau)")
        return false
    end
    local v341 = v340:WaitForChild("Panel")
    if v341:FindFirstChild("Transport") == nil or v341:WaitForChild("Templates"):FindFirstChild("SegRow") == nil then
        warn("[Cinema] StarterGui.CinemaGui is the old layout: run MapBuild/CinemaGuiBuild.luau in Edit mode")
        return false
    end
    v_u_21 = v340
    v_u_22 = v341
    v_u_338 = v_u_267(v341, 3, "Mode", { "Shots", "Free cam" }, function()
        -- upvalues: (ref) v_u_19
        return v_u_19.Mode == "Free" and "Free cam" or "Shots"
    end, function(p342)
        -- upvalues: (ref) v_u_25, (ref) v_u_18, (ref) v_u_19, (ref) v_u_46
        if (p342 == "Free cam" and "Free" or "Shots") == "Free" then
            if v_u_25 then
                v_u_18.StartFree()
            else
                v_u_19.Mode = "Free"
            end
        elseif v_u_25 then
            task.spawn(v_u_18.Start, nil)
        else
            v_u_19.Mode = "Shots"
        end
        v_u_46()
    end)
    v_u_321(v341)
    v_u_336(v341)
    v_u_231(v341, 31, "Speed", 0.25, 3, 0.05, function()
        -- upvalues: (ref) v_u_19
        return v_u_19.Speed
    end, function(p343)
        -- upvalues: (ref) v_u_19
        v_u_19.Speed = p343
    end, function(p344)
        local v345 = string.format
        local v346 = p344 * 100 + 0.5
        return v345("%gx", math.floor(v346) / 100)
    end)
    v_u_231(v341, 32, "Shot length", 4, 30, 1, function()
        -- upvalues: (ref) v_u_19
        return v_u_19.Length
    end, function(p347)
        -- upvalues: (ref) v_u_19
        v_u_19.Length = p347
    end, function(p348)
        return string.format("%d s", p348)
    end)
    v_u_231(v341, 33, "Field of view", 19, 100, 1, function()
        -- upvalues: (ref) v_u_19
        return v_u_19.Fov <= 0 and 19 or v_u_19.Fov
    end, function(p349)
        -- upvalues: (ref) v_u_19
        v_u_19.Fov = p349 <= 19 and 0 or p349
    end, function(p350)
        return p350 <= 19 and "Auto" or string.format("%d", p350)
    end)
    v_u_267(v341, 34, "Transition", { "Cut", "Blend" }, function()
        -- upvalues: (ref) v_u_19
        return v_u_19.Transition
    end, function(p351)
        -- upvalues: (ref) v_u_19
        v_u_19.Transition = p351
    end)
    v_u_246(v341, 35, "Depth of field", function()
        -- upvalues: (ref) v_u_19
        return v_u_19.Dof
    end, function(p352)
        -- upvalues: (ref) v_u_19, (ref) v_u_25, (ref) v_u_42, (ref) v_u_43
        v_u_19.Dof = p352
        if v_u_25 then
            if p352 and v_u_42 == nil then
                local v353 = Instance.new("DepthOfFieldEffect")
                v353.Name = "CinemaDof"
                v353.FarIntensity = 0.32
                v353.NearIntensity = 0.18
                v353.FocusDistance = v_u_43
                v353.InFocusRadius = 20
                v353.Parent = workspace.CurrentCamera
                v_u_42 = v353
                return
            end
            if not p352 and v_u_42 then
                v_u_42:Destroy()
                v_u_42 = nil
            end
        end
    end)
    v_u_246(v341, 36, "Letterbox", function()
        -- upvalues: (ref) v_u_19
        return v_u_19.Letterbox
    end, function(p354)
        -- upvalues: (ref) v_u_19, (ref) v_u_56
        v_u_19.Letterbox = p354
        v_u_56()
    end)
    local v355 = v341:WaitForChild("Transport")
    v355:WaitForChild("Film").Activated:Connect(function()
        -- upvalues: (ref) v_u_25, (ref) v_u_18, (ref) v_u_19
        if v_u_25 then
            v_u_18.Stop()
            return
        elseif v_u_19.Mode == "Free" then
            v_u_18.StartFree()
        else
            task.spawn(v_u_18.Start, nil)
        end
    end)
    v355:WaitForChild("Pause").Activated:Connect(v_u_337)
    v355:WaitForChild("Next").Activated:Connect(v_u_18.Next)
    v341:WaitForChild("Header"):WaitForChild("Close").Activated:Connect(v_u_18.Close)
    v_u_23 = true
    return true
end
v_u_47 = function()
    -- upvalues: (ref) v_u_22, (ref) v_u_32, (ref) v_u_25, (ref) v_u_33
    local v357 = v_u_22
    if v357 ~= nil and v357.Visible then
        local v358 = v357:FindFirstChild("Now")
        if v358 then
            v358 = v358:FindFirstChild("Progress")
        end
        if v358 then
            v358 = v358:FindFirstChild("Fill")
        end
        if v358 then
            local v359 = v_u_32
            local v360
            if v_u_25 and (v359 and v359.Duration > 0) then
                local v361 = v_u_33 / v359.Duration
                v360 = math.clamp(v361, 0, 1)
            else
                v360 = 0
            end
            v358.Size = UDim2.fromScale(v360, 1)
        end
    end
end
v_u_46 = function()
    -- upvalues: (ref) v_u_21, (ref) v_u_22, (ref) v_u_24, (ref) v_u_25, (ref) v_u_27, (copy) v_u_6, (ref) v_u_269, (ref) v_u_268, (copy) v_u_322, (copy) v_u_17, (copy) v_u_12, (copy) v_u_190, (copy) v_u_16, (copy) v_u_191, (ref) v_u_28, (copy) v_u_14, (copy) v_u_13, (copy) v_u_15, (ref) v_u_26, (ref) v_u_81, (ref) v_u_338, (ref) v_u_32, (copy) v_u_19, (ref) v_u_88, (copy) v_u_194, (copy) v_u_192, (ref) v_u_33, (copy) v_u_289, (ref) v_u_47
    local v362 = v_u_21
    local v363 = v_u_22
    if v362 ~= nil and v363 ~= nil then
        v362.Enabled = v_u_24 or v_u_25
        local v364 = v_u_24
        if v364 then
            v364 = v_u_27 or not v_u_25
        end
        v363.Visible = v364
        if v_u_25 then
            v_u_6.MouseIconEnabled = v363.Visible
        end
        if not v363.Visible then
            local v365 = v_u_269
            if v365 ~= nil then
                v365.Visible = false
                local v366 = v_u_268
                if v366 then
                    v366 = v366:FindFirstChild("Chevron")
                end
                if v366 then
                    v366.Rotation = 0
                end
            end
        end
        for v367, v368 in v_u_322 do
            local v369 = v_u_17[v367] == true
            local v370 = v368.Check
            local v371
            if v369 then
                v371 = v_u_12
            else
                v371 = v_u_190
            end
            v370.BackgroundColor3 = v371
            local v372 = v368.Check:FindFirstChild("Dot")
            if v372 then
                v372.Visible = v369
            end
            local v373 = v368.Chip:FindFirstChild("Name")
            if v373 then
                local v374
                if v369 then
                    v374 = v_u_16
                else
                    v374 = v_u_191
                end
                v373.TextColor3 = v374
            end
            local v375 = v_u_25
            if v375 then
                v375 = v_u_28 == v367
            end
            local v376 = v368.Film
            local v377
            if v375 then
                v377 = v_u_12
            else
                v377 = v_u_14
            end
            v376.BackgroundColor3 = v377
            local v378 = v376:FindFirstChild("Label")
            if v378 then
                local v379
                if v375 then
                    v379 = v_u_13
                else
                    v379 = v_u_16
                end
                v378.TextColor3 = v379
            end
            local v380 = v375 and "Filming" or "Film"
            local v381 = v368.Film:FindFirstChild("Label")
            if not v381 then
                continue
            end
            v381.Text = v380
        end
        local v382 = v363:FindFirstChild("Transport")
        local v383
        if v382 then
            v383 = v382:FindFirstChild("Film")
        else
            v383 = v382
        end
        if v383 then
            local v384
            if v_u_25 then
                v384 = v_u_15
            else
                v384 = v_u_12
            end
            v383.BackgroundColor3 = v384
            local v385 = v_u_25 and "Stop" or "Start filming"
            local v386 = v383:FindFirstChild("Label")
            if v386 then
                v386.Text = v385
            end
            local v387 = v383:FindFirstChild("Label")
            if v387 then
                local v388
                if v_u_25 then
                    v388 = v_u_16
                else
                    v388 = v_u_13
                end
                v387.TextColor3 = v388
            end
        end
        local v389
        if v382 then
            v389 = v382:FindFirstChild("Pause")
        else
            v389 = v382
        end
        if v389 then
            local v390 = v_u_25
            if v390 then
                v390 = v_u_26
            end
            local v391
            if v390 then
                v391 = v_u_12
            else
                v391 = v_u_14
            end
            v389.BackgroundColor3 = v391
            local v392 = v389:FindFirstChild("Label")
            if v392 then
                local v393
                if v390 then
                    v393 = v_u_13
                else
                    v393 = v_u_16
                end
                v392.TextColor3 = v393
            end
            local v394 = v_u_26 and "Resume" or "Pause"
            local v395 = v389:FindFirstChild("Label")
            if v395 then
                v395.Text = v394
            end
            v389.BackgroundTransparency = v_u_25 and 0 or 0.5
        end
        if v382 then
            v382 = v382:FindFirstChild("Next")
        end
        if v382 then
            v382.BackgroundTransparency = v_u_25 and not v_u_81 and 0 or 0.5
        end
        v_u_338()
        local v396 = v363:FindFirstChild("Now")
        if v396 then
            local v397 = v396:FindFirstChild("State")
            local v398 = v396:FindFirstChild("Shot")
            local v399 = v396:FindFirstChild("Time")
            local v400 = v_u_32
            if v_u_25 then
                if v_u_81 then
                    v397.Text = v_u_26 and "Free cam, paused" or "Free cam"
                    local v401
                    if v_u_26 then
                        v401 = v_u_15
                    else
                        v401 = v_u_12
                    end
                    v397.TextColor3 = v401
                    v398.Text = "WASD move, Q E down up, <font color=\"#C8F25A\">hold right mouse</font> to look"
                    local v402 = string.format
                    local v403 = v_u_88 + 0.5
                    v399.Text = v402("%d studs/s, wheel to change", (math.floor(v403)))
                elseif v400 == nil then
                    v397.Text = "Filming"
                    v397.TextColor3 = v_u_12
                    v398.Text = "Reading the map"
                    v399.Text = ""
                else
                    v397.Text = v_u_26 and "Paused" or (v_u_28 and "Filming one shot" or "Filming the reel")
                    local v404
                    if v_u_26 then
                        v404 = v_u_15
                    else
                        v404 = v_u_12
                    end
                    v397.TextColor3 = v404
                    local v405 = v400.Subject
                    local v406
                    if v405 then
                        v406 = v_u_194[v405.Kind] or v405.Name
                    else
                        v406 = nil
                    end
                    local v407 = not v406 and "" or " <font color=\"#C9BFD3\">on</font> " .. v406
                    local v408 = v400.Name
                    v398.Text = (v_u_192[v408] or v408) .. v407
                    local v409 = string.format
                    local v410 = v_u_33 / v_u_19.Speed
                    local v411 = math.floor(v410)
                    local v412 = v400.Duration / v_u_19.Speed + 0.5
                    v399.Text = v409("%d of %d s", v411, (math.floor(v412)))
                end
            else
                v397.Text = "Not filming"
                v397.TextColor3 = v_u_191
                v398.Text = v_u_19.Mode == "Free" and "Free cam: start filming, then fly it yourself" or "Pick a subject and shots, then start filming"
                v399.Text = ""
            end
        end
        v_u_289()
        v_u_47()
    end
end
local v_u_413 = nil
local function v_u_417(p414, p415) -- name: onKey
    -- upvalues: (copy) v_u_6, (ref) v_u_25, (ref) v_u_27, (ref) v_u_46, (copy) v_u_18, (ref) v_u_26, (copy) v_u_19
    if p415 or v_u_6:GetFocusedTextBox() then
        return
    else
        local v416 = p414.KeyCode
        if v416 == Enum.KeyCode.H and v_u_25 then
            v_u_27 = not v_u_27
            v_u_46()
            return
        elseif v416 == Enum.KeyCode.N then
            v_u_18.Next()
        elseif v416 == Enum.KeyCode.P then
            if v_u_25 then
                v_u_26 = not v_u_26
                v_u_46()
                return
            end
        elseif v416 == Enum.KeyCode.F then
            if (v_u_19.Mode == "Free" and "Shots" or "Free") == "Free" then
                if v_u_25 then
                    v_u_18.StartFree()
                else
                    v_u_19.Mode = "Free"
                end
            elseif v_u_25 then
                task.spawn(v_u_18.Start, nil)
            else
                v_u_19.Mode = "Shots"
            end
            v_u_46()
        end
    end
end
local v_u_418 = false
function v_u_18.SetMenuOpen(p419) -- name: SetMenuOpen
    -- upvalues: (copy) v_u_356, (ref) v_u_24, (copy) v_u_4, (copy) v_u_3, (ref) v_u_418, (ref) v_u_27, (ref) v_u_413, (copy) v_u_6, (copy) v_u_417, (ref) v_u_25, (ref) v_u_46
    if not p419 or v_u_356() then
        local v420 = v_u_24 ~= p419
        v_u_24 = p419
        local v421 = require
        local v422 = v_u_4:WaitForChild("Services"):WaitForChild("ViewmodelService")
        local v423, v424 = pcall(v421, v422:WaitForChild("ShoulderCamera"))
        if v423 and v420 then
            v424.SetCursorFree(p419)
        end
        local v425 = v_u_4:FindFirstChild("Inputs")
        if v425 then
            v425 = v425:FindFirstChild("Gameplay")
        end
        if v425 then
            if p419 and (v_u_3.LocalPlayer.Character and v425.Enabled) then
                v425.Enabled = false
                v_u_418 = true
            elseif not p419 and v_u_418 then
                v425.Enabled = true
                v_u_418 = false
            end
        end
        if p419 then
            v_u_27 = true
            if v_u_413 == nil then
                v_u_413 = v_u_6.InputBegan:Connect(v_u_417)
            end
        elseif not v_u_25 and v_u_413 then
            v_u_413:Disconnect()
            v_u_413 = nil
        end
        v_u_46()
    end
end
function v_u_18.IsMenuOpen() -- name: IsMenuOpen
    -- upvalues: (ref) v_u_24
    return v_u_24
end
function v_u_18.Close() -- name: Close
    -- upvalues: (copy) v_u_18, (ref) v_u_413
    v_u_18.Stop()
    v_u_18.SetMenuOpen(false)
    if v_u_413 then
        v_u_413:Disconnect()
        v_u_413 = nil
    end
end
function v_u_18.Debug() -- name: Debug
    -- upvalues: (ref) v_u_25, (ref) v_u_26, (ref) v_u_32, (ref) v_u_81, (ref) v_u_35, (ref) v_u_33, (ref) v_u_30, (copy) v_u_19, (copy) v_u_10
    local v426 = {
        ["Playing"] = v_u_25,
        ["Paused"] = v_u_26
    }
    local v427 = v_u_32
    if v427 then
        v427 = v_u_32.Name
    end
    v426.Shot = v427
    v426.Free = v_u_81
    v426.Take = v_u_35
    local v428 = v_u_32 and v_u_32.Subject
    if v428 then
        v428 = v_u_32.Subject.Name
    end
    v426.Subject = v428
    v426.T = v_u_33
    local v429 = v_u_32
    if v429 then
        v429 = v_u_32.Duration
    end
    v426.Duration = v429
    v426.World = v_u_30 ~= nil
    v426.Settings = v_u_19
    v426.Hidden = v_u_10.Count()
    return v426
end
v_u_18._Settings = v_u_19
function v_u_18._World()
    -- upvalues: (ref) v_u_30
    return v_u_30
end
return v_u_18
