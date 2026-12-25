local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = game:GetService("Players")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = game:GetService("GuiService")
local v_u_6 = game:GetService("Workspace")
local v_u_7 = game:GetService("StarterPlayer")
local v_u_8 = UserSettings():GetService("UserGameSettings")
local v_u_9 = game:GetService("VRService")
local v_u_10 = game:GetService("ContextActionService")
local v11 = require(script.Parent:WaitForChild("CommonUtils"))
local v12 = v11.get("FlagUtil")
local v_u_13 = v12.getUserFlag("UserVRFixCameraCloseArticulation")
local v_u_14 = v12.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v12.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local v_u_15 = v12.getUserFlag("UserPlayerScriptsBindActivateOnIAS")
local v_u_16 = v12.getUserFlag("UserPlayerScriptsPlayerControlState2") or v12.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local v_u_17 = v12.getUserFlag("UserPlayerScriptsTaskDeferSimulation")
local v_u_18 = v12.getUserFlag("UserPlayerScriptsFixSAuthRenderStepMove")
local v_u_19 = v12.getUserFlag("UserPlayerScriptsSupportMicroGamepad")
local v_u_20 = v12.getUserFlag("UserAbilitiesUserInterfaceA")
local v_u_21 = v12.getUserFlag("UserAbilitiesUserInterfaceC")
local v_u_22 = v12.getUserFlag("UserPSUseBindToAnimation")
local v_u_23 = v12.getUserFlag("UserServerAuthorityDontSetAutoRotate")
local v_u_24 = v12.getUserFlag("UserPlayerModuleEngineAPI")
local v_u_25 = v12.getUserFlag("UserControlModuleDisabledUpdate")
local v_u_26 = require(script:WaitForChild("ActionController"))
local v_u_27
if v_u_14 or v_u_16 then
    v_u_27 = require(script:WaitForChild("InputReplication"))
else
    v_u_27 = nil
end
local v_u_28
if v_u_14 then
    v_u_28 = require(script:WaitForChild("InputSlots"))
else
    v_u_28 = nil
end
local v_u_29
if v_u_3:IsClient() then
    v_u_29 = require(script:WaitForChild("DynamicThumbstick"))
else
    v_u_29 = nil
end
local v_u_30 = require(script:WaitForChild("ClassicThumbstick"))
local v_u_31 = require(script:WaitForChild("ClickToMoveController"))
local v_u_32 = require(script:WaitForChild("TouchJump"))
local v_u_33
if v_u_14 then
    v_u_33 = require(script:WaitForChild("TouchAbilities"))
else
    v_u_33 = nil
end
local v_u_34
if v_u_14 then
    v_u_34 = require(script:WaitForChild("AbilitiesOverflowMenu"))
else
    v_u_34 = nil
end
local v_u_35
if v_u_14 then
    v_u_35 = require(script:WaitForChild("AbilitiesKeybindBar"))
else
    v_u_35 = nil
end
local v_u_36 = require(script:WaitForChild("VehicleController"))
local v_u_37, v_u_38
if v_u_14 then
    v_u_37 = require(script:WaitForChild("AvatarAbilitiesInterface"))
    v_u_38 = v_u_37.get(v_u_2.LocalPlayer)
else
    v_u_37 = nil
    v_u_38 = nil
