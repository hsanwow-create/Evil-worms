local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("Players")
local v_u_3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = game:GetService("TweenService")
local v7 = v_u_3:WaitForChild("WormSwarm")
local v8 = require(v7:WaitForChild("Config"))
local v_u_9 = require(v7:WaitForChild("BallPackets"))
local v_u_10 = require(v7:WaitForChild("ClientState"))
local v11 = v_u_3:WaitForChild("Services")
local v_u_12 = require(v11:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_13 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_14 = require(v11:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_15 = require(v11:WaitForChild("ViewmodelService"):WaitForChild("ShoulderCamera"))
local v_u_16 = v8.Ball
local v_u_17 = {
    Enum.HumanoidStateType.GettingUp,
    Enum.HumanoidStateType.Running,
    Enum.HumanoidStateType.Jumping,
    Enum.HumanoidStateType.Climbing,
    Enum.HumanoidStateType.FallingDown,
    Enum.HumanoidStateType.Ragdoll
}
local v18 = {}
local v_u_19 = v_u_2.LocalPlayer
local function v_u_24() -- name: menuOverFight
    -- upvalues: (copy) v_u_19
    local v20 = v_u_19:FindFirstChild("PlayerGui")
    for _, v21 in { "SettingsGui", "LeaveGui" } do
        local v22
        if v20 then
            v22 = v20:FindFirstChild(v21)
        else
            v22 = v20
        end
        local v23
        if v22 then
            v23 = v22:FindFirstChild("Dim")
        else
            v23 = v22
        end
        if not (v22 and (v22:IsA("ScreenGui") and (v22.Enabled and (v23 and (v23:IsA("GuiButton") and v23.Modal))))) then
            continue
        end
        return true
    end
    return false
end
local v_u_25 = nil
local v_u_26 = nil
local v_u_27 = nil
local v_u_28 = nil
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = nil
local v_u_32 = nil
local v_u_33 = nil
local v_u_34 = nil
local v_u_35 = nil
local v_u_36 = Random.new()
local v_u_37 = {
    Enum.KeyCode.W,
    Enum.KeyCode.A,
    Enum.KeyCode.S,
    Enum.KeyCode.D,
    Enum.KeyCode.Up,
    Enum.KeyCode.Down,
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
    Enum.KeyCode.Thumbstick1
}
local function v_u_43(p38) -- name: movers
    -- upvalues: (ref) v_u_27, (ref) v_u_28
    if v_u_27 and (v_u_27.Parent and (v_u_28 and (v_u_28.Parent and v_u_27.Parent.Parent == p38.Parent))) then
        return v_u_27, v_u_28
    end
    local v39 = p38:FindFirstChild("WormBallDrag")
    if v39 == nil then
        v39 = Instance.new("Attachment")
        v39.Name = "WormBallDrag"
        v39.Parent = p38
    end
    local v40 = Instance.new("Folder")
    v40.Name = "WormBallMovers"
    local v41 = Instance.new("AlignPosition")
    v41.Mode = Enum.PositionAlignmentMode.OneAttachment
    v41.Attachment0 = v39
    v41.MaxForce = 200000
    v41.MaxVelocity = 90
    v41.Responsiveness = 35
    v41.Enabled = false
    v41.Parent = v40
    local v42 = Instance.new("AngularVelocity")
    v42.Attachment0 = v39
    v42.MaxTorque = 40000
    v42.RelativeTo = Enum.ActuatorRelativeTo.World
    v42.Enabled = false
    v42.Parent = v40
    v40.Parent = p38.Parent
    v_u_27 = v41
    v_u_28 = v42
    return v41, v42
end
local function v_u_46(p44) -- name: bounce
    -- upvalues: (copy) v_u_6
    if p44 ~= nil then
        local v45 = p44:FindFirstChildOfClass("UIScale")
        if v45 then
            v45.Scale = 1.08
            v_u_6:Create(v45, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ["Scale"] = 1
            }):Play()
        end
    end
end
local function v_u_50(p47) -- name: ballNow
    -- upvalues: (copy) v_u_10
    for _, v48 in v_u_10.Balls or {} do
        if v48.Id ~= p47 then
            continue
        end
        return v48.Pos, v48.Radius
    end
    local v49 = v_u_10.BallCenters
    if v49 then
        v49 = v_u_10.BallCenters[p47]
    end
    return v49, nil
end
local function v_u_82(p51, p52) -- name: onCaught
    -- upvalues: (copy) v_u_19, (ref) v_u_26, (copy) v_u_13, (copy) v_u_50, (copy) v_u_16, (copy) v_u_36, (ref) v_u_25, (ref) v_u_30, (ref) v_u_31, (copy) v_u_1, (copy) v_u_37, (copy) v_u_17, (copy) v_u_43, (ref) v_u_29, (copy) v_u_15, (ref) v_u_32, (ref) v_u_33, (copy) v_u_5, (ref) v_u_35, (copy) v_u_12
    local v53 = v_u_19.Character
    local v54
    if v53 then
        v54 = v53:FindFirstChild("HumanoidRootPart")
    else
        v54 = v53
    end
    local v55
    if v53 then
        v55 = v53:FindFirstChildOfClass("Humanoid")
    else
        v55 = v53
    end
    if v53 ~= nil and (v54 ~= nil and (v55 ~= nil and not v_u_26)) then
        v_u_13.Impulse(1.2, 0.45, 12)
        local v56, v57 = v_u_50(p51)
        local v58 = v56 or v54.Position
        local v59 = v57 or v_u_16.RadiusAtForm
        local v60 = v54.Position - v58
        local v61 = {
            ["Ball"] = nil,
            ["Until"] = nil,
            ["Total"] = nil,
            ["Angle"] = nil,
            ["Spin"] = nil,
            ["Center"] = nil,
            ["Radius"] = nil,
            ["Parts"] = nil,
            ["CameraMode"] = nil,
            ["MinZoom"] = nil,
            ["MaxZoom"] = nil,
            ["Zoom"] = 14,
            ["Ball"] = p51,
            ["Until"] = os.clock() + p52,
            ["Total"] = p52
        }
        local v62 = v60.Z
        local v63 = v60.X
        v61.Angle = math.atan2(v62, v63)
        v61.Spin = v_u_36:NextNumber() < 0.5 and 1 or -1
        v61.Center = v58
        v61.Radius = v59
        v61.Parts = {}
        v61.CameraMode = v_u_19.CameraMode
        v61.MinZoom = game:GetService("StarterPlayer").CameraMinZoomDistance
        v61.MaxZoom = game:GetService("StarterPlayer").CameraMaxZoomDistance
        v_u_26 = v61
        v_u_25.SetLocked(true)
        v_u_30.Enabled = false
        v_u_31.Enabled = true
        local v64 = v_u_37
        v_u_1:BindActionAtPriority("WormBallBlockMove", function()
            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value + 100, table.unpack(v64))
        for _, v65 in v_u_17 do
            v55:SetStateEnabled(v65, false)
        end
        v55:ChangeState(Enum.HumanoidStateType.Physics)
        for _, v66 in v53:GetDescendants() do
            if not v66:IsA("BasePart") or (v66 == v54 or (v66:FindFirstAncestorWhichIsA("Accessory") or v66:FindFirstAncestorWhichIsA("Tool"))) then
                continue
            end
            local v67 = v61.Parts
            local v68 = {
                ["Part"] = v66,
                ["CanCollide"] = v66.CanCollide,
                ["Group"] = v66.CollisionGroup
            }
            table.insert(v67, v68)
            v66.CollisionGroup = "WormBallRagdoll"
            v66.CanCollide = true
        end
        local v69 = v61.Parts
        local v70 = {
            ["Part"] = v54,
            ["CanCollide"] = v54.CanCollide,
            ["Group"] = v54.CollisionGroup
        }
        table.insert(v69, v70)
        v54.CanCollide = false
        local v71, v72 = v_u_43(v54)
        v71.Position = v54.Position
        v71.Enabled = true
        local v73 = v_u_36:NextNumber(-1, 1)
        local v74 = v_u_36:NextNumber(-1, 1)
        local v75 = v_u_36
        v72.AngularVelocity = Vector3.new(v73, v74, v75:NextNumber(-1, 1)).Unit * 6
        v72.Enabled = true
        v_u_29.CFrame = CFrame.new(v61.Center)
        v_u_15.HoldZoom("WormBall", true)
        v_u_19.CameraMode = Enum.CameraMode.Classic
        local v76 = v61.Radius * 3
        v61.Zoom = math.max(v76, 14)
        local v77 = v_u_19
        local v78 = v61.MaxZoom
        local v79 = v61.Zoom
        v77.CameraMaxZoomDistance = math.max(v78, v79)
        v_u_19.CameraMinZoomDistance = v61.Zoom
        workspace.CurrentCamera.CameraSubject = v_u_29
        if v_u_32 then
            v_u_32.Visible = true
            if v_u_33 then
                local v80 = v_u_33
                local v81 = v_u_5.PreferredInput
                v80.Text = v81 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v81 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
            end
        end
        if v_u_35 then
            v_u_35.Visible = v_u_5.PreferredInput == Enum.PreferredInput.Touch
        end
        v_u_12.Play(v_u_12.Has("Ball.Catch") and "Ball.Catch" or "Worm.Death", nil)
    end
end
local function v_u_94() -- name: onReleased
    -- upvalues: (ref) v_u_26, (ref) v_u_27, (ref) v_u_28, (copy) v_u_19, (copy) v_u_16, (copy) v_u_17, (copy) v_u_15, (ref) v_u_31, (ref) v_u_30, (copy) v_u_24, (copy) v_u_1, (ref) v_u_25, (ref) v_u_32, (ref) v_u_33, (copy) v_u_5, (ref) v_u_35
    local v_u_83 = v_u_26
    if v_u_83 == nil then
        if v_u_27 then
            v_u_27.Enabled = false
        end
        if v_u_28 then
            v_u_28.Enabled = false
        end
    else
        v_u_26 = nil
        local v_u_84 = v_u_19.Character
        local v_u_85
        if v_u_84 then
            v_u_85 = v_u_84:FindFirstChild("HumanoidRootPart")
        else
            v_u_85 = v_u_84
        end
        if v_u_84 then
            v_u_84 = v_u_84:FindFirstChildOfClass("Humanoid")
        end
        local function v89()
            -- upvalues: (ref) v_u_27, (ref) v_u_28, (copy) v_u_83, (copy) v_u_85, (ref) v_u_16, (copy) v_u_84, (ref) v_u_17, (ref) v_u_19, (ref) v_u_15
            if v_u_27 then
                v_u_27.Enabled = false
            end
            if v_u_28 then
                v_u_28.Enabled = false
            end
            for _, v86 in v_u_83.Parts do
                if not v86.Part.Parent then
                    continue
                end
                v86.Part.CanCollide = v86.CanCollide
                v86.Part.CollisionGroup = v86.Group
            end
            if v_u_85 then
                local v87 = v_u_85.AssemblyLinearVelocity
                if v87.Magnitude > v_u_16.ReleaseSpeedCap then
                    v_u_85.AssemblyLinearVelocity = v87.Unit * v_u_16.ReleaseSpeedCap
                end
                v_u_85.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            end
            if v_u_84 then
                for _, v88 in v_u_17 do
                    v_u_84:SetStateEnabled(v88, true)
                end
                v_u_84:ChangeState(Enum.HumanoidStateType.GettingUp)
                workspace.CurrentCamera.CameraSubject = v_u_84
            end
            v_u_19.CameraMinZoomDistance = v_u_83.MinZoom
            v_u_19.CameraMaxZoomDistance = v_u_83.MaxZoom
            v_u_19.CameraMode = v_u_83.CameraMode
            v_u_15.HoldZoom("WormBall", false)
        end
        local v90, v91 = pcall(v89)
        if not v90 then
            warn("[CaughtController] release restore failed: " .. tostring(v91))
        end
        v_u_31.Enabled = false
        v_u_30.Enabled = not v_u_24()
        v_u_1:UnbindAction("WormBallBlockMove")
        v_u_25.SetLocked(false)
        if v_u_32 then
            v_u_32.Visible = false
            if v_u_33 then
                local v92 = v_u_33
                local v93 = v_u_5.PreferredInput
                v92.Text = v93 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v93 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
            end
        end
        if v_u_35 then
            v_u_35.Visible = false
        end
    end
end
local function v_u_98() -- name: onEscape
    -- upvalues: (ref) v_u_26, (copy) v_u_9, (copy) v_u_16, (copy) v_u_46, (ref) v_u_32
    local v95 = v_u_26
    if v95 ~= nil then
        v_u_9.EscapeMash:Fire()
        local v96 = v95.Until - v_u_16.MashCut
        local v97 = os.clock() + 0.05
        v95.Until = math.max(v96, v97)
        v_u_46(v_u_32)
    end
end
local function v_u_115(p99) -- name: update
    -- upvalues: (ref) v_u_26, (copy) v_u_50, (copy) v_u_16, (ref) v_u_27, (ref) v_u_29, (copy) v_u_19, (ref) v_u_34
    local v100 = v_u_26
    if v100 ~= nil then
        local v101, v102 = v_u_50(v100.Ball)
        if v101 then
            v100.Center = v101
        end
        if v102 then
            v100.Radius = v102
        end
        v100.Angle = v100.Angle + v100.Spin * v_u_16.OrbitSpeed * 3.141592653589793 * 2 * p99
        local v103 = v100.Radius + v_u_16.OrbitGap
        local v104 = v100.Center
        local v105 = v100.Angle
        local v106 = math.cos(v105) * v103
        local v107 = v100.Angle
        local v108 = math.sin(v107) * v103
        local v109 = v104 + Vector3.new(v106, 0, v108)
        local v110 = os.clock() * 4.4
        local v111 = v109 + Vector3.new(0, 1, 0) * (math.sin(v110) * v_u_16.OrbitBob)
        if v_u_27 then
            v_u_27.Position = v111
        end
        v_u_29.CFrame = CFrame.new(v100.Center)
        if v_u_19.CameraMinZoomDistance ~= v100.Zoom then
            v_u_19.CameraMinZoomDistance = v100.Zoom
        end
        if workspace.CurrentCamera.CameraSubject ~= v_u_29 then
            workspace.CurrentCamera.CameraSubject = v_u_29
        end
        if v_u_34 then
            local v112 = v_u_34
            local v113 = UDim2.fromScale
            local v114 = (v100.Until - os.clock()) / v100.Total
            v112.Size = v113(math.clamp(v114, 0, 1), 1)
        end
    end
end
function v18.Init(p116) -- name: Init
    -- upvalues: (ref) v_u_25, (copy) v_u_3, (ref) v_u_30, (ref) v_u_31, (copy) v_u_98, (ref) v_u_29, (copy) v_u_19, (ref) v_u_32, (ref) v_u_33, (ref) v_u_34, (ref) v_u_35, (ref) v_u_26, (copy) v_u_5, (copy) v_u_9, (copy) v_u_2, (copy) v_u_14, (copy) v_u_12, (copy) v_u_82, (copy) v_u_94, (ref) v_u_27, (ref) v_u_28, (copy) v_u_4, (copy) v_u_115
    v_u_25 = p116
    local v117 = v_u_3:WaitForChild("Inputs")
    v_u_30 = v117:WaitForChild("Gameplay")
    v_u_31 = v117:WaitForChild("Caught")
    v_u_31.Enabled = false
    local v_u_118 = v_u_31:WaitForChild("Escape")
    v_u_118.Pressed:Connect(v_u_98)
    v_u_29 = Instance.new("Part")
    v_u_29.Name = "WormBallCamera"
    v_u_29.Anchored = true
    v_u_29.CanCollide = false
    v_u_29.CanQuery = false
    v_u_29.CanTouch = false
    v_u_29.Transparency = 1
    v_u_29.Size = Vector3.new(0.1, 0.1, 0.1)
    v_u_29.Parent = workspace.CurrentCamera
    task.spawn(function()
        -- upvalues: (ref) v_u_19, (ref) v_u_32, (ref) v_u_33, (ref) v_u_34, (ref) v_u_35, (copy) v_u_118, (ref) v_u_26, (ref) v_u_5
        local v119 = v_u_19:WaitForChild("PlayerGui"):WaitForChild("HUD")
        v_u_32 = v119:WaitForChild("EscapePrompt")
        v_u_33 = v_u_32:FindFirstChild("Title")
        v_u_34 = v_u_32:FindFirstChild("Fill", true)
        v_u_35 = v119:WaitForChild("EscapeButton")
        local v120 = Instance.new("InputBinding")
        v120.Name = "TouchEscapeButton"
        v120.UIButton = v_u_35
        v120.Parent = v_u_118
        local v121 = v_u_26 ~= nil
        if v_u_32 then
            v_u_32.Visible = v121
            if v_u_33 then
                local v122 = v_u_33
                local v123 = v_u_5.PreferredInput
                v122.Text = v123 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v123 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
            end
        end
        if v_u_35 then
            local v124 = v_u_35
            if v121 then
                v121 = v_u_5.PreferredInput == Enum.PreferredInput.Touch
            end
            v124.Visible = v121
        end
    end)
    v_u_9.PlayerCaught.OnClientEvent:Connect(function(p125, p126, p127)
        -- upvalues: (ref) v_u_2, (ref) v_u_19, (ref) v_u_14, (ref) v_u_12, (ref) v_u_82
        local v128 = v_u_2:GetPlayerByUserId(p125)
        local v129 = v128 and v128.Character
        if v129 then
            v129 = v128.Character:FindFirstChild("HumanoidRootPart")
        end
        if v129 and v128 ~= v_u_19 then
            v_u_14.Play("BallCatch", v129.CFrame)
            local v130 = v129.Position
            v_u_12.Play(v_u_12.Has("Ball.Catch") and "Ball.Catch" or "Worm.Death", v130)
        elseif v129 then
            v_u_14.Play("BallCatch", v129.CFrame)
        end
        if v128 == v_u_19 then
            v_u_82(p126, p127)
        end
    end)
    v_u_9.PlayerReleased.OnClientEvent:Connect(function(p131, _)
        -- upvalues: (ref) v_u_19, (ref) v_u_94
        if p131 == v_u_19.UserId then
            v_u_94()
        end
    end)
    v_u_9.CatchTime.OnClientEvent:Connect(function(p132)
        -- upvalues: (ref) v_u_26
        if v_u_26 then
            v_u_26.Until = os.clock() + p132
        end
    end)
    v_u_19.CharacterRemoving:Connect(function()
        -- upvalues: (ref) v_u_94, (ref) v_u_27, (ref) v_u_28
        v_u_94()
        v_u_27 = nil
        v_u_28 = nil
    end)
    v_u_5:GetPropertyChangedSignal("PreferredInput"):Connect(function()
        -- upvalues: (ref) v_u_26, (ref) v_u_32, (ref) v_u_33, (ref) v_u_5, (ref) v_u_35
        if v_u_26 then
            if v_u_32 then
                v_u_32.Visible = true
                if v_u_33 then
                    local v133 = v_u_33
                    local v134 = v_u_5.PreferredInput
                    v133.Text = v134 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v134 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
                end
            end
            if v_u_35 then
                v_u_35.Visible = v_u_5.PreferredInput == Enum.PreferredInput.Touch
            end
        end
    end)
    v_u_4:BindToRenderStep("WormBallCaught", Enum.RenderPriority.Camera.Value - 1, v_u_115)
end
function v18.IsCaught() -- name: IsCaught
    -- upvalues: (ref) v_u_26
    return v_u_26 ~= nil
end
return v18
