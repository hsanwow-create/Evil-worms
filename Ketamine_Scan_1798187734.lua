local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = require(v_u_2:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(v_u_2:WaitForChild("Services"):WaitForChild("ToolService"):WaitForChild("ToolTypes"))
local v_u_5 = require(script.Parent.ViewmodelAnimator)
local v_u_6 = require(script.Parent.ViewmodelConfig)
local v_u_7 = require(script.Parent.ViewmodelMotion)
local v_u_8 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("SettingsService"):WaitForChild("ClientSettings"))
local v_u_9 = require(script.Parent.ScopeOverlay)
local v_u_10 = require(script.Parent.ShoulderCamera)
local v_u_11 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("SettingsService"):WaitForChild("LookSensitivity"))
local v_u_12 = require(game:GetService("ReplicatedStorage"):WaitForChild("WormSwarm"):WaitForChild("ClientPerf"))
local v_u_13 = { "WormSwarm_Local", "CombatFX" }
local v_u_14 = {}
local v_u_15 = v1.LocalPlayer
local v_u_16 = nil
local v_u_17 = CFrame.new(0, -4000, 0)
local v_u_18 = setmetatable({}, {
    ["__mode"] = "k"
})
local v_u_19 = setmetatable({}, {
    ["__mode"] = "k"
})
local function v_u_20() -- name: firstPerson
    -- upvalues: (copy) v_u_10
    return v_u_10.IsFirstPerson()
end
local v_u_21 = 0
local function v_u_26(p22, p23) -- name: setAccessoryFade
    -- upvalues: (ref) v_u_21
    if p22 == nil or p23 == 0 and v_u_21 == 0 then
        v_u_21 = p23
    else
        v_u_21 = p23
        for _, v24 in p22:GetChildren() do
            if not v24:IsA("Accessory") then
                continue
            end
            for _, v25 in v24:GetDescendants() do
                if not (v25:IsA("BasePart") or (v25:IsA("Decal") or v25:IsA("Texture"))) then
                    continue
                end
                v25.LocalTransparencyModifier = p23
            end
        end
    end
end
local v_u_27 = v_u_6.Scale
local v_u_28 = v_u_3:IsStudio()
local function v_u_33(p29, p30) -- name: dressArms
    local v31 = p30:FindFirstChild("RightHand") or p30:FindFirstChild("Right Arm")
    for _, v32 in p29 do
        if v31 and v31:IsA("BasePart") then
            v32.Color = v31.Color
        end
        if not v32:IsA("MeshPart") then
            continue
        end
        v32.TextureID = ""
    end
end
local function v_u_41(p34) -- name: buildRig
    -- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_27, (copy) v_u_33
    local v35 = v_u_2:WaitForChild("Assets"):WaitForChild(v_u_6.TemplateName):Clone()
    for _, v36 in v35:GetDescendants() do
        if v36:IsA("Motor6D") or v36:IsA("Humanoid") then
            v36:Destroy()
        else
            if not v36:IsA("BasePart") then
                continue
            end
            v36.Anchored = true
            v36.CanCollide = false
            v36.CanQuery = false
            v36.CanTouch = false
            v36.CastShadow = false
            v36.Massless = true
        end
    end
    local v37 = v35:FindFirstChild("HumanoidRootPart")
    local v38 = v35:FindFirstChild("CameraBone")
    local v39 = v35:FindFirstChild("RightArm")
    local v40 = v35:FindFirstChild("LeftArm")
    v37.Transparency = 1
    if v38 then
        v38.Transparency = 1
    end
    v39.Size = v39.Size * (v_u_27 * v_u_6.ArmScale)
    v40.Size = v40.Size * (v_u_27 * v_u_6.ArmScale)
    v_u_33({ v39, v40 }, p34)
    return v35, v37, v38, v39, v40