end
local v_u_39 = script.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraRotationAction")
local v_u_40 = v11.get("VRFirstPersonState")
local v_u_41 = {
    [Enum.TouchMovementMode.DPad] = v_u_29,
    [Enum.DevTouchMovementMode.DPad] = v_u_29,
    [Enum.TouchMovementMode.Thumbpad] = v_u_29,
    [Enum.DevTouchMovementMode.Thumbpad] = v_u_29,
    [Enum.TouchMovementMode.Thumbstick] = v_u_30,
    [Enum.DevTouchMovementMode.Thumbstick] = v_u_30,
    [Enum.TouchMovementMode.DynamicThumbstick] = v_u_29,
    [Enum.DevTouchMovementMode.DynamicThumbstick] = v_u_29,
    [Enum.TouchMovementMode.ClickToMove] = v_u_31,
    [Enum.DevTouchMovementMode.ClickToMove] = v_u_31,
    [Enum.TouchMovementMode.Default] = v_u_29,
    [Enum.ComputerMovementMode.Default] = v_u_26,
    [Enum.ComputerMovementMode.KeyboardMouse] = v_u_26,
    [Enum.DevComputerMovementMode.KeyboardMouse] = v_u_26,
    [Enum.DevComputerMovementMode.Scriptable] = nil,
    [Enum.ComputerMovementMode.ClickToMove] = v_u_31,
    [Enum.DevComputerMovementMode.ClickToMove] = v_u_31
}
function v_u_1.new() -- name: new
    -- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_36, (copy) v_u_24, (copy) v_u_8, (copy) v_u_14, (ref) v_u_38, (copy) v_u_5, (copy) v_u_4, (copy) v_u_15, (copy) v_u_10
    local v42 = v_u_1
    local v_u_43 = setmetatable({}, v42)
    if v_u_3:IsServer() then
        return v_u_43
    end
    v_u_43.controllers = {}
    v_u_43.activeControlModule = nil
    v_u_43.activeController = nil
    v_u_43.touchJumpController = nil
    v_u_43.touchAbilitiesController = nil
    v_u_43.abilitiesOverflowController = nil
    v_u_43.abilitiesKeybindBarController = nil
    v_u_43.moveFunction = v_u_2.LocalPlayer.Move
    v_u_43.humanoid = nil
    v_u_43.controlsEnabled = true
    v_u_43.enabled = false
    v_u_43.humanoidSeatedConn = nil
    v_u_43.vehicleController = nil
    v_u_43.touchControlFrame = nil
    v_u_43.abilitiesGui = nil
    v_u_43.abilitiesFrame = nil
    v_u_43.currentTorsoAngle = 0
    v_u_43.inputMoveVector = Vector3.new(0, 0, 0)
    v_u_43.renderedRotationOverride = nil
    v_u_43.vehicleController = v_u_36.new()
    if not v_u_24 then
        v_u_2.LocalPlayer.CharacterAdded:Connect(function(p44)
            -- upvalues: (copy) v_u_43
            v_u_43:OnCharacterAdded(p44)
        end)
        v_u_2.LocalPlayer.CharacterRemoving:Connect(function(p45)
            -- upvalues: (copy) v_u_43
            v_u_43:OnCharacterRemoving(p45)
        end)
        if v_u_2.LocalPlayer.Character then
            v_u_43:OnCharacterAdded(v_u_2.LocalPlayer.Character)
        end
    end
    v_u_8:GetPropertyChangedSignal("TouchMovementMode"):Connect(function()
        -- upvalues: (copy) v_u_43
        v_u_43:UpdateMovementMode()
    end)
    v_u_2.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function()
        -- upvalues: (copy) v_u_43
        v_u_43:UpdateMovementMode()
    end)
    v_u_8:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function()
        -- upvalues: (copy) v_u_43
        v_u_43:UpdateMovementMode()
    end)
    v_u_2.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function()
        -- upvalues: (copy) v_u_43
        v_u_43:UpdateMovementMode()
    end)
    if v_u_14 then
        v_u_38:GetEnabledChangedSignal():Connect(function()
            -- upvalues: (copy) v_u_43
            v_u_43:UpdateAbilitiesControllers()
        end)
    end
    v_u_43.playerGui = nil
    v_u_43.touchGui = nil
    v_u_43.playerGuiAddedConn = nil
    v_u_5:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function()
        -- upvalues: (copy) v_u_43
        v_u_43:UpdateMovementMode()
        v_u_43:UpdateActiveControlModuleEnabled()
    end)
    v_u_4:GetPropertyChangedSignal("PreferredInput"):Connect(function()
        -- upvalues: (copy) v_u_43
        v_u_43:UpdateMovementMode()
    end)
    v_u_43.playerGui = v_u_2.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not v_u_43.playerGui then
        v_u_43.playerGuiAddedConn = v_u_2.LocalPlayer.ChildAdded:Connect(function(p46)
            -- upvalues: (copy) v_u_43, (ref) v_u_14
            if p46:IsA("PlayerGui") then
                v_u_43.playerGui = p46
                v_u_43.playerGuiAddedConn:Disconnect()
                v_u_43.playerGuiAddedConn = nil
                v_u_43:UpdateMovementMode()
                if v_u_14 then
                    v_u_43:UpdateAbilitiesControllers()
                end
            end
        end)
    end
    if v_u_15 then
        v_u_10:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
    end
    return v_u_43
end
local function v_u_53(p47) -- name: _fireCustomInputs
    -- upvalues: (copy) v_u_25, (copy) v_u_8
    local v48 = not v_u_25
    assert(v48)
    local v49 = p47:FindFirstChild("InputContexts")
    if v49 == nil then
        return
    else
        local v50 = v49:FindFirstChild("CharacterContext")
        if v50 ~= nil then
            local v51 = v50:FindFirstChild("RotationAction")
            local v52 = v51 and v51:FindFirstChild("RotationScriptableBinding")
            if v52 then
                v52:Fire(v_u_8.RotationType == Enum.RotationType.CameraRelative)
            end
        end
    end
end
function v_u_1.restoreSimulatedRotation(p54) -- name: restoreSimulatedRotation
    local v55 = p54.renderedRotationOverride
    if v55 ~= nil then
        if v55.rootPart.Parent ~= nil then
            v55.rootPart.CFrame = CFrame.new(v55.rootPart.CFrame.Position) * v55.simulatedRotation
        end
        p54.renderedRotationOverride = nil
    end
end
function v_u_1.applyRenderedRotation(p56) -- name: applyRenderedRotation
    -- upvalues: (copy) v_u_6
    local v57 = v_u_6.CurrentCamera
    local v58 = p56.humanoid
    local v59
    if v58 then
        v59 = v58.RootPart
    else
        v59 = v58
    end
    if v57 == nil or (v59 == nil or (v58.Sit or (v58.SeatPart ~= nil or (v59:IsGrounded() or v58:GetState() == Enum.HumanoidStateType.Swimming)))) then
        return
    else
        local v60 = v57.CFrame.LookVector
        local v61 = v60.X
        local v62 = v60.Z
        local v63 = Vector3.new(v61, 0, v62)
        if v63.Magnitude >= 0.001 then
            if p56.renderedRotationOverride ~= nil and p56.renderedRotationOverride.rootPart ~= v59 then
                p56:restoreSimulatedRotation()
            end
            if p56.renderedRotationOverride == nil then
                p56.renderedRotationOverride = {
                    ["rootPart"] = v59,
                    ["simulatedRotation"] = v59.CFrame.Rotation
                }
            end
            local v64 = v59.CFrame.Position
            v59.CFrame = CFrame.lookAt(v64, v64 + v63)
        end
    end
