local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("Players")
local v_u_3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("UserInputService")
local v6 = v_u_3:WaitForChild("Services")
local v_u_7 = require(v_u_3:WaitForChild("Packages"):WaitForChild("TopbarPlus"))
local v_u_8 = require(v6:WaitForChild("MenuService"):WaitForChild("LeavePackets"))
local v_u_9 = require(v6:WaitForChild("ViewmodelService"):WaitForChild("ShoulderCamera"))
local v_u_10 = require(v6:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_11 = require(script.Parent:WaitForChild("StrokeThickness"))
local v_u_12 = require(script.Parent:WaitForChild("Notify"))
local v_u_13 = {}
v_u_7.highlightKey = false
local v_u_14 = Enum.KeyCode.M
local v_u_15 = Enum.KeyCode.ButtonSelect
local v_u_16 = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v_u_17 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_18 = v2.LocalPlayer
local v_u_19 = nil
local v_u_20 = nil
local v_u_21 = nil
local v_u_22 = nil
local v_u_23 = nil
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = "Back to menu"
local v_u_27 = nil
local v_u_28 = nil
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = nil
local v_u_32 = false
local v_u_33 = false
local v_u_34 = 0
local v_u_35 = 0
local function v_u_38(p36) -- name: hookButton
    -- upvalues: (copy) v_u_4, (copy) v_u_17
    local v_u_37 = p36:FindFirstChildOfClass("UIScale")
    if v_u_37 == nil then
        v_u_37 = Instance.new("UIScale")
        v_u_37.Parent = p36
    end
    p36.MouseEnter:Connect(function()
        -- upvalues: (ref) v_u_4, (copy) v_u_37, (ref) v_u_17
        v_u_4:Create(v_u_37, v_u_17, {
            ["Scale"] = 1.04
        }):Play()
    end)
    p36.MouseLeave:Connect(function()
        -- upvalues: (ref) v_u_4, (copy) v_u_37, (ref) v_u_17
        v_u_4:Create(v_u_37, v_u_17, {
            ["Scale"] = 1
        }):Play()
    end)
    p36.MouseButton1Down:Connect(function()
        -- upvalues: (ref) v_u_4, (copy) v_u_37, (ref) v_u_17
        v_u_4:Create(v_u_37, v_u_17, {
            ["Scale"] = 0.95
        }):Play()
    end)
    p36.MouseButton1Up:Connect(function()
        -- upvalues: (ref) v_u_4, (copy) v_u_37, (ref) v_u_17
        v_u_4:Create(v_u_37, v_u_17, {
            ["Scale"] = 1.04
        }):Play()
    end)
end
local function v_u_42() -- name: inFight
    -- upvalues: (copy) v_u_18
    if v_u_18:GetAttribute("Ghost") or not v_u_18:GetAttribute("Deployed") then
        return false
    end
    local v39 = v_u_18.Character
    local v40
    if v39 then
        v40 = v39:FindFirstChildOfClass("Humanoid")
    else
        v40 = v39
    end
    local v41
    if v39 == nil or (v40 == nil or v40.Health <= 0) then
        v41 = false
    else
        v41 = not v39:GetAttribute("Ghost")
    end
    return v41
end
local v_u_43 = game:GetService("RunService"):IsStudio()
local v_u_44 = 0
function v_u_13.SetOpen(p45) -- name: SetOpen
    -- upvalues: (copy) v_u_42, (ref) v_u_30, (ref) v_u_32, (ref) v_u_27, (ref) v_u_35, (ref) v_u_33, (ref) v_u_34, (ref) v_u_31, (ref) v_u_29, (copy) v_u_9, (ref) v_u_21, (ref) v_u_20, (copy) v_u_10, (ref) v_u_22, (ref) v_u_26, (ref) v_u_25, (ref) v_u_23, (copy) v_u_4, (copy) v_u_16, (copy) v_u_5, (copy) v_u_43, (copy) v_u_18, (ref) v_u_24, (ref) v_u_44, (copy) v_u_1, (ref) v_u_19, (ref) v_u_28
    if p45 and (not v_u_42() or v_u_30 and v_u_30.IsOpen()) then
        p45 = false
    end
    if v_u_32 == p45 then
        if v_u_27 and not p45 then
            v_u_27:deselect()
        end
        return
    end
    v_u_32 = p45
    v_u_35 = v_u_35 + 1
    v_u_33 = false
    v_u_34 = v_u_34 + 1
    if v_u_31 then
        v_u_31.Enabled = not p45
    end
    if v_u_29 then
        v_u_29.SetMenuOpen(p45)
    end
    v_u_9.SetCursorFree(p45)
    v_u_21.Modal = p45
    if v_u_27 then
        if p45 then
            v_u_27:select()
        else
            v_u_27:deselect()
        end
    end
    local v46 = v_u_20
    local v47 = v46:FindFirstChildOfClass("UIScale")
    if v47 == nil then
        v47 = Instance.new("UIScale")
        v47.Parent = v46
    end
    if p45 then
        v_u_10.Play(v_u_10.Has("Menu.Open") and "Menu.Open" or "UI.Switch")
        v_u_22.Visible = false
        local v48 = v_u_26
        if v_u_25 then
            v_u_25.Text = v48
        elseif v_u_23:IsA("TextButton") then
            v_u_23.Text = v48
        end
        v_u_20.Visible = true
        v_u_21.Visible = true
        v47.Scale = 0.88
        v_u_4:Create(v47, v_u_16, {
            ["Scale"] = 1
        }):Play()
        local v49 = v_u_5.PreferredInput ~= Enum.PreferredInput.Gamepad and v_u_43
        if v49 then
            v49 = v_u_18:GetAttribute("PadDebug") == true
        end
        if v49 then
            local v_u_50 = v_u_24
            v_u_44 = v_u_44 + 1
            local v_u_51 = v_u_44
            v_u_1.SelectedObject = v_u_50
            task.delay(0.3, function()
                -- upvalues: (copy) v_u_51, (ref) v_u_44, (ref) v_u_32, (ref) v_u_5, (ref) v_u_43, (ref) v_u_18, (ref) v_u_1, (ref) v_u_19, (copy) v_u_50
                if v_u_51 == v_u_44 and v_u_32 then
                    local v52 = v_u_5.PreferredInput ~= Enum.PreferredInput.Gamepad and v_u_43
                    if v52 then
                        v52 = v_u_18:GetAttribute("PadDebug") == true
                    end
                    if v52 then
                        local v53 = v_u_1.SelectedObject
                        if v53 == nil or not v53:IsDescendantOf(v_u_19) then
                            v_u_1.SelectedObject = v_u_50
                        end
                    end
                end
            end)
            return
        end
    else
        v_u_44 = v_u_44 + 1
        local v54 = v_u_1.SelectedObject
        if v54 then
            if v54:IsDescendantOf(v_u_19) then
                v_u_1.SelectedObject = nil
            else
                local v55
                if v_u_27 and v_u_27.isEnabled then
                    v55 = v_u_28
                else
                    v55 = nil
                end
                if v54 == v55 then
                    v_u_1.SelectedObject = nil
                end
            end
        end
        v_u_10.Play(v_u_10.Has("Menu.Close") and "Menu.Close" or "UI.Switch")
        local v_u_56 = v_u_35
        v_u_4:Create(v47, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            ["Scale"] = 0.88
        }):Play()
        task.delay(0.17, function()
            -- upvalues: (copy) v_u_56, (ref) v_u_35, (ref) v_u_20, (ref) v_u_21
            if v_u_56 == v_u_35 then
                v_u_20.Visible = false
                v_u_21.Visible = false
            end
        end)
    end