end
local function v_u_50(p42, p43) -- name: buildToolCopy
    local v44 = p42:Clone()
    for _, v45 in v44:GetDescendants() do
        if not (v45:GetAttribute("BackWorn") or v45:GetAttribute("KeepOnPark")) then
            continue
        end
        v45:Destroy()
    end
    local v46 = Instance.new("Model")
    v46.Name = "ViewTool"
    v46:SetAttribute("Wrap", p42:GetAttribute("Wrap"))
    if p42:HasTag("WrapVfx") then
        v46:SetAttribute("WrapVfxScale", p43)
        v46:AddTag("WrapVfx")
    end
    for _, v47 in v44:GetChildren() do
        v47.Parent = v46
    end
    v44:Destroy()
    for _, v48 in v46:GetDescendants() do
        if v48:IsA("BasePart") then
            v48.Anchored = true
            v48.CanCollide = false
            v48.CanQuery = false
            v48.CanTouch = false
            v48.CastShadow = false
            v48.Massless = true
            v48.Anchored = false
            v48.LocalTransparencyModifier = 0
        else
            if not (v48:IsA("Script") or (v48:IsA("LocalScript") or v48:IsA("Sound"))) then
                continue
            end
            v48:Destroy()
        end
    end
    local v49 = v46:FindFirstChild("Handle")
    if not (v49 and v49:IsA("BasePart")) then
        v49 = Instance.new("Part")
        v49.Name = "Handle"
        v49.Size = Vector3.new(0.1, 0.1, 0.1)
        v49.Transparency = 1
        v49.CanCollide = false
        v49.CanQuery = false
        v49.CanTouch = false
        v49.Anchored = true
        v49.CanCollide = false
        v49.CanQuery = false
        v49.CanTouch = false
        v49.CastShadow = false
        v49.Massless = true
        v49.Parent = v46
    end
    v49.Anchored = true
    v46.PrimaryPart = v49
    if p43 ~= 1 then
        v46:ScaleTo(p43)
    end
    return v46, v49
end
local function v_u_54(p51, p52) -- name: setToolHidden
    for _, v53 in p51:GetDescendants() do
        if not (v53:IsA("BasePart") or (v53:IsA("Decal") or v53:IsA("Texture"))) then
            continue
        end
        v53.LocalTransparencyModifier = p52 and 1 or 0
    end
end
local function v_u_63(p55, p56, p57, p58) -- name: armCFrame
    -- upvalues: (copy) v_u_27, (copy) v_u_6
    local v59 = p56 - p55
    local v60 = v59.Magnitude <= 0.001 and Vector3.new(-0, -0, -1) or v59.Unit
    local v61 = v_u_27 * v_u_6.ArmScale
    local v62 = p56 + v60 * p58 * v61 - v60 * (v_u_6.ArmLength * v61 / 2)
    return CFrame.lookAt(v62, v62 + v60, p57) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