end
local function v_u_67(p65) -- name: _cloneInputs
    -- upvalues: (copy) v_u_7
    local v66 = v_u_7.PlayerModule.InputContexts:Clone()
    v66.CharacterContext.Enabled = true
    v66.CameraContext.Enabled = true
    v66.Parent = p65
end
function v_u_1.InitializeServerAuthority(p_u_68) -- name: InitializeServerAuthority
    -- upvalues: (copy) v_u_3, (copy) v_u_14, (copy) v_u_2, (copy) v_u_27, (copy) v_u_7, (copy) v_u_67, (copy) v_u_16, (copy) v_u_17, (ref) v_u_37, (copy) v_u_22, (copy) v_u_23, (copy) v_u_25, (copy) v_u_53, (copy) v_u_8, (ref) v_u_38
    if v_u_3:IsServer() then
        if v_u_14 then
            for _, v69 in v_u_2:GetPlayers() do
                v_u_27.CloneInputsIfAbsent(v69)
            end
            v_u_2.PlayerAdded:Connect(v_u_27.CloneInputsIfAbsent)
        else
            for _, v70 in v_u_2:GetPlayers() do
                local v71 = v_u_7.PlayerModule.InputContexts:Clone()
                v71.CharacterContext.Enabled = true
                v71.CameraContext.Enabled = true
                v71.Parent = v70
            end
            v_u_2.PlayerAdded:Connect(v_u_67)
        end
        if v_u_16 then
            for _, v72 in v_u_2:GetPlayers() do
                v_u_27.createPlayerControlState(v72)
            end
            v_u_2.PlayerAdded:Connect(v_u_27.createPlayerControlState)
        end
        if v_u_14 and v_u_17 then
            for _, v73 in v_u_2:GetPlayers() do
                v_u_37.get(v73)
            end
            v_u_2.PlayerAdded:Connect(function(p74)
                -- upvalues: (ref) v_u_37
                v_u_37.get(p74)
            end)
        end
        if v_u_22 then
            v_u_3:BindToAnimation(function(_)
                -- upvalues: (ref) v_u_2, (copy) p_u_68
                for _, v75 in v_u_2:GetPlayers() do
                    p_u_68:ProcessInputs(v75)
                end
            end, Enum.StepFrequency.Hz60)
        else
            v_u_3:BindToSimulation(function(_)
                -- upvalues: (ref) v_u_2, (copy) p_u_68
                for _, v76 in v_u_2:GetPlayers() do
                    p_u_68:ProcessInputs(v76)
                end
            end, Enum.StepFrequency.Hz60)
        end
    else
        if v_u_16 then
            v_u_27.watchForPlayerControlState(v_u_2.LocalPlayer)
        end
        if v_u_23 then
            v_u_3.PreAnimation:Connect(function()
                -- upvalues: (copy) p_u_68
                p_u_68:restoreSimulatedRotation()
            end)
        end
        v_u_3:BindToRenderStep("CameraInput", Enum.RenderPriority.Last.Value, function()
            -- upvalues: (ref) v_u_25, (ref) v_u_16, (ref) v_u_27, (ref) v_u_2, (copy) p_u_68, (ref) v_u_14, (ref) v_u_53, (ref) v_u_23, (ref) v_u_8, (ref) v_u_38
            if not v_u_25 then
                if v_u_16 then
                    v_u_27.writeInputToCS(v_u_2.LocalPlayer, p_u_68)
                elseif v_u_14 then
                    v_u_27.FireCustomInputs(v_u_2.LocalPlayer)
                else
                    v_u_53(v_u_2.LocalPlayer)
                end
            end
            if v_u_23 and (v_u_8.RotationType == Enum.RotationType.CameraRelative and not (v_u_14 and v_u_38:isEnabled())) then
                p_u_68:applyRenderedRotation()
            end
        end)
        if v_u_22 then
            v_u_3:BindToAnimation(function(_)
                -- upvalues: (copy) p_u_68, (ref) v_u_2
                p_u_68:ProcessInputs(v_u_2.LocalPlayer)
            end, Enum.StepFrequency.Hz60)
        else
            v_u_3:BindToSimulation(function(_)
                -- upvalues: (copy) p_u_68, (ref) v_u_2
                p_u_68:ProcessInputs(v_u_2.LocalPlayer)
            end, Enum.StepFrequency.Hz60)
        end
    end
    if p_u_68.data and p_u_68.data.eventBus then
        p_u_68.data.isServerAuthority = true
        p_u_68.data.eventBus:publish("SERVER_AUTHORITY_CHANGED", true)
    end
