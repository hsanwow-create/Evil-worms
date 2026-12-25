local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("Players")
local v_u_3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = game:GetService("TweenService")
local v7 = v_u_3:WaitForChild("WormSwarm")
local v8 = require(v7:WaitForChild("Config"))
local v_u_9 = require(v7:WaitForChild("SnakePackets"))
local v_u_10 = require(v7:WaitForChild("ClientState"))
local v11 = v_u_3:WaitForChild("Services")
local v_u_12 = require(v11:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_13 = require(script.Parent:WaitForChild("StruggleAnimator"))
local v_u_14 = require(v11:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_15 = require(v11:WaitForChild("ViewmodelService"):WaitForChild("ShoulderCamera"))
local v_u_16 = v8.Snake
local v17 = {}
local v_u_18 = v_u_2.LocalPlayer
local function v_u_23() -- name: menuOverFight
    -- upvalues: (copy) v_u_18
    local v19 = v_u_18:FindFirstChild("PlayerGui")
    for _, v20 in { "SettingsGui", "LeaveGui" } do
        local v21
        if v19 then
            v21 = v19:FindFirstChild(v20)
        else
            v21 = v19
        end
        local v22
        if v21 then
            v22 = v21:FindFirstChild("Dim")
        else
            v22 = v21
        end
        if not (v21 and (v21:IsA("ScreenGui") and (v21.Enabled and (v22 and (v22:IsA("GuiButton") and v22.Modal))))) then
            continue
        end
        return true
    end
    return false
end
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = nil
local v_u_27 = nil
local v_u_28 = nil
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = nil
local v_u_32 = {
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
local function v_u_34(p33) -- name: bounce
    -- upvalues: (copy) v_u_6
    if p33 then
        p33 = p33:FindFirstChildOfClass("UIScale")
    end
    if p33 then
        p33.Scale = 1.08
        v_u_6:Create(p33, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ["Scale"] = 1
        }):Play()
    end
end
local function v_u_44(p35) -- name: onSqueezed
    -- upvalues: (copy) v_u_18, (ref) v_u_25, (ref) v_u_24, (ref) v_u_26, (ref) v_u_27, (copy) v_u_1, (copy) v_u_32, (copy) v_u_15, (ref) v_u_28, (ref) v_u_29, (copy) v_u_5, (ref) v_u_31
    local v36 = v_u_18.Character
    local v37
    if v36 then
        v37 = v36:FindFirstChildOfClass("Humanoid")
    else
        v37 = v36
    end
    if v36 ~= nil and (v37 ~= nil and not v_u_25) then
        local v38 = {
            ["Snake"] = nil,
            ["Grip"] = 1,
            ["CameraMode"] = nil,
            ["MinZoom"] = nil,
            ["MaxZoom"] = nil,
            ["Snake"] = p35,
            ["CameraMode"] = v_u_18.CameraMode,
            ["MinZoom"] = game:GetService("StarterPlayer").CameraMinZoomDistance,
            ["MaxZoom"] = game:GetService("StarterPlayer").CameraMaxZoomDistance
        }
        v_u_25 = v38
        v_u_24.SetLocked(true)
        v_u_26.Enabled = false
        v_u_27.Enabled = true
        local v39 = v_u_32
        v_u_1:BindActionAtPriority("WormSnakeBlockMove", function()
            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value + 100, table.unpack(v39))
        v_u_15.HoldZoom("WormSnake", true)
        v_u_18.CameraMode = Enum.CameraMode.Classic
        local v40 = v_u_18
        local v41 = v38.MaxZoom
        v40.CameraMaxZoomDistance = math.max(v41, 13)
        v_u_18.CameraMinZoomDistance = 13
        workspace.CurrentCamera.CameraSubject = v37
        if v_u_28 then
            v_u_28.Visible = true
            if v_u_29 then
                local v42 = v_u_29
                local v43 = v_u_5.PreferredInput
                v42.Text = v43 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v43 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
            end
        end
        if v_u_31 then
            v_u_31.Visible = v_u_5.PreferredInput == Enum.PreferredInput.Touch
        end
    end
end
local function v_u_48() -- name: onFreed
    -- upvalues: (ref) v_u_25, (copy) v_u_18, (copy) v_u_15, (ref) v_u_27, (ref) v_u_26, (copy) v_u_23, (copy) v_u_1, (ref) v_u_24, (ref) v_u_28, (ref) v_u_29, (copy) v_u_5, (ref) v_u_31
    local v45 = v_u_25
    if v45 ~= nil then
        v_u_25 = nil
        v_u_18.CameraMinZoomDistance = v45.MinZoom
        v_u_18.CameraMaxZoomDistance = v45.MaxZoom
        v_u_18.CameraMode = v45.CameraMode
        v_u_15.HoldZoom("WormSnake", false)
        v_u_27.Enabled = false
        v_u_26.Enabled = not v_u_23()
        v_u_1:UnbindAction("WormSnakeBlockMove")
        v_u_24.SetLocked(false)
        if v_u_28 then
            v_u_28.Visible = false
            if v_u_29 then
                local v46 = v_u_29
                local v47 = v_u_5.PreferredInput
                v46.Text = v47 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v47 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
            end
        end
        if v_u_31 then
            v_u_31.Visible = false
        end
    end
end
local function v_u_51() -- name: onEscape
    -- upvalues: (ref) v_u_25, (copy) v_u_9, (copy) v_u_18, (copy) v_u_13, (copy) v_u_16, (copy) v_u_34, (ref) v_u_28
    local v49 = v_u_25
    if v49 ~= nil then
        v_u_9.EscapeMash:Fire()
        if v_u_18.Character then
            v_u_13.Heave(v_u_18.Character)
        end
        local v50 = v49.Grip - 1 / v_u_16.EscapePresses
        v49.Grip = math.max(v50, 0)
        v_u_34(v_u_28)
    end
end
local function v_u_56(_) -- name: update
    -- upvalues: (ref) v_u_25, (copy) v_u_18, (ref) v_u_30
    local v52 = v_u_25
    if v52 ~= nil then
        if v_u_18.CameraMinZoomDistance ~= 13 then
            v_u_18.CameraMinZoomDistance = 13
        end
        if v_u_30 then
            local v53 = v_u_30
            local v54 = UDim2.fromScale
            local v55 = v52.Grip
            v53.Size = v54(math.clamp(v55, 0, 1), 1)
        end
    end
end
function v17.Init(p57) -- name: Init
    -- upvalues: (ref) v_u_24, (copy) v_u_3, (ref) v_u_26, (ref) v_u_27, (copy) v_u_51, (copy) v_u_18, (ref) v_u_28, (ref) v_u_29, (ref) v_u_30, (ref) v_u_31, (ref) v_u_25, (copy) v_u_5, (copy) v_u_10, (copy) v_u_9, (copy) v_u_2, (copy) v_u_13, (copy) v_u_14, (copy) v_u_12, (copy) v_u_44, (copy) v_u_48, (copy) v_u_4, (copy) v_u_56
    v_u_24 = p57
    local v58 = v_u_3:WaitForChild("Inputs")
    v_u_26 = v58:WaitForChild("Gameplay")
    v_u_27 = v58:WaitForChild("Caught")
    v_u_27:WaitForChild("Escape").Pressed:Connect(v_u_51)
    task.spawn(function()
        -- upvalues: (ref) v_u_18, (ref) v_u_28, (ref) v_u_29, (ref) v_u_30, (ref) v_u_31, (ref) v_u_25, (ref) v_u_5
        local v59 = v_u_18:WaitForChild("PlayerGui"):WaitForChild("HUD")
        v_u_28 = v59:WaitForChild("EscapePrompt")
        v_u_29 = v_u_28:FindFirstChild("Title")
        v_u_30 = v_u_28:FindFirstChild("Fill", true)
        v_u_31 = v59:WaitForChild("EscapeButton")
        if v_u_25 then
            if v_u_28 then
                v_u_28.Visible = true
                if v_u_29 then
                    local v60 = v_u_29
                    local v61 = v_u_5.PreferredInput
                    v60.Text = v61 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v61 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
                end
            end
            if v_u_31 then
                v_u_31.Visible = v_u_5.PreferredInput == Enum.PreferredInput.Touch
            end
        end
    end)
    local v_u_62 = {}
    v_u_10.SnakeVictims = v_u_62
    v_u_9.PlayerSqueezed.OnClientEvent:Connect(function(p63, p64)
        -- upvalues: (ref) v_u_2, (copy) v_u_62, (ref) v_u_13, (ref) v_u_18, (ref) v_u_14, (ref) v_u_12, (ref) v_u_44
        local v65 = v_u_2:GetPlayerByUserId(p63)
        if v65 then
            v_u_62[p64] = v65
            if v65.Character then
                v_u_13.Start(v65.Character, v65 == v_u_18)
            end
        end
        local v66 = v65 and v65.Character
        if v66 then
            v66 = v65.Character:FindFirstChild("HumanoidRootPart")
        end
        if v66 then
            v_u_14.Play("BallCatch", v66.CFrame)
            local v67
            if v65 == v_u_18 then
                v67 = nil
            else
                v67 = v66.Position
            end
            v_u_12.Play(v_u_12.Has("Ball.Catch") and "Ball.Catch" or "Worm.Death", v67)
        end
        if v65 == v_u_18 then
            v_u_44(p64)
        end
    end)
    v_u_9.PlayerFreed.OnClientEvent:Connect(function(p68, p69)
        -- upvalues: (copy) v_u_62, (ref) v_u_2, (ref) v_u_13, (ref) v_u_9, (ref) v_u_18, (ref) v_u_48
        for v70, v71 in v_u_62 do
            if v71.UserId ~= p68 then
                continue
            end
            v_u_62[v70] = nil
        end
        local v72 = v_u_2:GetPlayerByUserId(p68)
        if v72 and v72.Character then
            v_u_13.Stop(v72.Character, p69 == v_u_9.FreeReason.Escaped)
        end
        if p68 == v_u_18.UserId then
            v_u_48()
        end
    end)
    v_u_9.Grip.OnClientEvent:Connect(function(p73)
        -- upvalues: (ref) v_u_25
        if v_u_25 then
            v_u_25.Grip = p73
        end
    end)
    v_u_18.CharacterRemoving:Connect(v_u_48)
    v_u_5:GetPropertyChangedSignal("PreferredInput"):Connect(function()
        -- upvalues: (ref) v_u_25, (ref) v_u_28, (ref) v_u_29, (ref) v_u_5, (ref) v_u_31
        if v_u_25 then
            if v_u_28 then
                v_u_28.Visible = true
                if v_u_29 then
                    local v74 = v_u_29
                    local v75 = v_u_5.PreferredInput
                    v74.Text = v75 == Enum.PreferredInput.Touch and "Tap fast to break free" or (v75 == Enum.PreferredInput.Gamepad and "Mash A to break free" or "Mash Space to break free")
                end
            end
            if v_u_31 then
                v_u_31.Visible = v_u_5.PreferredInput == Enum.PreferredInput.Touch
            end
        end
    end)
    v_u_4:BindToRenderStep("WormSnakeSqueezed", Enum.RenderPriority.Camera.Value - 1, v_u_56)
end
function v17.IsSqueezed() -- name: IsSqueezed
    -- upvalues: (ref) v_u_25
    return v_u_25 ~= nil
end
return v17