end
local function v_u_160(p64) -- name: update
    -- upvalues: (copy) v_u_11, (ref) v_u_16, (copy) v_u_15, (copy) v_u_6, (copy) v_u_10, (copy) v_u_9, (copy) v_u_54, (ref) v_u_21, (copy) v_u_26, (copy) v_u_8, (copy) v_u_13, (copy) v_u_27, (copy) v_u_28, (copy) v_u_63
    v_u_11.Apply()
    local v65 = v_u_16
    if v65 ~= nil then
        local v66 = workspace.CurrentCamera
        local v67 = v65.Definition
        if v67.PreFrame then
            v67.PreFrame(v66)
        end
        local v68 = v_u_15.Character
        local v69
        if v68 then
            v69 = v68:FindFirstChild("HumanoidRootPart")
        else
            v69 = v68
        end
        local v70
        if v68 then
            v70 = v68:FindFirstChildOfClass("Humanoid")
        else
            v70 = v68
        end
        local v71 = v_u_6.Aim
        local v72 = v65.AimSpring:step(p64)
        local v73 = math.clamp(v72, 0, 1)
        local v74 = v_u_10.IsFirstPerson()
        local v75
        if v70 == nil then
            v75 = false
        else
            v75 = v70.Health > 0
        end
        local v76 = v_u_9.Step
        local v77
        if v75 then
            v77 = v65.Definition.Scope
        else
            v77 = nil
        end
        local v78 = v76(v77, v73, v74, p64)
        local v79
        if v74 then
            v79 = not v78
        else
            v79 = v74
        end
        if v79 ~= v65.Visible then
            v65.Visible = v79
            for _, v80 in { v65.Rig, v65.ToolCopy } do
                for _, v81 in v80:GetDescendants() do
                    if v81:IsA("BasePart") then
                        v81.LocalTransparencyModifier = v79 and 0 or 1
                    else
                        if not (v81:IsA("Decal") or v81:IsA("Texture")) then
                            continue
                        end
                        v81.LocalTransparencyModifier = v79 and 0 or 1
                    end
                end
            end
        end
        local v82 = v74 or v78
        if v82 ~= v65.ToolHidden or (v78 or v65.ToolScoped) then
            v65.ToolHidden = v82
            v65.ToolScoped = v78
            v_u_54(v65.Tool, v82)
        end
        if v74 then
            v_u_21 = 0
        else
            local v83
            if v75 then
                local v84 = v73 * 0.85 * 20 + 0.5
                v83 = math.floor(v84) / 20
            else
                v83 = 0
            end
            if v83 ~= v_u_21 then
                v_u_26(v68, v83)
            end
        end
        local v85 = v_u_6.Sprint
        local v86 = v65.SprintSpring:step(p64)
        local v87 = math.clamp(v86, 0, 1)
        v65.BaseFov = v_u_8.Get("Fov")
        local v88 = v65.BaseFov + ((v65.Definition.AimFov or v71.Fov) - v65.BaseFov) * v73
        local v89 = v66.FieldOfView - v88
        if math.abs(v89) > 0.0001 then
            v66.FieldOfView = v88
        end
        local v90 = v65.Motion
        local v91 = {
            ["Camera"] = v66.CFrame,
            ["Velocity"] = not v69 and Vector3.new(0, 0, 0) or v69.AssemblyLinearVelocity
        }
        local v92
        if v70 == nil then
            v92 = false
        else
            v92 = v70.FloorMaterial ~= Enum.Material.Air
        end
        v91.Grounded = v92
        v91.BobScale = (v65.Definition.BobScale or 1) * (1 + (v71.BobMultiplier - 1) * v73) * (1 + (v85.BobMultiplier - 1) * v87)
        v91.SwayScale = (v65.Definition.SwayScale or 1) * (1 + (v71.SwayMultiplier - 1) * v73)
        local v93 = v90:Step(p64, v91)
        v65.Drawn = true
        local v94 = v65.Animator:Step(p64)
        local v95 = v65.WallExclude
        local v96 = 2
        local v97 = false
        if v68 then
            v96 = v96 + 1
            if v95[v96] ~= v68 then
                v95[v96] = v68
                v97 = true
            end
        end
        for _, v98 in v_u_13 do
            local v99 = workspace:FindFirstChild(v98)
            if not v99 then
                continue
            end
            v96 = v96 + 1
            if v95[v96] == v99 then
                continue
            end
            v95[v96] = v99
            v97 = true
        end
        for v100 = #v95, v96 + 1, -1 do
            v95[v100] = nil
            v97 = true
        end
        if v97 then
            v65.WallParams.FilterDescendantsInstances = v95
        end
        local v101 = v_u_6.Wall.Reach * v_u_27
        local v102 = workspace:Raycast(v66.CFrame.Position, v66.CFrame.LookVector * v101, v65.WallParams)
        v65.WallSpring:setGoal(not v102 and 0 or 1 - v102.Distance / v101)
        local v103 = v65.WallSpring:step(p64)
        local v104 = math.clamp(v103, 0, 1)
        local v105 = v_u_6.Wall
        local v106 = CFrame.new(v105.Offset * v104)
        local v107 = CFrame.Angles
        local v108 = v105.PitchDeg
        local v109 = math.rad(v108) * v104
        local v110 = v105.YawDeg
        local v111 = v106 * v107(v109, math.rad(v110) * v104, 0)
        local v112 = CFrame.new(v85.Offset * v87)
        local v113 = CFrame.Angles
        local v114 = v85.PitchDeg
        local v115 = math.rad(v114) * v87
        local v116 = v85.YawDeg
        local v117 = math.rad(v116) * v87
        local v118 = v85.RollDeg
        local v119 = v112 * v113(v115, v117, math.rad(v118) * v87)
        local v120 = v66.CFrame * (CFrame.new(v93.Position * v_u_27) * v93.Rotation)
        local v121 = v94.Root
        local v122 = v120 * (CFrame.new(v121.Position * v_u_27) * v121.Rotation) * (CFrame.new(v111.Position * v_u_27) * v111.Rotation) * (CFrame.new(v119.Position * v_u_27) * v119.Rotation)
        local v123
        if v_u_28 then
            v123 = v65.Tool:GetAttribute("DevHoldOffset")
        else
            v123 = nil
        end
        local v124 = v123 or v65.Definition.HoldOffset
        local v125
        if v_u_28 then
            v125 = v65.Tool:GetAttribute("DevAimOffset")
        else
            v125 = nil
        end
        local v126 = v125 or v65.Definition.AimOffset
        if v126 then
            v124 = v124:Lerp(v126, v73)
        end
        local v127 = v65.ToolHandle
        local v128 = v122 * (CFrame.new(v124.Position * v_u_27) * v124.Rotation)
        local v129 = v94.Tool
        v127.CFrame = v128 * (CFrame.new(v129.Position * v_u_27) * v129.Rotation)
        if v67.PlaceTool then
            local v130 = v67.PlaceTool
            local v131 = v66.CFrame
            local v132 = v65.ToolHandle.CFrame
            local v133 = v94.Tool
            local v134 = v130(v131, v132, CFrame.new(v133.Position * v_u_27) * v133.Rotation)
            if v134 then
                v65.ToolHandle.CFrame = v134
            end
        end
        local v135 = v122.UpVector
        local v136
        if v65.RightGrip then
            local v137 = v65.RightGrip.WorldCFrame
            local v138 = v94.RightHand
            v136 = (v137 * (CFrame.new(v138.Position * v_u_27) * v138.Rotation)).Position
        else
            v136 = v122:PointToWorldSpace(Vector3.new(1, -1.6, -2.5) * v_u_27)
        end
        local v139
        if v65.LeftGrip then
            local v140 = v65.LeftGrip.WorldCFrame
            local v141 = v94.LeftHand
            v139 = (v140 * (CFrame.new(v141.Position * v_u_27) * v141.Rotation)).Position
        else
            local v142 = v122 * CFrame.new((v65.Definition.LeftHandRest or Vector3.new(-1.4, -2.2, -1.5)) * v_u_27)
            local v143 = v94.LeftHand
            v139 = (v142 * (CFrame.new(v143.Position * v_u_27) * v143.Rotation)).Position
        end
        local v144 = v65.ToolHandle.CFrame
        for v145, v146 in v65.Held do
            if v145.Parent == nil or v146.Joint.Parent == nil then
                v65.Held[v145] = nil
            else
                local v147
                if v146.Side == "Right" then
                    v147 = v136
                else
                    v147 = v139
                end
                local v148 = v146.Joint
                local v149 = CFrame.new(v147) * v144.Rotation
                local v150 = v146.Offset
                v148.C0 = v144:ToObjectSpace(v149 * (CFrame.new(v150.Position * v_u_27) * v150.Rotation))
            end
        end
        local v151 = v65.MovingParts
        local v152 = v65.MovingCFrames
        v152[1] = v122
        local v153 = v65.Definition
        local v154
        if v_u_28 then
            v154 = v65.Tool:GetAttribute("DevRightShoulder")
        else
            v154 = nil
        end
        local v155
        if v_u_28 then
            v155 = v65.Tool:GetAttribute("DevLeftShoulder")
        else
            v155 = nil
        end
        local v156
        if v_u_28 then
            v156 = v65.Tool:GetAttribute("DevHandInset")
        else
            v156 = nil
        end
        local v157 = v156 or (v153.HandInset or v_u_6.HandInset)
        local v158 = (v154 or (v153.RightShoulder or v_u_6.RightShoulder)) + v94.RightShoulder.Position
        local v159 = (v155 or (v153.LeftShoulder or v_u_6.LeftShoulder)) + v94.LeftShoulder.Position
        v152[2] = v_u_63(v122:PointToWorldSpace(v158 * v_u_27), v136, v135, v157)
        v152[3] = v_u_63(v122:PointToWorldSpace(v159 * v_u_27), v139, v135, v157)
        if v65.CameraBone then
            v152[4] = v122
        end
        workspace:BulkMoveTo(v151, v152, Enum.BulkMoveMode.FireCFrameChanged)
    end