end
function v_u_13.IsOpen() -- name: IsOpen
    -- upvalues: (ref) v_u_32
    return v_u_32
end
function v_u_13.IconGui() -- name: IconGui
    -- upvalues: (ref) v_u_27
    local v57 = v_u_27
    if v57 then
        v57 = v_u_27.widget
    end
    if typeof(v57) == "Instance" and v57:IsA("GuiObject") then
        return v57
    else
        return nil
    end
end
local function v_u_60() -- name: confirm
    -- upvalues: (ref) v_u_32, (ref) v_u_33, (copy) v_u_42, (copy) v_u_13, (copy) v_u_10, (ref) v_u_34, (ref) v_u_25, (ref) v_u_23, (copy) v_u_8, (ref) v_u_26
    if v_u_32 and not v_u_33 then
        if v_u_42() then
            v_u_10.Play(v_u_10.Has("Menu.Click") and "Menu.Click" or "UI.Switch")
            v_u_33 = true
            v_u_34 = v_u_34 + 1
            local v_u_58 = v_u_34
            if v_u_25 then
                v_u_25.Text = "Leaving"
            elseif v_u_23:IsA("TextButton") then
                v_u_23.Text = "Leaving"
            end
            v_u_8.Leave:Fire()
            task.delay(4, function()
                -- upvalues: (copy) v_u_58, (ref) v_u_34, (ref) v_u_33, (ref) v_u_26, (ref) v_u_25, (ref) v_u_23
                if v_u_58 == v_u_34 and v_u_33 then
                    v_u_33 = false
                    local v59 = v_u_26
                    if v_u_25 then
                        v_u_25.Text = v59
                        return
                    end
                    if v_u_23:IsA("TextButton") then
                        v_u_23.Text = v59
                    end
                end
            end)
        else
            v_u_13.SetOpen(false)
        end
    else
        return
    end