end
function v_u_1.GetEstimatedVRTorsoFrame(p77) -- name: GetEstimatedVRTorsoFrame
    -- upvalues: (copy) v_u_9
    local v78 = v_u_9:GetUserCFrame(Enum.UserCFrame.Head)
    local _, v79, _ = v78:ToEulerAnglesYXZ()
    local v80 = -v79
    if v_u_9:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and v_u_9:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        local v81 = v_u_9:GetUserCFrame(Enum.UserCFrame.LeftHand)
        local v82 = v_u_9:GetUserCFrame(Enum.UserCFrame.RightHand)
        local v83 = v78.Position - v81.Position
        local v84 = v78.Position - v82.Position
        local v85 = v83.X
        local v86 = v83.Z
        local v87 = -math.atan2(v85, v86)
        local v88 = v84.X
        local v89 = v84.Z
        local v90 = (-math.atan2(v88, v89) - v87 + 12.566370614359172) % 6.283185307179586
        if v90 > 3.141592653589793 then
            v90 = v90 - 6.283185307179586
        end
        local v91 = (v87 + v90 / 2 + 12.566370614359172) % 6.283185307179586
        if v91 > 3.141592653589793 then
            v91 = v91 - 6.283185307179586
        end
        local v92 = (v80 - p77.currentTorsoAngle + 12.566370614359172) % 6.283185307179586
        if v92 > 3.141592653589793 then
            v92 = v92 - 6.283185307179586
        end
        local v93 = (v91 - p77.currentTorsoAngle + 12.566370614359172) % 6.283185307179586
        if v93 > 3.141592653589793 then
            v93 = v93 - 6.283185307179586
        end
        local v94
        if v93 > -1.5707963267948966 then
            v94 = v93 < 1.5707963267948966
        else
            v94 = false
        end
        if not v94 then
            v93 = v92
        end
        local v95 = math.min(v93, v92)
        local v96 = math.max(v93, v92)
        local v97 = 0
        if v95 > 0 then
            v96 = v95
        elseif v96 >= 0 then
            v96 = v97
        end
        p77.currentTorsoAngle = v96 + p77.currentTorsoAngle
    else
        p77.currentTorsoAngle = v80
    end
    return CFrame.new(v78.Position) * CFrame.fromEulerAnglesYXZ(0, -p77.currentTorsoAngle, 0)
end
function v_u_1.GetActiveController(p98) -- name: GetActiveController
    return p98.activeController
end
function v_u_1.UpdateAbilitiesControllers(p99) -- name: UpdateAbilitiesControllers
    -- upvalues: (copy) v_u_4, (copy) v_u_31, (copy) v_u_30, (ref) v_u_29, (ref) v_u_38, (copy) v_u_32, (copy) v_u_33, (copy) v_u_20, (copy) v_u_21, (copy) v_u_34, (copy) v_u_35
    local v100 = p99.enabled and p99.touchControlFrame
    if v100 then
        if v_u_4.PreferredInput == Enum.PreferredInput.Touch then
            v100 = (p99.activeControlModule == v_u_31 or p99.activeControlModule == v_u_30) and true or p99.activeControlModule == v_u_29
        else
            v100 = false
        end
    end
    local v101
    if v100 then
        v101 = not v_u_38:isEnabled()
    else
        v101 = v100
    end
    if v100 then
        v100 = v_u_38:isEnabled()
    end
    if v101 then
        if not p99.controllers[v_u_32] then
            p99.controllers[v_u_32] = v_u_32.new(p99.data)
        end
        p99.touchJumpController = p99.controllers[v_u_32]
        p99.touchJumpController:Enable(true, p99.touchControlFrame)
    elseif p99.touchJumpController then
        if v100 then
            p99.touchJumpController:Destroy()
            p99.controllers[v_u_32] = nil
            p99.touchJumpController = nil
        else
            p99.touchJumpController:Enable(false)
        end
    end
    if v100 then
        if not p99.controllers[v_u_33] then
            p99.controllers[v_u_33] = v_u_33.new(p99.touchControlFrame)
        end
        p99.touchAbilitiesController = p99.controllers[v_u_33]
        p99.touchAbilitiesController:Enable(true)
    elseif p99.touchAbilitiesController then
        if v101 then
            p99.touchAbilitiesController:Destroy()
            p99.controllers[v_u_33] = nil
            p99.touchAbilitiesController = nil
        else
            p99.touchAbilitiesController:Enable(false)
        end
    end
    local v102 = p99.enabled and (v_u_20 and v_u_21)
    if v102 then
        v102 = v_u_38:isEnabled()
    end
    if v102 then
        if not p99.abilitiesGui then
            p99:CreateAbilitiesGuiContainer()
        end
        if p99.abilitiesGui then
            if not p99.controllers[v_u_34] then
                p99.controllers[v_u_34] = v_u_34.new(p99.abilitiesFrame)
            end
            p99.abilitiesOverflowController = p99.controllers[v_u_34]
            p99.abilitiesOverflowController:Enable(true)
            if v_u_35 then
                if not p99.controllers[v_u_35] then
                    p99.controllers[v_u_35] = v_u_35.new(p99.abilitiesGui)
                end
                p99.abilitiesKeybindBarController = p99.controllers[v_u_35]
                p99.abilitiesKeybindBarController:Enable(true)
            end
            p99.abilitiesGui.Enabled = true
            return
        end
    else
        if p99.abilitiesOverflowController then
            p99.abilitiesOverflowController:Enable(false)
        end
        if p99.abilitiesKeybindBarController then
            p99.abilitiesKeybindBarController:Enable(false)
        end
        if p99.abilitiesGui then
            p99.abilitiesGui.Enabled = false
        end
    end