end
local function v_u_163(p161) -- name: timedUpdate
    -- upvalues: (copy) v_u_12, (copy) v_u_160
    local v162 = v_u_12.Start()
    v_u_160(p161)
    v_u_12.Stop("Viewmodel", v162)
end
local function v_u_173(p_u_164) -- name: takeRig
    -- upvalues: (copy) v_u_19, (copy) v_u_41
    local v165 = v_u_19[p_u_164]
    if v165 == nil or v165.Rig.Parent == nil then
        for v166, v167 in v_u_19 do
            if v166 == p_u_164 then
                continue
            end
            v167.Rig:Destroy()
            v_u_19[v166] = nil
        end
        local v168, v169, v170, v171, v172 = v_u_41(p_u_164)
        v165 = {
            ["Rig"] = v168,
            ["Root"] = v169,
            ["CameraBone"] = v170,
            ["Right"] = v171,
            ["Left"] = v172
        }
        v_u_19[p_u_164] = v165
        p_u_164.Destroying:Once(function()
            -- upvalues: (ref) v_u_19, (copy) p_u_164
            if v_u_19[p_u_164] then
                v_u_19[p_u_164].Rig:Destroy()
                v_u_19[p_u_164] = nil
            end
        end)
    end
    return v165.Rig, v165.Root, v165.CameraBone, v165.Right, v165.Left