end
local function v_u_64(p61, p62) -- name: onResult
    -- upvalues: (ref) v_u_33, (ref) v_u_34, (copy) v_u_13, (ref) v_u_26, (ref) v_u_25, (ref) v_u_23, (ref) v_u_32, (copy) v_u_12, (copy) v_u_10
    v_u_33 = false
    v_u_34 = v_u_34 + 1
    if p61 then
        v_u_13.SetOpen(false)
        return
    else
        local v63 = v_u_26
        if v_u_25 then
            v_u_25.Text = v63
        elseif v_u_23:IsA("TextButton") then
            v_u_23.Text = v63
        end
        if v_u_32 then
            v_u_12.Error(p62)
            v_u_10.Play(v_u_10.Has("Menu.Deny") and "Menu.Deny" or "UI.LowAmmo")
        end
    end
end
function v_u_13.Init(p65, p66) -- name: Init
    -- upvalues: (ref) v_u_29, (ref) v_u_30, (ref) v_u_19, (copy) v_u_18, (copy) v_u_11, (ref) v_u_20, (ref) v_u_21, (ref) v_u_22, (copy) v_u_3, (ref) v_u_31, (ref) v_u_23, (ref) v_u_25, (ref) v_u_26, (ref) v_u_24, (copy) v_u_38, (copy) v_u_60, (copy) v_u_13, (copy) v_u_8, (copy) v_u_64, (copy) v_u_5, (ref) v_u_32, (copy) v_u_15, (copy) v_u_1, (ref) v_u_27, (ref) v_u_28, (copy) v_u_10, (copy) v_u_14, (copy) v_u_7, (copy) v_u_43, (copy) v_u_42
    v_u_29 = p65
    v_u_30 = p66
    v_u_19 = v_u_18:WaitForChild("PlayerGui"):WaitForChild("LeaveGui")
    v_u_11.Apply(v_u_19)
    v_u_20 = v_u_19:WaitForChild("Panel")
    v_u_21 = v_u_19:WaitForChild("Dim")
    v_u_22 = v_u_20:WaitForChild("Note")
    v_u_20.Visible = false
    v_u_21.Visible = false
    v_u_22.Visible = false
    v_u_19.Enabled = true
    local v67 = v_u_3:FindFirstChild("Inputs")
    if v67 then
        v67 = v67:FindFirstChild("Gameplay")
    end
    v_u_31 = v67
    local v68 = v_u_20:WaitForChild("Buttons")
    v_u_23 = v68:WaitForChild("Leave"):WaitForChild("Button")
    v_u_25 = v_u_23:FindFirstChild("Label")
    if v_u_25 then
        v_u_26 = v_u_25.Text
    end
    local v69 = v68:WaitForChild("Stay"):WaitForChild("Button")
    v_u_24 = v69
    v_u_38(v_u_23)
    v_u_38(v69)
    v_u_23.Activated:Connect(v_u_60)
    v69.Activated:Connect(function()
        -- upvalues: (ref) v_u_13
        v_u_13.SetOpen(false)
    end)
    v_u_21.Activated:Connect(function()
        -- upvalues: (ref) v_u_13
        v_u_13.SetOpen(false)
    end)
    v_u_8.Result.OnClientEvent:Connect(v_u_64)
    v_u_5.InputBegan:Connect(function(p70, p71)
        -- upvalues: (ref) v_u_32, (ref) v_u_13, (ref) v_u_15, (ref) v_u_1, (ref) v_u_30, (ref) v_u_27, (ref) v_u_28, (ref) v_u_10, (ref) v_u_5, (ref) v_u_14
        local v72 = p70.KeyCode
        if v_u_32 and (v72 == Enum.KeyCode.Escape or v72 == Enum.KeyCode.ButtonB) then
            v_u_13.SetOpen(false)
            return
        elseif v72 == v_u_15 then
            if not v_u_1.AutoSelectGuiEnabled then
                if v_u_32 then
                    v_u_13.SetOpen(false)
                    return
                end
                if v_u_30 and v_u_30.IsOpen() then
                    return
                end
                local v73 = v_u_1.SelectedObject
                local v74
                if v73 == nil then
                    v74 = false
                else
                    v74 = v73:GetAttribute("CorrespondingIconUID") ~= nil
                end
                if v74 then
                    v_u_1.SelectedObject = nil
                    return
                end
                local v75
                if v_u_27 and v_u_27.isEnabled then
                    v75 = v_u_28
                else
                    v75 = nil
                end
                if v75 == nil and (v_u_30 and v_u_30.TopbarButton) then
                    v75 = v_u_30.TopbarButton()
                end
                if v75 then
                    v_u_1.SelectedObject = v75
                    v_u_10.Play(v_u_10.Has("Menu.Hover") and "Menu.Hover" or "UI.Switch")
                end
            end
            return
        elseif not (p71 or v_u_5:GetFocusedTextBox()) then
            if v72 == v_u_14 then
                v_u_13.SetOpen(not v_u_32)
            end
        end
    end)
    v_u_27 = v_u_7.new():setImage("rbxassetid://120878673032613"):setImageScale(0.78):setOrder(2)
    v_u_28 = v_u_27:getInstance("ClickRegion")
    v_u_27.selected:Connect(function()
        -- upvalues: (ref) v_u_13
        v_u_13.SetOpen(true)
    end)
    v_u_27.deselected:Connect(function()
        -- upvalues: (ref) v_u_13
        v_u_13.SetOpen(false)
    end)
    local v_u_76 = nil
    local function v_u_80() -- name: showIndicator
        -- upvalues: (ref) v_u_27, (ref) v_u_5, (ref) v_u_43, (ref) v_u_18, (ref) v_u_76, (ref) v_u_15
        local v77 = v_u_27.isEnabled and (v_u_5.PreferredInput ~= Enum.PreferredInput.Gamepad and v_u_43)
        if v77 then
            v77 = v_u_18:GetAttribute("PadDebug") == true
        end
        if v77 or v_u_76 then
            local v78 = v_u_27
            local v79
            if v77 then
                v79 = v_u_15
            else
                v79 = nil
            end
            v78:setIndicator(v79)
        end
        v_u_76 = v77
    end
    v_u_1:GetPropertyChangedSignal("SelectedObject"):Connect(function()
        -- upvalues: (ref) v_u_76, (copy) v_u_80
        if v_u_76 then
            task.defer(v_u_80)
        end
    end)
    local v_u_81 = v_u_18.PlayerGui:FindFirstChild("JoinMenu")
    local function v_u_89() -- name: refresh
        -- upvalues: (ref) v_u_42, (ref) v_u_5, (ref) v_u_27, (ref) v_u_43, (ref) v_u_18, (ref) v_u_76, (ref) v_u_15, (ref) v_u_32, (ref) v_u_13, (ref) v_u_1, (ref) v_u_28, (copy) v_u_81
        local v82 = v_u_42()
        local v83 = v_u_27
        local v84 = v82 and (v_u_5.PreferredInput ~= Enum.PreferredInput.Touch and v_u_5.PreferredInput ~= Enum.PreferredInput.Gamepad and v_u_43)
        if v84 then
            v84 = v_u_18:GetAttribute("PadDebug") == true
        end
        v83:setEnabled(v84)
        local v85 = v_u_27.isEnabled and (v_u_5.PreferredInput ~= Enum.PreferredInput.Gamepad and v_u_43)
        if v85 then
            v85 = v_u_18:GetAttribute("PadDebug") == true
        end
        if v85 or v_u_76 then
            local v86 = v_u_27
            local v87
            if v85 then
                v87 = v_u_15
            else
                v87 = nil
            end
            v86:setIndicator(v87)
        end
        v_u_76 = v85
        if not v82 and v_u_32 then
            v_u_13.SetOpen(false)
        end
        local v88 = v_u_1.SelectedObject
        if v88 and (not v_u_27.isEnabled and v88 == v_u_28 or v82 and (v_u_81 and v88:IsDescendantOf(v_u_81))) then
            v_u_1.SelectedObject = nil
        end
    end
    v_u_89()
    task.spawn(function()
        -- upvalues: (ref) v_u_27, (ref) v_u_28, (ref) v_u_30, (ref) v_u_1
        while true do
            local v90
            if v_u_27 and v_u_27.isEnabled then
                v90 = v_u_28
            else
                v90 = nil
            end
            if v90 == nil and (v_u_30 and v_u_30.TopbarButton) then
                v90 = v_u_30.TopbarButton()
            end
            local v91 = v90 == nil
            if v_u_1.AutoSelectGuiEnabled ~= v91 then
                v_u_1.AutoSelectGuiEnabled = v91
            end
            task.wait(0.25)
        end
    end)
    v_u_5:GetPropertyChangedSignal("PreferredInput"):Connect(v_u_89)
    v_u_18:GetAttributeChangedSignal("PadDebug"):Connect(v_u_89)
    v_u_18:GetAttributeChangedSignal("Deployed"):Connect(v_u_89)
    v_u_18:GetAttributeChangedSignal("Ghost"):Connect(v_u_89)
    v_u_18.CharacterAdded:Connect(function(p92)
        -- upvalues: (copy) v_u_89
        local v93 = p92:WaitForChild("Humanoid", 5)
        v_u_89()
        if v93 then
            v93.Died:Connect(v_u_89)
        end
    end)
    v_u_18.CharacterRemoving:Connect(function()
        -- upvalues: (copy) v_u_89
        task.defer(v_u_89)
    end)
    if v_u_43 then
        local v94 = Instance.new("BindableFunction")
        v94.Name = "LeaveDebug"
        function v94.OnInvoke(p95)
            -- upvalues: (ref) v_u_32, (ref) v_u_13, (ref) v_u_30, (ref) v_u_1, (ref) v_u_27, (ref) v_u_28, (ref) v_u_10, (copy) v_u_89, (ref) v_u_76
            if p95 == "View" then
                if v_u_32 then
                    v_u_13.SetOpen(false)
                elseif not (v_u_30 and v_u_30.IsOpen()) then
                    local v96 = v_u_1.SelectedObject
                    local v97
                    if v96 == nil then
                        v97 = false
                    else
                        v97 = v96:GetAttribute("CorrespondingIconUID") ~= nil
                    end
                    if v97 then
                        v_u_1.SelectedObject = nil
                    else
                        local v98
                        if v_u_27 and v_u_27.isEnabled then
                            v98 = v_u_28
                        else
                            v98 = nil
                        end
                        if v98 == nil and (v_u_30 and v_u_30.TopbarButton) then
                            v98 = v_u_30.TopbarButton()
                        end
                        if v98 then
                            v_u_1.SelectedObject = v98
                            v_u_10.Play(v_u_10.Has("Menu.Hover") and "Menu.Hover" or "UI.Switch")
                        end
                    end
                end
            elseif p95 == "Refresh" then
                v_u_89()
            end
            local v99 = v_u_1.SelectedObject
            local v100 = {
                ["Open"] = v_u_32,
                ["IconOn"] = v_u_27.isEnabled,
                ["Indicator"] = v_u_76,
                ["AutoSelect"] = v_u_1.AutoSelectGuiEnabled,
                ["Selected"] = not v99 and "nil" or v99:GetFullName()
            }
            local v101
            if v99 == nil then
                v101 = false
            else
                v101 = v99 == v_u_28
            end
            v100.OnIcon = v101
            local v102
            if v_u_27 and v_u_27.isEnabled then
                v102 = v_u_28
            else
                v102 = nil
            end
            if v102 == nil and (v_u_30 and v_u_30.TopbarButton) then
                v102 = v_u_30.TopbarButton()
            end
            v100.Target = not v102 and "nil" or v102:GetFullName()
            return v100
        end
        v94.Parent = v_u_18
    end
end
return v_u_13