end
function v_u_1.UpdateActiveControlModuleEnabled(p_u_103) -- name: UpdateActiveControlModuleEnabled
    -- upvalues: (copy) v_u_14, (ref) v_u_38, (copy) v_u_2, (copy) v_u_4, (copy) v_u_31, (copy) v_u_30, (ref) v_u_29, (copy) v_u_32, (copy) v_u_5
    local function v104()
        -- upvalues: (ref) v_u_14, (copy) p_u_103, (ref) v_u_38, (ref) v_u_2
        if v_u_14 then
            p_u_103.enabled = false
        end
        p_u_103.activeController:Enable(false)
        if v_u_14 then
            p_u_103:UpdateAbilitiesControllers()
        elseif p_u_103.touchJumpController then
            p_u_103.touchJumpController:Enable(false)
        end
        if p_u_103.moveFunction and not (v_u_14 and v_u_38:isEnabled()) then
            p_u_103.moveFunction(v_u_2.LocalPlayer, Vector3.new(0, 0, 0), true)
        end
    end
    local function v105()
        -- upvalues: (ref) v_u_14, (copy) p_u_103, (ref) v_u_4, (ref) v_u_31, (ref) v_u_30, (ref) v_u_29, (ref) v_u_32, (ref) v_u_2
        if v_u_14 then
            p_u_103.enabled = true
            p_u_103:UpdateAbilitiesControllers()
        elseif p_u_103.touchControlFrame and (v_u_4.PreferredInput == Enum.PreferredInput.Touch and (p_u_103.activeControlModule == v_u_31 or (p_u_103.activeControlModule == v_u_30 or p_u_103.activeControlModule == v_u_29))) then
            if not p_u_103.controllers[v_u_32] then
                p_u_103.controllers[v_u_32] = v_u_32.new(p_u_103.data)
            end
            p_u_103.touchJumpController = p_u_103.controllers[v_u_32]
            p_u_103.touchJumpController:Enable(true, p_u_103.touchControlFrame)
        elseif p_u_103.touchJumpController then
            p_u_103.touchJumpController:Enable(false)
        end
        if p_u_103.activeControlModule == v_u_31 then
            p_u_103.activeController:Enable(true, v_u_2.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, p_u_103.touchJumpController)
            return
        elseif p_u_103.touchControlFrame then
            p_u_103.activeController:Enable(true, p_u_103.touchControlFrame)
        else
            p_u_103.activeController:Enable(true)
        end
    end
    if p_u_103.activeController then
        if p_u_103.controlsEnabled then
            if v_u_5.TouchControlsEnabled or (v_u_4.PreferredInput ~= Enum.PreferredInput.Touch or p_u_103.activeControlModule ~= v_u_31 and (p_u_103.activeControlModule ~= v_u_30 and p_u_103.activeControlModule ~= v_u_29)) then
                v105()
            else
                v104()
            end
        else
            v104()
            return
        end
    else
        return
    end
end
function v_u_1.Enable(p106, p107) -- name: Enable
    -- upvalues: (copy) v_u_25
    if v_u_25 then
        warn("ControlModule:Enable() and ControlModule:Disable() are deprecated and will be removed soon; set require(\"@rbx/PlayerModule\").ControlModule.Enabled instead")
        return
    else
        local v108 = p107 == nil and true or p107
        if p106.controlsEnabled == v108 then
            return
        else
            p106.controlsEnabled = v108
            if p106.activeController then
                p106:UpdateActiveControlModuleEnabled()
            end
        end
    end
end
function v_u_1.Disable(p109) -- name: Disable
    p109:Enable(false)
end
function v_u_1.SelectComputerMovementModule(_) -- name: SelectComputerMovementModule
    -- upvalues: (copy) v_u_19, (copy) v_u_4, (copy) v_u_26, (copy) v_u_2, (copy) v_u_8, (copy) v_u_31, (copy) v_u_41
    local v_u_110 = false
    if v_u_19 then
        local function v111()
            -- upvalues: (ref) v_u_110, (ref) v_u_4
            v_u_110 = v_u_4.PreferredInput == Enum.PreferredInput.MicroGamepad
        end
        pcall(v111)
    end
    if v_u_4.PreferredInput == Enum.PreferredInput.KeyboardAndMouse or (v_u_4.PreferredInput == Enum.PreferredInput.Gamepad or v_u_110) then
        local v112 = v_u_26
        local v113 = v_u_2.LocalPlayer.DevComputerMovementMode
        if v113 == Enum.DevComputerMovementMode.UserChoice then
            if v_u_8.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
                v112 = v_u_31
            end
        else
            v112 = v_u_41[v113]
            if not v112 and v113 ~= Enum.DevComputerMovementMode.Scriptable then
                warn("No character control module is associated with DevComputerMovementMode ", v113)
            end
        end
        if v112 then
            return v112, true
        elseif v113 == Enum.DevComputerMovementMode.Scriptable then
            return nil, true
        else
            return nil, false
        end
    else
        return nil, false
    end
end
function v_u_1.SelectTouchModule(_) -- name: SelectTouchModule
    -- upvalues: (copy) v_u_2, (copy) v_u_41, (copy) v_u_8
    local v114 = v_u_2.LocalPlayer.DevTouchMovementMode
    local v115
    if v114 == Enum.DevTouchMovementMode.UserChoice then
        v115 = v_u_41[v_u_8.TouchMovementMode]
    else
        if v114 == Enum.DevTouchMovementMode.Scriptable then
            return nil, true
        end
        v115 = v_u_41[v114]
    end
    return v115, true