end
local function v_u_183(p_u_174, p175) -- name: takeCopy
    -- upvalues: (copy) v_u_18, (copy) v_u_50
    local v176 = v_u_18[p_u_174]
    if v176 and (v176.Scale ~= p175 or (v176.Model.Parent == nil or v176.Wrap ~= p_u_174:GetAttribute("Wrap"))) then
        v176.Model:Destroy()
        v_u_18[p_u_174] = nil
        v176 = nil
    end
    if v176 == nil then
        local v177, v178 = v_u_50(p_u_174, p175)
        local v179 = {}
        local v180 = {}
        for _, v181 in v177:GetDescendants() do
            v179[v181] = true
            if not v181:IsA("BasePart") then
                continue
            end
            v180[v181] = v181.Transparency
        end
        v176 = {
            ["Model"] = v177,
            ["Handle"] = v178,
            ["Scale"] = p175,
            ["Base"] = v179,
            ["Transp"] = v180,
            ["Wrap"] = p_u_174:GetAttribute("Wrap")
        }
        v_u_18[p_u_174] = v176
        p_u_174.Destroying:Once(function()
            -- upvalues: (ref) v_u_18, (copy) p_u_174
            local v182 = v_u_18[p_u_174]
            if v182 then
                v182.Model:Destroy()
                v_u_18[p_u_174] = nil
            end
        end)
    end
    return v176.Model, v176.Handle
end
local function v_u_189(p184) -- name: parkCopy
    -- upvalues: (copy) v_u_18, (copy) v_u_17
    local v185 = v_u_18[p184]
    if v185 ~= nil then
        for _, v186 in v185.Model:GetDescendants() do
            if v185.Base[v186] or (not v186.Parent or v186:GetAttribute("KeepOnPark")) then
                continue
            end
            v186:Destroy()
        end
        for v187, v188 in v185.Transp do
            if not v187.Parent or v187.Transparency == v188 then
                continue
            end
            v187.Transparency = v188
        end
        v185.Model:PivotTo(v_u_17)
    end