end
function v_u_1.calculateRawMoveVector(p116, p117, p118) -- name: calculateRawMoveVector
    -- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_39
    local v119 = v_u_6.CurrentCamera
    if not v119 then
        return p118
    end
    local v120 = v119.CFrame
    if v_u_9.VREnabled and p117.RootPart then
        local v121 = p116:GetEstimatedVRTorsoFrame()
        if (v119.Focus.Position - v120.Position).Magnitude < 3 then
            v120 = v120 * v121
        else
            v120 = v119.CFrame * (v121.Rotation + v121.Position * v119.HeadScale)
        end
    end
    if p117:GetState() ~= Enum.HumanoidStateType.Swimming then
        local _, _, _, v126, v123, v124, _, _, v125, _, _, v126 = v120:GetComponents()
        if v125 >= 1 or v125 <= -1 then
            v124 = -v123 * math.sign(v125)
        end
        local v127 = v126 * v126 + v124 * v124
        local v128 = math.sqrt(v127)
        local v129 = (v126 * p118.X + v124 * p118.Z) / v128
        local v130 = (v126 * p118.Z - v124 * p118.X) / v128
        return Vector3.new(v129, 0, v130)
    end
    if not v_u_9.VREnabled then
        return v120:VectorToWorldSpace(p118)
    end
    local v131 = p118.X
    local v132 = p118.Z
    local v133 = Vector3.new(v131, 0, v132)
    if v133.Magnitude < 0.01 then
        return Vector3.new(0, 0, 0)
    end
    local v134 = not (v_u_39 and v_u_39.Enabled) and 0 or -v_u_39:GetState().Y / 2.31
    local v135 = -v133.X
    local v136 = -v133.Z
    local v137 = math.atan2(v135, v136)
    local _, v138, _ = v120:ToEulerAnglesYXZ()
    local v139 = v137 + v138
    return CFrame.fromEulerAnglesYXZ(v134, v139, 0).LookVector
end
function v_u_1.initialize(p140, p141) -- name: initialize
    -- upvalues: (copy) v_u_24, (copy) v_u_26, (copy) v_u_14, (copy) v_u_28
    p140.data = p141
    p140:UpdateMovementMode()
    if not v_u_24 then
        v_u_26.initializeActions(p140.data)
    end
    if v_u_14 then
        v_u_28.setupSlotActions(p140.data.engineInterface.player, p140.data.isServerAuthority, p140.data.eventBus)
    end
end
function v_u_1.Update(p142, p143, p144) -- name: Update
    -- upvalues: (copy) v_u_24, (copy) v_u_25, (copy) v_u_26, (copy) v_u_9
    local v145 = p143.engineInterface.player
    assert(v145)
    local v146 = p143.controlModule
    local v147 = p143.playerModule.ControlModule
    local v148 = p143.engineInterface
    if v_u_24 then
        local v149 = v148.humanoid
        if v148.characterChanged then
            p142:OnCharacterChanged(v149)
        end
        if not (v_u_25 or v149) then
            return
        end
    else
        local v150 = v148.character
        assert(v150)
        if not (v_u_25 or p142.humanoid) then
            return
        end
    end
    local v151 = v147.Enabled
    if v_u_25 then
        v146.enabled = v151
        if v151 == p142.controlsEnabled then
            if not v151 then
                return
            end
        else
            p142.controlsEnabled = v151
            p142:UpdateActiveControlModuleEnabled()
        end
    end
    if v151 then
        if v_u_25 and not p142.humanoid then
            return
        else
            v_u_26.initializeActions(p143)
            if not v_u_25 or v146.actions.MoveAction and v146.actions.JumpAction then
                if p142.activeController and (p142.activeController.enabled and p142.humanoid) then
                    v_u_26.update(p143)
                    p142:GetClickToMoveController():Update(p143, p144)
                    local v152 = v146.moveVector.X
                    local v153 = -v146.moveVector.Y
                    local v154 = Vector3.new(v152, 0, v153)
                    if p142.vehicleController then
                        local v155
                        v154, v155 = p142.vehicleController:Update(v154, true)
                        _ = v155
                    end
                    local v156 = p142:calculateRawMoveVector(p142.humanoid, v154)
                    p142.inputMoveVector = v156
                    if v_u_9.VREnabled then
                        v156 = p142:updateVRMoveVector(v156)
                    end
                    v146.worldMoveVector = v156
                    p142:characterMove(p143)
                end
            end
        end
    else
        v146.isJumping = false
        v146.moveVector = Vector2.new()
        v146.worldMoveVector = Vector3.new()
        v_u_26.update(p143)
        p142.inputMoveVector = Vector3.new()
        if p142.vehicleController then
            p142.vehicleController:Update(Vector3.new(), true)
        end
        p142:characterMove(p143)
        return
    end
end
function v_u_1.characterMove(p157, p158) -- name: characterMove
    -- upvalues: (copy) v_u_25, (copy) v_u_16, (copy) v_u_14, (ref) v_u_38, (copy) v_u_27, (copy) v_u_2, (copy) v_u_18
    if not v_u_25 or p157.humanoid then
        local v159 = p158.controlModule
        if v_u_16 then
            if not p158.isServerAuthority then
                if not (v_u_14 and v_u_38:isEnabled()) then
                    p157.moveFunction(v_u_2.LocalPlayer, v159.worldMoveVector, false)
                    p157.humanoid.Jump = v159.isJumping
                    return
                end
                if not v_u_25 then
                    v_u_27.writeInputToCS(v_u_2.LocalPlayer, p157)
                    return
                end
            end
        elseif not (v_u_18 and p158.isServerAuthority or v_u_14 and v_u_38:isEnabled()) then
            p157.moveFunction(v_u_2.LocalPlayer, v159.worldMoveVector, false)
            p157.humanoid.Jump = v159.isJumping
        end
    end
end
function v_u_1.updateVRMoveVector(p160, p161) -- name: updateVRMoveVector
    -- upvalues: (copy) v_u_13, (copy) v_u_40, (copy) v_u_9
    local v162 = workspace.CurrentCamera
    local v163 = v162.Focus.Position - v162.CFrame.Position
    local v164
    if v_u_13 then
        v164 = v_u_40.inFirstPerson
    else
        v164 = v163.Magnitude < 5
    end
    if p161.Magnitude ~= 0 or (not v164 or (not v_u_9.AvatarGestures or (not p160.humanoid or p160.humanoid.Sit))) then
        return p161
    end
    local v165 = v_u_9:GetUserCFrame(Enum.UserCFrame.Head)
    local v166 = v165.Rotation + v165.Position * v162.HeadScale
    local v167 = -0.7 * p160.humanoid.RootPart.Size.Y / 2
    local v168 = (v162.CFrame * v166 * CFrame.new(0, v167, 0)).Position - p160.humanoid.RootPart.CFrame.Position
    local v169 = v168.x
    local v170 = v168.z
    local v171 = Vector3.new(v169, 0, v170)
    if v_u_13 then
        local v172 = (v162.Focus.Position - v162.CFrame.Position).Magnitude
        local v173 = 4 * v162.HeadScale
        if math.max(v173, 1) < v172 then
            return p161
        end
    end
    return v171
end
function v_u_1.OnHumanoidSeated(p174, p175, p176) -- name: OnHumanoidSeated
    if p175 then
        if p176 and p176:IsA("VehicleSeat") then
            if not p174.vehicleController then
                p174.vehicleController = p174.vehicleController.new()
            end
            p174.vehicleController:Enable(true, p176)
            return
        end
    elseif p174.vehicleController then
        p174.vehicleController:Enable(false, p176)
    end
end
if v_u_24 then
    function v_u_1.OnCharacterChanged(p_u_177, p178) -- name: OnCharacterChanged
        p_u_177.humanoid = p178
        p_u_177:UpdateMovementMode()
        if p178 then
            if p_u_177.humanoidSeatedConn then
                p_u_177.humanoidSeatedConn:Disconnect()
                p_u_177.humanoidSeatedConn = nil
            end
            p_u_177.humanoidSeatedConn = p178.Seated:Connect(function(p179, p180)
                -- upvalues: (copy) p_u_177
                p_u_177:OnHumanoidSeated(p179, p180)
            end)
        end
    end
else
    function v_u_1.OnCharacterAdded(p_u_181, p182) -- name: OnCharacterAdded
        p_u_181.humanoid = p182:FindFirstChildOfClass("Humanoid")
        while not p_u_181.humanoid do
            p182.ChildAdded:wait()
            p_u_181.humanoid = p182:FindFirstChildOfClass("Humanoid")
        end
        if p_u_181.humanoidSeatedConn then
            p_u_181.humanoidSeatedConn:Disconnect()
            p_u_181.humanoidSeatedConn = nil
        end
        p_u_181.humanoidSeatedConn = p_u_181.humanoid.Seated:Connect(function(p183, p184)
            -- upvalues: (copy) p_u_181
            p_u_181:OnHumanoidSeated(p183, p184)
        end)
        p_u_181:UpdateMovementMode()
    end
    function v_u_1.OnCharacterRemoving(p185, _) -- name: OnCharacterRemoving
        p185.humanoid = nil
        p185:UpdateMovementMode()
    end
end
function v_u_1.UpdateTouchGuiVisibility(p186) -- name: UpdateTouchGuiVisibility
    -- upvalues: (copy) v_u_5, (copy) v_u_4
    local v187 = p186.humanoid and v_u_5.TouchControlsEnabled
    if v187 then
        v187 = v_u_4.PreferredInput == Enum.PreferredInput.Touch
    end
    if v187 and not p186.touchGui then
        p186:CreateTouchGuiContainer()
    end
    if p186.touchGui then
        p186.touchGui.Enabled = v187 and true or false
    end
end
function v_u_1.SwitchToController(p188, p189) -- name: SwitchToController
    if p189 then
        if not p188.controllers[p189] then
            p188.controllers[p189] = p189.new(p188.data)
        end
        if p188.activeController ~= p188.controllers[p189] then
            if p188.activeController then
                p188.activeController:Enable(false)
            end
            p188.activeController = p188.controllers[p189]
            p188.activeControlModule = p189
            p188:UpdateActiveControlModuleEnabled()
        end
    else
        if p188.activeController then
            p188.activeController:Enable(false)
        end
        p188.activeController = nil
        p188.activeControlModule = nil
    end