end
function v_u_14.Show(p190, p191) -- name: Show
    -- upvalues: (copy) v_u_14, (copy) v_u_15, (copy) v_u_173, (copy) v_u_183, (copy) v_u_27, (copy) v_u_5, (copy) v_u_7, (copy) v_u_4, (copy) v_u_6, (copy) v_u_8, (ref) v_u_16, (copy) v_u_3, (ref) v_u_163
    v_u_14.Hide()
    local v_u_192 = v_u_15.Character
    if v_u_192 ~= nil then
        local v193, v194, v195, v196, v197 = v_u_173(v_u_192)
        local v198, v199 = v_u_183(p190, p191.ViewmodelScale * v_u_27)
        local v200 = v199:FindFirstChild("RightGrip")
        local v201 = v199:FindFirstChild("LeftGrip")
        local v202 = { v194, v196, v197 }
        if v195 then
            table.insert(v202, v195)
        end
        local v_u_203 = {
            ["Tool"] = nil,
            ["Definition"] = nil,
            ["Rig"] = nil,
            ["Root"] = nil,
            ["CameraBone"] = nil,
            ["RightArm"] = nil,
            ["LeftArm"] = nil,
            ["ToolCopy"] = nil,
            ["ToolHandle"] = nil,
            ["RightGrip"] = nil,
            ["LeftGrip"] = nil,
            ["Animator"] = nil,
            ["Motion"] = nil,
            ["Connections"] = nil,
            ["MovingParts"] = nil,
            ["MovingCFrames"] = nil,
            ["WallParams"] = nil,
            ["WallSpring"] = nil,
            ["AimSpring"] = nil,
            ["SprintSpring"] = nil,
            ["Sprinting"] = false,
            ["Aiming"] = false,
            ["BaseFov"] = nil,
            ["Held"] = nil,
            ["ShownAt"] = nil,
            ["Drawn"] = false,
            ["Visible"] = nil,
            ["ToolHidden"] = nil,
            ["ToolScoped"] = false,
            ["WallExclude"] = nil,
            ["Found"] = nil,
            ["Tool"] = p190,
            ["Definition"] = p191,
            ["Rig"] = v193,
            ["Root"] = v194,
            ["CameraBone"] = v195,
            ["RightArm"] = v196,
            ["LeftArm"] = v197,
            ["ToolCopy"] = v198,
            ["ToolHandle"] = v199
        }
        if not (v200 and v200:IsA("Attachment")) then
            v200 = nil
        end
        v_u_203.RightGrip = v200
        if not (v201 and v201:IsA("Attachment")) then
            v201 = nil
        end
        v_u_203.LeftGrip = v201
        v_u_203.Animator = v_u_5.new(p191.Clips)
        v_u_203.Motion = v_u_7.new()
        v_u_203.Connections = {}
        v_u_203.MovingParts = v202
        local v204 = #v202
        v_u_203.MovingCFrames = table.create(v204)
        v_u_203.WallParams = RaycastParams.new()
        v_u_203.WallSpring = v_u_4.createSpring(0, {
            ["dampingRatio"] = 1,
            ["frequency"] = nil,
            ["frequency"] = v_u_6.Wall.Frequency
        })
        v_u_203.AimSpring = v_u_4.createSpring(0, {
            ["dampingRatio"] = 1,
            ["frequency"] = nil,
            ["frequency"] = v_u_6.Aim.Frequency
        })
        v_u_203.SprintSpring = v_u_4.createSpring(0, {
            ["dampingRatio"] = 1,
            ["frequency"] = nil,
            ["frequency"] = v_u_6.Sprint.Frequency
        })
        v_u_203.BaseFov = v_u_8.Get("Fov")
        v_u_203.Held = {}
        v_u_203.ShownAt = os.clock()
        v_u_203.WallExclude = { v193, v198 }
        v_u_203.Found = {}
        v_u_203.WallParams.FilterType = Enum.RaycastFilterType.Exclude
        v_u_203.WallParams.FilterDescendantsInstances = v_u_203.WallExclude
        local v205 = v_u_192:FindFirstChildOfClass("Humanoid")
        if v205 then
            local v206 = v_u_203.Connections
            local v207 = v205.StateChanged
            table.insert(v206, v207:Connect(function(_, p208)
                -- upvalues: (copy) v_u_192, (copy) v_u_203
                if p208 == Enum.HumanoidStateType.Landed then
                    local v209 = v_u_192:FindFirstChild("HumanoidRootPart")
                    v_u_203.Motion:Land(not v209 and 30 or -v209.AssemblyLinearVelocity.Y)
                end
            end))
        end
        local v210 = workspace.CurrentCamera
        local v211 = v_u_203.Connections
        local v212 = v198.DescendantAdded
        table.insert(v211, v212:Connect(function(p213)
            -- upvalues: (copy) v_u_203
            if p213:IsA("BasePart") then
                p213.LocalTransparencyModifier = v_u_203.Visible and 0 or 1
            end
        end))
        local v214 = v_u_203.Connections
        local v215 = p190.DescendantAdded
        table.insert(v214, v215:Connect(function(p216)
            -- upvalues: (copy) v_u_203
            if v_u_203.ToolHidden ~= nil and (p216:IsA("BasePart") or (p216:IsA("Decal") or p216:IsA("Texture"))) then
                p216.LocalTransparencyModifier = v_u_203.ToolHidden and 1 or 0
            end
        end))
        v193.Parent = v210
        v198.Parent = v210
        v_u_16 = v_u_203
        v_u_203.Animator:Play("Idle")
        v_u_203.Animator:Play("Equip")
        v_u_3:BindToRenderStep("ViewmodelUpdate", Enum.RenderPriority.Camera.Value + 1, v_u_163)
    end