end
function v_u_1.UpdateMovementMode(p190) -- name: UpdateMovementMode
    -- upvalues: (copy) v_u_4
    p190:UpdateTouchGuiVisibility()
    if v_u_4.PreferredInput == Enum.PreferredInput.Touch then
        local v191, v192 = p190:SelectTouchModule()
        if v192 and p190.touchControlFrame then
            p190:SwitchToController(v191)
            return
        end
    else
        p190:SwitchToController((p190:SelectComputerMovementModule()))
    end
end
function v_u_1.CreateTouchGuiContainer(p193) -- name: CreateTouchGuiContainer
    -- upvalues: (copy) v_u_14, (copy) v_u_21
    if p193.playerGui then
        if p193.touchGui then
            p193.touchGui:Destroy()
        end
        p193.touchGui = Instance.new("ScreenGui")
        p193.touchGui.Name = "TouchGui"
        p193.touchGui.ResetOnSpawn = false
        p193.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        if v_u_14 and v_u_21 then
            p193.touchGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        end
        p193.touchGui.ClipToDeviceSafeArea = false
        p193.touchControlFrame = Instance.new("Frame")
        p193.touchControlFrame.Name = "TouchControlFrame"
        p193.touchControlFrame.Size = UDim2.fromScale(1, 1)
        p193.touchControlFrame.BackgroundTransparency = 1
        p193.touchControlFrame.Parent = p193.touchGui
        p193.touchGui.Parent = p193.playerGui
    end
end
function v_u_1.CreateAbilitiesGuiContainer(p194) -- name: CreateAbilitiesGuiContainer
    if p194.playerGui then
        if p194.abilitiesGui then
            p194.abilitiesGui:Destroy()
        end
        p194.abilitiesGui = Instance.new("ScreenGui")
        p194.abilitiesGui.Name = "AbilitiesGui"
        p194.abilitiesGui.ResetOnSpawn = false
        p194.abilitiesGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        p194.abilitiesGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        p194.abilitiesGui.ClipToDeviceSafeArea = false
        p194.abilitiesFrame = Instance.new("Frame")
        p194.abilitiesFrame.Name = "AbilitiesFrame"
        p194.abilitiesFrame.Size = UDim2.fromScale(1, 1)
        p194.abilitiesFrame.BackgroundTransparency = 1
        p194.abilitiesFrame.Parent = p194.abilitiesGui
        p194.abilitiesGui.Parent = p194.playerGui
    end
end
function v_u_1.GetClickToMoveController(p195) -- name: GetClickToMoveController
    -- upvalues: (copy) v_u_31
    if not p195.controllers[v_u_31] then
        p195.controllers[v_u_31] = v_u_31.new()
    end
    return p195.controllers[v_u_31]
end
function v_u_1.ProcessInputs(_, p196) -- name: ProcessInputs
    -- upvalues: (copy) v_u_14, (ref) v_u_37, (copy) v_u_16, (copy) v_u_27
    if v_u_14 then
        if not v_u_37.get(p196):isEnabled() then
            if v_u_16 then
                v_u_27.processPCSInputs(p196)
            else
                v_u_27.SendInputToHumanoidForServerAuth(p196)
            end
        end
    else
        if v_u_16 then
            v_u_27.processPCSInputs(p196)
            return
        end
        local v197 = p196.Character
        if v197 == nil then
            return
        end
        local v198 = v197:FindFirstChild("Humanoid")
        if v198 == nil then
            return
        end
        local v199 = p196:FindFirstChild("InputContexts")
        if v199 == nil then
            return
        end
        local v200 = v199:FindFirstChild("CharacterContext")
        if v200 == nil then
            return
        end
        local v201 = v200.MoveAction
        local v202 = v200.RotationAction
        local v203 = v200.JumpAction
        local v204
        if v201 == nil then
            v204 = Vector2.new(0, 0)
        else
            v204 = v201:GetState()
        end
        local v205 = p196:GetCameraState().CFrame.LookVector
        if v204.X == v204.X and (v204.Y == v204.Y and v204.X ~= (1 / 0)) and v204.Y ~= (1 / 0) and (v205.X == v205.X and (v205.Y == v205.Y and (v205.Z == v205.Z and (v205.X ~= (1 / 0) and v205.Y ~= (1 / 0)))) and v205.Z ~= (1 / 0) and v205.Magnitude > 0) then
            if v198:GetState() ~= Enum.HumanoidStateType.Swimming then
                local v206 = v205.X
                local v207 = v205.Z
                v205 = Vector3.new(v206, 0, v207).Unit
            end
            local v208 = v205:Cross(Vector3.new(0, 1, 0)).Unit
            v198:Move(v205 * v204.Y + v208 * v204.X)
            if v202:GetState() then
                v198.AutoRotate = false
                if v198.SeatPart == nil and (v198.RootPart ~= nil and not (v198.Sit or v198.RootPart:IsGrounded())) then
                    v198.RootPart.CFrame = CFrame.new(v198.RootPart.CFrame.Position, v198.RootPart.CFrame.Position + v205)
                end
            else
                v198.AutoRotate = true
            end
        end
        local v209
        if v203 == nil then
            v209 = false
        else
            v209 = v203:GetState()
        end
        v198.Jump = v209
    end
end
if v_u_3:IsClient() then
    return v_u_1.new()
else
    return v_u_1
end