end
function v_u_14.Hide() -- name: Hide
    -- upvalues: (ref) v_u_16, (copy) v_u_3, (ref) v_u_21, (copy) v_u_10, (copy) v_u_26, (copy) v_u_15, (copy) v_u_8, (copy) v_u_9, (copy) v_u_17, (copy) v_u_18, (copy) v_u_189, (copy) v_u_54
    local v217 = v_u_16
    if v217 ~= nil then
        v_u_16 = nil
        v_u_3:UnbindFromRenderStep("ViewmodelUpdate")
        if v_u_21 ~= 0 and not v_u_10.IsFirstPerson() then
            v_u_26(v_u_15.Character, 0)
        end
        v_u_21 = 0
        for _, v218 in v217.Connections do
            v218:Disconnect()
        end
        v217.Motion:Destroy()
        v217.WallSpring:destroy()
        v217.AimSpring:destroy()
        v217.SprintSpring:destroy()
        local v219 = workspace.CurrentCamera
        if v219.CameraType == Enum.CameraType.Custom then
            v219.FieldOfView = v_u_8.Get("Fov")
        end
        v_u_9.Step(nil, 0, true, 0)
        v217.Rig:PivotTo(v_u_17)
        if v_u_18[v217.Tool] then
            v_u_189(v217.Tool)
        else
            v217.ToolCopy:Destroy()
        end
        v_u_54(v217.Tool, false)
    end
end
function v_u_14.IsFirstPerson() -- name: IsFirstPerson
    -- upvalues: (copy) v_u_20
    return v_u_20()
end
function v_u_14.IsActive() -- name: IsActive
    -- upvalues: (ref) v_u_16
    return v_u_16 ~= nil
end
function v_u_14.PlayClip(p220) -- name: PlayClip
    -- upvalues: (ref) v_u_16
    if v_u_16 then
        v_u_16.Animator:Play(p220)
    end
end
function v_u_14.Kick(p221) -- name: Kick
    -- upvalues: (ref) v_u_16, (copy) v_u_6
    if v_u_16 then
        local v222 = v_u_16.AimSpring:getPosition()
        local v223 = math.clamp(v222, 0, 1)
        v_u_16.Motion:Kick(p221 * (1 + (v_u_6.Aim.RecoilMultiplier - 1) * v223))
    end
end
function v_u_14.SetAiming(p224) -- name: SetAiming
    -- upvalues: (ref) v_u_16
    local v225 = v_u_16
    if v225 == nil or (v225.Definition.AimOffset == nil or v225.Aiming == p224) then
        return false
    end
    v225.Aiming = p224
    v225.AimSpring:setGoal(p224 and 1 or 0)
    return true
end
function v_u_14.SetSprinting(p226) -- name: SetSprinting
    -- upvalues: (ref) v_u_16
    local v227 = v_u_16
    if v227 ~= nil and v227.Sprinting ~= p226 then
        v227.Sprinting = p226
        v227.SprintSpring:setGoal(p226 and 1 or 0)
    end
end
function v_u_14.IsAiming() -- name: IsAiming
    -- upvalues: (ref) v_u_16
    local v228
    if v_u_16 == nil then
        v228 = false
    else
        v228 = v_u_16.Aiming
    end
    return v228
end
local function v_u_235(p229, p230, p231) -- name: findIn
    local v232 = p229.Found[p230]
    if v232 == nil then
        v232 = {}
        p229.Found[p230] = v232
    end
    local v233 = v232[p231]
    if v233 and (v233.Parent and (v233.Name == p231 and v233:IsDescendantOf(p230))) then
        return v233
    else
        local v234 = p230:FindFirstChild(p231, true)
        if v234 then
            v232[p231] = v234
            return v234
        else
            v232[p231] = nil
            return v234
        end
    end
end
function v_u_14.GetAttachment(p236) -- name: GetAttachment
    -- upvalues: (ref) v_u_16, (copy) v_u_235, (copy) v_u_10
    local v237 = v_u_16
    if v237 == nil then
        return nil
    else
        local v238 = v_u_235
        local v239
        if v_u_10.IsFirstPerson() then
            v239 = v237.ToolCopy
        else
            v239 = v237.Tool
        end
        local v240 = v238(v237, v239, p236)
        if v240 and v240:IsA("Attachment") then
            return v240.WorldCFrame
        else
            return nil
        end
    end
end
function v_u_14.GetEffectPart(p241) -- name: GetEffectPart
    -- upvalues: (ref) v_u_16, (copy) v_u_235, (copy) v_u_10
    local v242 = v_u_16
    if v242 == nil then
        return nil
    else
        local v243 = v_u_235
        local v244
        if v_u_10.IsFirstPerson() then
            v244 = v242.ToolCopy
        else
            v244 = v242.Tool
        end
        local v245 = v243(v242, v244, p241)
        if v245 and v245:IsA("BasePart") then
            return v245
        else
            return nil
        end
    end
end
function v_u_14.GetPart(p246) -- name: GetPart
    -- upvalues: (ref) v_u_16, (copy) v_u_235
    local v247 = v_u_16
    if v247 == nil then
        return nil
    else
        local v248 = v_u_235(v247, v247.ToolCopy, p246)
        if v248 and v248:IsA("BasePart") then
            return v248
        else
            return nil
        end
    end
end
function v_u_14.IsDrawn() -- name: IsDrawn
    -- upvalues: (ref) v_u_16
    local v249
    if v_u_16 == nil then
        v249 = false
    else
        v249 = v_u_16.Drawn
    end
    return v249
end
local function v_u_252(p250) -- name: jointOf
    for _, v251 in p250:GetChildren() do
        if not v251:IsA("Weld") or v251.Part1 ~= p250 then
            continue
        end
        return v251
    end
    return nil
end
function v_u_14.HoldPart(p253, p254, p255) -- name: HoldPart
    -- upvalues: (ref) v_u_16, (copy) v_u_14, (copy) v_u_252
    local v256 = v_u_16
    local v257 = v_u_14.GetPart(p253)
    local v258
    if v257 then
        v258 = v_u_252(v257)
    else
        v258 = v257
    end
    if v256 ~= nil and (v257 ~= nil and v258 ~= nil) then
        if v258:GetAttribute("RestC0") == nil then
            v258:SetAttribute("RestC0", v258.C0)
        end
        v256.Held[v257] = {
            ["Side"] = p254,
            ["Offset"] = p255 or CFrame.identity,
            ["Joint"] = v258
        }
    end
end
function v_u_14.ReleasePart(p259) -- name: ReleasePart
    -- upvalues: (ref) v_u_16, (copy) v_u_14
    local v260 = v_u_16
    local v261 = v_u_14.GetPart(p259)
    if v260 and v261 then
        v260.Held[v261] = nil
    end
end
function v_u_14.GetInstances() -- name: GetInstances
    -- upvalues: (ref) v_u_16
    local v262 = v_u_16
    return v262 and { v262.Rig, v262.ToolCopy } or {}
end
return v_u_14
