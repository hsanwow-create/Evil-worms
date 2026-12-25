local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("ContextActionService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = game:GetService("TweenService")
local v_u_7 = game:GetService("GuiService")
local v_u_8 = v_u_2:WaitForChild("Services")
local v_u_9 = require(script.Parent:WaitForChild("Structures"))
local v_u_10 = require(script.Parent:WaitForChild("BuildPackets"))
local v_u_11 = require(script.Parent:WaitForChild("Buildings"))
local v_u_12 = require(script.Parent:WaitForChild("BuildingRig"))
local v_u_13 = require(script.Parent:WaitForChild("SupportRig"))
local v_u_14 = require(v_u_8:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_15 = require(v_u_8:WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("PlayBounds"))
local v_u_16 = require(v_u_8:WaitForChild("UIService"):WaitForChild("Notify"))
local v_u_17 = require(v_u_8:WaitForChild("UIService"):WaitForChild("BossBar"))
local v_u_18 = require(v_u_8:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_19 = require(v_u_8:WaitForChild("SettingsService"):WaitForChild("ClientSettings"))
local v20 = {}
local v_u_21 = v_u_1.LocalPlayer
local v_u_22 = workspace.CurrentCamera
local v_u_23 = Color3.fromRGB(200, 242, 90)
local v_u_24 = Color3.fromRGB(255, 77, 94)
local v_u_25 = Color3.fromRGB(8, 85, 240)
local v_u_26 = Color3.fromRGB(255, 40, 50)
local v_u_27 = v_u_10.Refusal
local v_u_28 = {
    [v_u_27.Points] = "Not enough build points",
    [v_u_27.Range] = "Can\'t build there",
    [v_u_27.Ground] = "Needs flatter ground",
    [v_u_27.Blocked] = "Something is in the way",
    [v_u_27.Limit] = "You can\'t have any more of these",
    [v_u_27.NoTool] = "Can\'t build right now",
    [v_u_27.Flat] = "Needs flat ground",
    [v_u_27.Room] = "Not enough room for its upgrades",
    [v_u_27.Sky] = "Needs open sky above it",
    [v_u_27.Owner] = "Only the owner can upgrade it",
    [v_u_27.Wait] = "Not ready yet",
    [v_u_27.NukeGap] = "Too soon after the last nuke",
    [v_u_27.Mark] = "Can\'t hit that spot",
    [v_u_27.Broken] = "Recall interrupted"
}
local v_u_29 = nil
local v_u_30 = {}
local v_u_31 = false
local v_u_32 = nil
local v_u_33 = 1
local v_u_34 = 0
local v_u_35 = nil
local v_u_36 = nil
local v_u_37 = nil
local v_u_38 = {}
local v_u_39 = nil
local v_u_40 = nil
local v_u_41 = false
local v_u_42 = ""
local v_u_43 = RaycastParams.new()
v_u_43.FilterType = Enum.RaycastFilterType.Include
local function v_u_48(p44) -- name: template
    -- upvalues: (copy) v_u_2
    local v45 = v_u_2:WaitForChild("Assets"):FindFirstChild(p44.Kind == "Building" and "Buildings" or "Structures")
    if v45 then
        v45 = v45:FindFirstChild(p44.Model)
    end
    if v45 and v45:IsA("Model") then
        return v45:Clone()
    end
    local v46 = Instance.new("Model")
    local v47 = Instance.new("Part")
    v47.Name = "StandIn"
    v47.Size = p44.Size
    v47.Color = p44.Color
    v47.Material = Enum.Material.WoodPlanks
    v47.CFrame = CFrame.new(0, p44.Size.Y / 2, 0)
    v47.Parent = v46
    v46.PrimaryPart = v47
    v46.WorldPivot = CFrame.new()
    return v46
end
local function v_u_53(p49) -- name: owned
    -- upvalues: (copy) v_u_21
    local v50 = workspace:FindFirstChild("Structures")
    local v51 = 0
    for _, v52 in not v50 and {} or v50:GetChildren() do
        if v52:GetAttribute("Owner") ~= v_u_21.UserId or v52:GetAttribute("Id") ~= p49 then
            continue
        end
        v51 = v51 + 1
    end
    return v51
end
local function v_u_60() -- name: paintCards
    -- upvalues: (copy) v_u_30, (copy) v_u_9, (ref) v_u_33, (copy) v_u_21, (copy) v_u_23, (copy) v_u_24, (copy) v_u_6
    for v54, v55 in v_u_30 do
        local v56 = v_u_9.List[v54]
        v55:FindFirstChild("Selected").Enabled = v54 == v_u_33
        local v57 = (v_u_21:GetAttribute("BuildPoints") or 0) >= v56.Cost
        local v58 = v55:FindFirstChild("Cost")
        local v59
        if v57 then
            v59 = v_u_23
        else
            v59 = v_u_24
        end
        v58.TextColor3 = v59
        v_u_6:Create(v55:FindFirstChildOfClass("UIScale"), TweenInfo.new(0.12), {
            ["Scale"] = v54 == v_u_33 and 1.06 or 1
        }):Play()
    end
end
local function v_u_82() -- name: buildCards
    -- upvalues: (ref) v_u_29, (copy) v_u_2, (copy) v_u_9, (copy) v_u_48, (ref) v_u_33, (copy) v_u_60, (copy) v_u_18, (copy) v_u_30
    if v_u_29 ~= nil then
        local v61 = v_u_29.Root.Cards
        local v62 = v_u_2:WaitForChild("Assets"):WaitForChild("UI"):WaitForChild("BuildCard")
        for v_u_63, v64 in v_u_9.List do
            local v65 = v62:Clone()
            v65.LayoutOrder = v_u_63
            v65:FindFirstChild("ItemName").Text = v64.Name
            v65:FindFirstChild("Cost").Text = ("%d <font color=\"#C9BFD3\">pts</font>"):format(v64.Cost)
            local v66 = v65:FindFirstChild("Preview")
            local v67 = v_u_48(v64)
            v67:PivotTo(CFrame.new())
            v67.Parent = v66
            local v68 = Instance.new("Camera")
            local v69 = v64.Size
            local v70 = v69.X
            local v71 = v69.Y
            local v72 = v69.Z
            local v73 = math.max(v70, v71, v72) * 1.15
            local v74 = v69.Y / 2
            local v75 = Vector3.new(0, v74, 0)
            v68.FieldOfView = 40
            local v76 = CFrame.lookAt
            local v77 = v73 * 0.75
            local v78 = v73 * 0.55
            local v79 = v73 * 1.1
            v68.CFrame = v76(v75 + Vector3.new(v77, v78, v79), v75)
            v68.Parent = v66
            v66.CurrentCamera = v68
            v65.Activated:Connect(function()
                -- upvalues: (copy) v_u_63, (ref) v_u_9, (ref) v_u_33, (ref) v_u_60, (ref) v_u_18
                local v80 = v_u_63
                local v81 = #v_u_9.List
                v_u_33 = (v80 - 1) % v81 + 1
                v_u_60()
                v_u_18.Play("Menu.Tab")
            end)
            v65.Parent = v61
            v_u_30[v_u_63] = v65
        end
    end
end
local function v_u_93(p83) -- name: makeGhost
    -- upvalues: (ref) v_u_35, (copy) v_u_38, (ref) v_u_39, (ref) v_u_36, (copy) v_u_48, (copy) v_u_11, (copy) v_u_22
    if v_u_35 then
        v_u_35:Destroy()
        v_u_35 = nil
    end
    local v84 = v_u_38
    table.clear(v84)
    v_u_39 = nil
    v_u_36 = nil
    local v85 = v_u_48(p83)
    for _, v86 in v85:GetDescendants() do
        if v86:IsA("BasePart") then
            v86.Anchored = true
            v86.CanCollide = false
            v86.CanQuery = false
            v86.CanTouch = false
            v86.CastShadow = false
            if v86.Transparency >= 1 then
                continue
            end
            v86.Transparency = 0.45
            v86.Material = Enum.Material.Neon
            if v86:IsA("MeshPart") then
                v86.TextureID = ""
            end
            local v87 = v_u_38
            table.insert(v87, v86)
        else
            if not (v86:IsA("SurfaceAppearance") or v86:IsA("Decal")) then
                continue
            end
            v86:Destroy()
        end
    end
    if p83.Kind == "Building" then
        local v88 = v_u_11.ById[p83.Id].Swing
        local v89 = Instance.new("Part")
        v89.Name = "Room"
        v89.Shape = Enum.PartType.Cylinder
        local v90 = v88 * 2
        local v91 = v88 * 2
        v89.Size = Vector3.new(0.1, v90, v91)
        v89.CFrame = v85:GetPivot() * CFrame.new(0, 0.35, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
        v89.Anchored = true
        v89.CanCollide = false
        v89.CanQuery = false
        v89.CanTouch = false
        v89.CastShadow = false
        v89.Material = Enum.Material.Neon
        v89.Transparency = 0.85
        v89.Parent = v85
        local v92 = v_u_38
        table.insert(v92, v89)
    end
    v85.Name = "BuildGhost"
    v85.Parent = v_u_22
    v_u_35 = v85
    v_u_36 = p83
end
local function v_u_149() -- name: updateGhost
    -- upvalues: (ref) v_u_37, (copy) v_u_9, (ref) v_u_33, (ref) v_u_36, (copy) v_u_93, (copy) v_u_21, (ref) v_u_32, (ref) v_u_35, (copy) v_u_43, (ref) v_u_41, (ref) v_u_42, (copy) v_u_28, (copy) v_u_27, (ref) v_u_40, (ref) v_u_34, (copy) v_u_11, (copy) v_u_15, (copy) v_u_10, (copy) v_u_22, (copy) v_u_1, (copy) v_u_53, (copy) v_u_25, (copy) v_u_26, (ref) v_u_39, (copy) v_u_38
    local v94 = v_u_37 or v_u_9.List[v_u_33]
    if v_u_36 ~= v94 then
        v_u_93(v94)
    end
    local v95 = v_u_21.Character
    local v96
    if v95 then
        v96 = v95:FindFirstChild("HumanoidRootPart")
    else
        v96 = v95
    end
    if v96 ~= nil and (v_u_32 ~= nil and v_u_35 ~= nil) then
        local v97 = v_u_32.GetAimHit() or v_u_32.GetAimRay().Origin + v_u_32.GetAimRay().Direction.Unit * v_u_9.PlaceRange
        local v98 = v97.X - v96.Position.X
        local v99 = v97.Z - v96.Position.Z
        local v100 = Vector3.new(v98, 0, v99)
        if v100.Magnitude > v_u_9.PlaceRange then
            v97 = v96.Position + v100.Unit * v_u_9.PlaceRange
        end
        local v101 = workspace:FindFirstChild("Map")
        local v102 = workspace:FindFirstChild("Structures")
        local v103 = { workspace.Terrain }
        if v101 then
            table.insert(v103, v101)
        end
        if v102 then
            table.insert(v103, v102)
        end
        v_u_43.FilterDescendantsInstances = v103
        local v104 = workspace
        local v105 = v97.X
        local v106 = v97.Y + 6
        local v107 = v97.Z
        local v108 = v104:Raycast(Vector3.new(v105, v106, v107), Vector3.new(0, -16, 0), v_u_43)
        v_u_41 = true
        v_u_42 = ""
        local v109
        if v101 then
            v109 = { workspace.Terrain, v101 }
        else
            v109 = { workspace.Terrain }
        end
        if v108 == nil or v108.Material == Enum.Material.Water then
            local v110 = v_u_28[v_u_27.Ground]
            v_u_41 = false
            v_u_42 = v110
            v_u_40 = nil
            local v111 = v_u_34
            v_u_35:PivotTo(CFrame.new(v97) * CFrame.Angles(0, math.rad(v111), 0))
        else
            v_u_40 = v108.Position
            local v112, v113
            if v_u_37 then
                local v114 = v_u_11.Check
                local v115 = v_u_37.Id
                local v116 = v108.Position
                local v117 = v_u_34 % 360
                v112, v113 = v114(v115, v116, math.floor(v117), v109, v102)
            else
                v112 = nil
                v113 = nil
            end
            local v118 = v_u_35
            if not v112 then
                local v119 = v_u_34
                v112 = CFrame.new(v108.Position) * CFrame.Angles(0, math.rad(v119), 0)
            end
            v118:PivotTo(v112)
            if v94.Kind == "Tar" then
                local v120 = { workspace.Terrain }
                if v101 then
                    table.insert(v120, v101)
                end
                v_u_9.Conform(v_u_35, v120)
            end
            if v102 and v108.Instance:IsDescendantOf(v102) then
                local v121 = v_u_28[v_u_27.Blocked]
                v_u_41 = false
                v_u_42 = v121
            elseif v_u_37 or v108.Normal.Y >= v_u_9.MaxSlope then
                local v122 = v_u_9.CanReach
                local v123 = v95:FindFirstChild("Head")
                local v124 = v108.Position
                local v125
                if v101 then
                    v125 = { workspace.Terrain, v101 }
                else
                    v125 = { workspace.Terrain }
                end
                if v122(v96, v123, v124, v125) then
                    local v126 = v_u_15.Inside
                    local v127 = v108.Position
                    local v128 = v94.Size.X
                    local v129 = v94.Size.Z
                    if v126(v127, -math.max(v128, v129) / 2) then
                        if v113 then
                            local v130 = v_u_28[v_u_10.OfFault[v113]]
                            v_u_41 = false
                            v_u_42 = v130
                        elseif not v_u_37 then
                            local v131 = v_u_11.Overlaps
                            local v132 = v108.Position
                            local v133 = v94.Size.X
                            local v134 = v94.Size.Z
                            if v131(v102, v132, math.max(v133, v134) / 2, v94.Size.Y) then
                                local v135 = v_u_28[v_u_27.Blocked]
                                v_u_41 = false
                                v_u_42 = v135
                            end
                        end
                    else
                        v_u_41 = false
                        v_u_42 = "Outside the play area"
                    end
                else
                    v_u_41 = false
                    v_u_42 = "Can\'t reach that spot"
                end
            else
                local v136 = v_u_28[v_u_27.Ground]
                v_u_41 = false
                v_u_42 = v136
            end
        end
        if v_u_37 then
            if v_u_21:GetAttribute("BuildingPlaced") then
                v_u_41 = false
                v_u_42 = "Already placed this round"
            end
        elseif v_u_41 then
            local v137 = v_u_34
            local v138 = CFrame.new(v_u_40) * CFrame.Angles(0, math.rad(v137), 0) * CFrame.new(0, v94.Size.Y / 2 + 0.4, 0)
            local v139 = OverlapParams.new()
            v139.FilterType = Enum.RaycastFilterType.Exclude
            local v140 = { workspace.Terrain, v_u_22 }
            if v101 then
                v101 = v101:FindFirstChild("Ground")
            end
            if v101 then
                table.insert(v140, v101)
            end
            for _, v141 in v_u_1:GetPlayers() do
                if not v141.Character or v94.Kind ~= "Wire" and (v94.Kind ~= "Tar" and not v141:GetAttribute("Ghost")) then
                    continue
                end
                local v142 = v141.Character
                table.insert(v140, v142)
            end
            v139.FilterDescendantsInstances = v140
            for _, v143 in workspace:GetPartBoundsInBox(v138, v94.Size * Vector3.new(0.9, 0.7, 0.9), v139) do
                if not (v143.CanCollide or v102 and v143:IsDescendantOf(v102)) then
                    continue
                end
                local v144 = v_u_28[v_u_27.Blocked]
                v_u_41 = false
                v_u_42 = v144
            end
        end
        if not v_u_37 then
            if v_u_41 and (v_u_21:GetAttribute("BuildPoints") or 0) < v94.Cost then
                local v145 = ("%s, %d of %d"):format(v_u_28[v_u_27.Points], v_u_21:GetAttribute("BuildPoints") or 0, v94.Cost)
                v_u_41 = false
                v_u_42 = v145
            elseif v_u_41 and v_u_53(v94.Id) >= v94.Max then
                local v146 = ("You can only have %d of these"):format(v94.Max)
                v_u_41 = false
                v_u_42 = v146
            end
        end
        local v147
        if v_u_41 then
            v147 = v_u_25
        else
            v147 = v_u_26
        end
        if v147 ~= v_u_39 then
            v_u_39 = v147
            for _, v148 in v_u_38 do
                v148.Color = v147
            end
        end
    end
end
function v20.SetActive(p150, p151, p152) -- name: SetActive
    -- upvalues: (ref) v_u_31, (ref) v_u_32, (ref) v_u_37, (ref) v_u_29, (copy) v_u_60, (copy) v_u_4, (copy) v_u_7, (ref) v_u_33, (copy) v_u_9, (copy) v_u_18, (ref) v_u_35, (copy) v_u_38, (ref) v_u_39, (ref) v_u_36
    v_u_31 = p150
    v_u_32 = p151
    local v153
    if p150 then
        v153 = p152
    else
        v153 = nil
    end
    v_u_37 = v153
    if v_u_29 then
        local v154 = v_u_29
        local v155
        if p150 then
            v155 = p152 == nil
        else
            v155 = p150
        end
        v154.Enabled = v155
    end
    if p150 and p152 == nil then
        v_u_60()
        v_u_4:BindActionAtPriority("BuildPrev", function(_, p156, p157)
            -- upvalues: (ref) v_u_7, (ref) v_u_33, (ref) v_u_9, (ref) v_u_60, (ref) v_u_18
            if p157.KeyCode == Enum.KeyCode.DPadLeft and v_u_7.SelectedObject ~= nil then
                return Enum.ContextActionResult.Pass
            end
            if p156 == Enum.UserInputState.Begin then
                local v158 = v_u_33 - 1
                local v159 = #v_u_9.List
                v_u_33 = (v158 - 1) % v159 + 1
                v_u_60()
                v_u_18.Play("Menu.Tab")
            end
            return Enum.ContextActionResult.Sink
        end, false, 3000, Enum.KeyCode.Q, Enum.KeyCode.DPadLeft)
        v_u_4:BindActionAtPriority("BuildNext", function(_, p160, p161)
            -- upvalues: (ref) v_u_7, (ref) v_u_33, (ref) v_u_9, (ref) v_u_60, (ref) v_u_18
            if p161.KeyCode == Enum.KeyCode.DPadRight and v_u_7.SelectedObject ~= nil then
                return Enum.ContextActionResult.Pass
            end
            if p160 == Enum.UserInputState.Begin then
                local v162 = v_u_33 + 1
                local v163 = #v_u_9.List
                v_u_33 = (v162 - 1) % v163 + 1
                v_u_60()
                v_u_18.Play("Menu.Tab")
            end
            return Enum.ContextActionResult.Sink
        end, false, 3000, Enum.KeyCode.E, Enum.KeyCode.DPadRight)
    else
        v_u_4:UnbindAction("BuildPrev")
        v_u_4:UnbindAction("BuildNext")
        if v_u_35 then
            v_u_35:Destroy()
            v_u_35 = nil
        end
        local v164 = v_u_38
        table.clear(v164)
        v_u_39 = nil
        v_u_36 = nil
    end
end
function v20.CanPlace() -- name: CanPlace
    -- upvalues: (ref) v_u_31, (ref) v_u_41
    local v165 = v_u_31
    if v165 then
        v165 = v_u_41
    end
    return v165
end
function v20.Place() -- name: Place
    -- upvalues: (ref) v_u_31, (ref) v_u_41, (ref) v_u_40, (ref) v_u_42, (copy) v_u_16, (copy) v_u_18, (ref) v_u_37, (copy) v_u_10, (ref) v_u_34, (ref) v_u_33
    if not v_u_31 then
        return false
    end
    if v_u_41 and v_u_40 ~= nil then
        if v_u_37 then
            local v166 = v_u_10.PlaceBuilding
            local v167 = v_u_40
            local v168 = v_u_34 % 360
            v166:Fire(v167, (math.floor(v168)))
        else
            v_u_10.Place:Fire(v_u_33, v_u_40, v_u_34 % 360)
        end
        return true
    end
    local v169 = v_u_42 == "" and "Can\'t build there" or v_u_42
    v_u_16.Error(v169)
    v_u_18.Play("Menu.Deny")
    return false
end
function v20.Rotate() -- name: Rotate
    -- upvalues: (ref) v_u_31, (copy) v_u_5, (ref) v_u_34, (copy) v_u_18
    if v_u_31 and v_u_5.PreferredInput == Enum.PreferredInput.Touch then
        v_u_34 = (v_u_34 + 45) % 360
        v_u_18.Play("Menu.Hover")
    end
end
local function v_u_173(p170) -- name: stepRotate
    -- upvalues: (copy) v_u_5, (ref) v_u_34
    local v171 = v_u_5:IsKeyDown(Enum.KeyCode.R)
    for _, v172 in v_u_5:GetConnectedGamepads() do
        if not v_u_5:IsGamepadButtonDown(v172, Enum.KeyCode.ButtonX) then
            continue
        end
        v171 = true
    end
    if v171 and not v_u_5:GetFocusedTextBox() then
        v_u_34 = (v_u_34 + math.min(p170, 0.1) * 150) % 360
    end
end
local v_u_174 = {}
v_u_19.Changed:Connect(function(p175)
    -- upvalues: (copy) v_u_174
    if p175 == "Bars" then
        for _, v176 in v_u_174 do
            v176.BarHp = nil
        end
    end
end)
local v_u_177 = {
    ["Barricade"] = "ChewWood",
    ["Scarecrow"] = "ChewHay",
    ["Turret"] = "ChewMetal",
    ["FlakNest"] = "ChewMetal",
    ["MortarPit"] = "ChewMetal",
    ["AidStation"] = "ChewMetal",
    ["ChargeShed"] = "ChewMetal",
    ["LandingBeacon"] = "ChewMetal",
    ["NukeCaller"] = "ChewMetal",
    ["FrostVent"] = "ChewMetal"
}
local v_u_178 = {
    "Tar11",
    "Tar14",
    "Tar17",
    "Tar19"
}
local function v_u_198(p179) -- name: watchStructure
    -- upvalues: (copy) v_u_174, (copy) v_u_11, (copy) v_u_17, (copy) v_u_177, (copy) v_u_2, (copy) v_u_23, (copy) v_u_178, (copy) v_u_14
    if p179:IsA("Model") and not v_u_174[p179] then
        local v180 = v_u_11.ById[p179:GetAttribute("Id")]
        local v181
        if v180 then
            v181 = v180.Tiers[p179:GetAttribute("BuildingTier")]
        else
            v181 = v180
        end
        if v181 then
            local v182 = v_u_174
            local v183 = {
                ["Boss"] = nil,
                ["BarAt"] = nil,
                ["Chew"] = nil,
                ["ChewAt"] = 0,
                ["Boss"] = v_u_17.AcquireBuilding(v180.Name)
            }
            local v184 = p179:GetPivot()
            local v185 = v181.BarHeight
            v183.BarAt = v184:PointToWorldSpace((Vector3.new(0, v185, 0)))
            v183.Chew = v_u_177[v180.Id]
            v182[p179] = v183
            return
        else
            local v186 = v_u_2:WaitForChild("Assets"):FindFirstChild("WormHealthBar")
            if v186 ~= nil then
                local v187 = v186:Clone()
                v187.Size = UDim2.fromScale(4, 0.45)
                local _, v188 = p179:GetBoundingBox()
                local v189 = v188.Y / 2 + 1
                v187.StudsOffsetWorldSpace = Vector3.new(0, v189, 0)
                v187.Adornee = p179.PrimaryPart or p179:FindFirstChildWhichIsA("BasePart", true)
                v187.Enabled = false
                local v190 = v187:FindFirstChild("Fill", true)
                if v190 and v190:IsA("Frame") then
                    v190.BackgroundColor3 = v_u_23
                end
                v187.Parent = p179
                local v191 = p179:FindFirstChild("Beacon", true)
                local v192
                if v191 then
                    v192 = Instance.new("PointLight")
                    v192.Color = Color3.fromRGB(255, 60, 50)
                    v192.Range = 14
                    v192.Brightness = 0
                    v192.Parent = v191
                else
                    v192 = nil
                end
                local v193 = p179:GetAttribute("Id")
                local v194
                if v193 == "Tar" then
                    v194 = {}
                    for _, v195 in v_u_178 do
                        local v196 = p179:FindFirstChild(v195)
                        if not (v196 and v196:IsA("BasePart")) then
                            continue
                        end
                        local v197 = v_u_14.Attach("TarBubbles", v196)
                        v197:SetEnabled(true)
                        table.insert(v194, v197)
                    end
                else
                    v194 = nil
                end
                v_u_174[p179] = {
                    ["Gui"] = nil,
                    ["Fill"] = nil,
                    ["Beacon"] = nil,
                    ["Light"] = nil,
                    ["Chew"] = nil,
                    ["ChewAt"] = 0,
                    ["Bubbles"] = nil,
                    ["Gui"] = v187,
                    ["Fill"] = v187:FindFirstChild("Fill", true),
                    ["Beacon"] = v191,
                    ["Light"] = v192,
                    ["Chew"] = v_u_177[v193],
                    ["Bubbles"] = v194
                }
            end
        end
    else
        return
    end
end
local v_u_199 = {}
local function v_u_209(p200) -- name: turretOf
    -- upvalues: (copy) v_u_199
    local v201 = v_u_199[p200]
    if v201 then
        return v201
    end
    local v202 = p200:FindFirstChild("TurretHead", true)
    local v203 = p200:GetAttribute("HeadPivot")
    local v204 = p200:GetPivot()
    local v205 = v204:PointToWorldSpace(typeof(v203) ~= "Vector3" and Vector3.new(0, 2.6, 0) or v203)
    local v206 = CFrame.new(v205) * v204.Rotation
    local v207
    if v202 then
        v207 = v206:ToObjectSpace(v202.CFrame)
    else
        v207 = CFrame.identity
    end
    local v208 = {
        ["Model"] = nil,
        ["Head"] = nil,
        ["Pivot"] = nil,
        ["Rest"] = nil,
        ["Yaw"] = 0,
        ["Pitch"] = 0,
        ["WantYaw"] = 0,
        ["WantPitch"] = 0,
        ["LastShot"] = (-1 / 0),
        ["Model"] = p200,
        ["Head"] = v202,
        ["Pivot"] = v206,
        ["Rest"] = v207
    }
    v_u_199[p200] = v208
    return v208
end
local function v_u_227(p210, p211) -- name: onTurretShot
    -- upvalues: (copy) v_u_209, (copy) v_u_22, (copy) v_u_14, (copy) v_u_18
    local v212 = workspace:FindFirstChild("Structures")
    if v212 ~= nil then
        for _, v213 in v212:GetChildren() do
            if not v213:IsA("Model") or v213:GetAttribute("Uid") ~= p210 then
                continue
            end
            local v214 = v_u_209(v213)
            local v215 = v214.Pivot:PointToObjectSpace(p211)
            local v216 = -v215.X
            local v217 = -v215.Z
            v214.WantYaw = math.atan2(v216, v217)
            local v218 = v215.Y
            local v219 = v215.X * v215.X + v215.Z * v215.Z
            local v220 = math.sqrt(v219)
            local v221 = math.atan2(v218, v220)
            v214.WantPitch = math.clamp(v221, -0.2617993877991494, 0.2617993877991494)
            v214.LastShot = os.clock()
            local v222 = v214.Head
            if v222 then
                v222 = v222:FindFirstChild("Muzzle")
            end
            local v223
            if v222 and v222:IsA("Attachment") then
                v223 = v222.WorldPosition
            else
                v223 = v214.Pivot.Position + v214.Pivot:VectorToWorldSpace(Vector3.new(0, 0.2, -1.6))
            end
            local v224 = (v223 - v_u_22.CFrame.Position).Magnitude
            if v224 < 260 then
                v_u_14.Play("MuzzleMinigun", CFrame.lookAt(v223, p211), {
                    ["Scale"] = 0.8
                })
                v_u_14.Tracer(v223, p211, 0.7)
                v_u_18.Play("AK.Fire", v223, 0.45, 1.2)
            end
            if v224 < 120 then
                local v225 = v214.Pivot * CFrame.Angles(0, v214.Yaw, 0)
                local v226 = v225.Position + v225.LookVector * 0.2 + v225.UpVector * 0.4
                v_u_14.Play("TurretShell", CFrame.lookAt(v226, v226 + v225.RightVector + v225.UpVector * 0.8))
                v214.Shots = (v214.Shots or 0) + 1
                if v214.Shots % 5 == 0 then
                    v_u_14.Play("TurretSmoke", CFrame.lookAt(v223, v223 + Vector3.new(0, 1, 0)))
                end
            end
            return
        end
    end
end
local function v_u_240(p228) -- name: stepTurrets
    -- upvalues: (copy) v_u_199
    local v229 = os.clock()
    for v230, v231 in v_u_199 do
        if v230.Parent == nil then
            v_u_199[v230] = nil
        else
            if v229 - v231.LastShot > 1.2 then
                local v232 = v229 * 0.6 + v231.Pivot.Position.X
                v231.WantYaw = math.sin(v232) * 1.2
                v231.WantPitch = 0
            end
            local v233 = (v231.WantYaw - v231.Yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
            local v234 = v231.Yaw
            local v235 = p228 * 12
            v231.Yaw = v234 + v233 * math.min(1, v235)
            local v236 = v231.Pitch
            local v237 = v231.WantPitch - v231.Pitch
            local v238 = p228 * 12
            v231.Pitch = v236 + v237 * math.min(1, v238)
            local v239 = v231.Head
            if not v239 then
                continue
            end
            v239.CFrame = v231.Pivot * CFrame.Angles(0, v231.Yaw, 0) * CFrame.Angles(v231.Pitch, 0, 0) * v231.Rest
        end
    end
end
local v_u_241 = 0
local function v_u_282() -- name: stepWorld
    -- upvalues: (ref) v_u_241, (copy) v_u_174, (copy) v_u_17, (copy) v_u_22, (copy) v_u_19, (copy) v_u_14, (copy) v_u_18
    local v242 = os.clock()
    local v243 = v242 % 0.9 < 0.18
    local v244 = v_u_241 <= v242
    if v244 then
        v_u_241 = v242 + 0.9
    end
    for v245, v246 in v_u_174 do
        if v245.Parent == nil then
            if v246.Boss then
                v_u_17.Release(v246.Boss)
            end
            v_u_174[v245] = nil
        else
            local v247 = v246.Boss
            local v248 = v246.BarAt
            if v247 and v248 then
                local v249 = v_u_22.CFrame.Position - v248
                local v250 = v249.Magnitude
                local v251 = v_u_17.SetPosition
                local v252 = v250 / 3
                v251(v247, v248 + v249 * (math.min(3, v252) / math.max(v250, 0.01)))
            end
            local v253 = v245:GetAttribute("Health")
            local v254 = v245:GetAttribute("MaxHealth")
            if typeof(v253) == "number" and (typeof(v254) == "number" and v254 > 0) then
                if v253 ~= v246.BarHp or v254 ~= v246.BarMax then
                    v246.BarHp = v253
                    v246.BarMax = v254
                    if v247 then
                        local v255 = v_u_17.Set
                        local v256 = v253 / v254
                        local v257
                        if v253 > 0 then
                            local v258 = math.ceil(v253)
                            v257 = string.gsub(tostring(v258), "^(%d+)(%d%d%d)$", "%1,%2")
                        else
                            v257 = "Wrecked"
                        end
                        v255(v247, v256, v257)
                        local v259 = v247.Count
                        local v260
                        if v253 > 0 then
                            v260 = Color3.new(1, 1, 1)
                        else
                            v260 = Color3.fromRGB(255, 138, 150)
                        end
                        v259.TextColor3 = v260
                        v_u_17.SetShown(v247, true)
                    elseif v246.Gui and v246.Fill then
                        local v261 = v246.Gui
                        local v262
                        if v253 < v254 - 0.5 and v253 > 0 then
                            v262 = v_u_19.HealthBars()
                        else
                            v262 = false
                        end
                        v261.Enabled = v262
                        local v263 = v246.Fill
                        local v264 = UDim2.fromScale
                        local v265 = v253 / v254
                        v263.Size = v264(math.clamp(v265, 0, 1), 1)
                    end
                end
                local v266 = v246.Chew
                if v266 and (v246.LastHp and (v253 < v246.LastHp - 0.5 and v246.ChewAt <= v242)) then
                    v246.ChewAt = v242 + 0.3
                    local v267, v268 = v245:GetBoundingBox()
                    if (v267.Position - v_u_22.CFrame.Position).Magnitude < 140 then
                        local v269 = math.random() * 2 * 3.141592653589793
                        local v270 = math.cos(v269)
                        local v271 = math.sin(v269)
                        local v272 = v267:VectorToWorldSpace((Vector3.new(v270, 0, v271)))
                        local v273 = v267.Position
                        local v274 = v268.X
                        local v275 = v268.Z
                        local v276 = v273 + v272 * (math.max(v274, v275) * 0.45) + Vector3.new(0, 1, 0) * ((math.random() - 0.7) * v268.Y * 0.5)
                        v_u_14.Play(v266, CFrame.lookAt(v276, v276 + v272 + Vector3.new(0, 0.4, 0)))
                    end
                end
                v246.LastHp = v253
                if v246.Bubbles and v253 < 6 then
                    for _, v277 in v246.Bubbles do
                        v277:SetEnabled(false)
                    end
                    v246.Bubbles = nil
                end
            end
            if not v246.Beacon then
                continue
            end
            if v243 ~= v246.FlashOn then
                v246.FlashOn = v243
                local v278 = v246.Beacon
                local v279
                if v243 then
                    v279 = Color3.fromRGB(255, 70, 60)
                else
                    v279 = Color3.fromRGB(110, 20, 20)
                end
                v278.Color = v279
                local v280 = v246.Beacon
                local v281
                if v243 then
                    v281 = Enum.Material.Neon
                else
                    v281 = Enum.Material.SmoothPlastic
                end
                v280.Material = v281
                if v246.Light then
                    v246.Light.Brightness = v243 and 3 or 0
                end
            end
            if not v244 or (v246.Beacon.Position - v_u_22.CFrame.Position).Magnitude >= 90 then
                continue
            end
            v_u_18.Play("UI.LowAmmo", v246.Beacon.Position, 0.6, 1.4)
        end
    end
end
function v20.Init() -- name: Init
    -- upvalues: (ref) v_u_29, (copy) v_u_21, (copy) v_u_8, (copy) v_u_82, (ref) v_u_31, (copy) v_u_60, (copy) v_u_10, (copy) v_u_18, (copy) v_u_28, (copy) v_u_16, (copy) v_u_227, (copy) v_u_14, (copy) v_u_198, (copy) v_u_12, (copy) v_u_13, (copy) v_u_3, (copy) v_u_173, (copy) v_u_149, (copy) v_u_282, (copy) v_u_240, (copy) v_u_209
    v_u_29 = v_u_21:WaitForChild("PlayerGui"):WaitForChild("BuildBar")
    local v283 = v_u_8:WaitForChild("UIService"):FindFirstChild("StrokeThickness")
    if v283 then
        require(v283).Apply(v_u_29)
    end
    v_u_82()
    v_u_29.Enabled = false
    v_u_21:GetAttributeChangedSignal("BuildPoints"):Connect(function()
        -- upvalues: (ref) v_u_31, (ref) v_u_60
        if v_u_31 then
            v_u_60()
        end
    end)
    v_u_10.Result.OnClientEvent:Connect(function(p284)
        -- upvalues: (ref) v_u_18, (ref) v_u_28, (ref) v_u_16
        if p284 == 0 then
            v_u_18.Play("GL.Close", nil, 0.8, 0.8)
        else
            local v285 = v_u_28[p284] or "Can\'t build there"
            v_u_16.Error(v285)
            v_u_18.Play("Menu.Deny")
        end
    end)
    v_u_10.TurretShot.OnClientEvent:Connect(v_u_227)
    v_u_10.Built.OnClientEvent:Connect(function(_, p286)
        -- upvalues: (ref) v_u_14
        v_u_14.Play("BuildPlace", CFrame.lookAt(p286, p286 + Vector3.new(0, 1, 0)))
    end)
    v_u_10.Broke.OnClientEvent:Connect(function(_, p287)
        -- upvalues: (ref) v_u_14, (ref) v_u_18
        v_u_14.Play("BuildBreak", CFrame.lookAt(p287 + Vector3.new(0, 0.5, 0), p287 + Vector3.new(0, 1.5, 0)))
        v_u_18.Play("Ball.Crash", p287, 0.7, 1.3)
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_198
        local v288 = workspace:WaitForChild("Structures")
        v288.ChildAdded:Connect(v_u_198)
        for _, v289 in v288:GetChildren() do
            v_u_198(v289)
        end
    end)
    v_u_12.Init()
    v_u_13.Init()
    v_u_3.RenderStepped:Connect(function(p290)
        -- upvalues: (ref) v_u_31, (ref) v_u_173, (ref) v_u_149, (ref) v_u_282, (ref) v_u_240
        if v_u_31 then
            v_u_173(p290)
            v_u_149()
        end
        v_u_282()
        v_u_240(p290)
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_209
        workspace:WaitForChild("Structures").ChildAdded:Connect(function(p291)
            -- upvalues: (ref) v_u_209
            if p291:IsA("Model") and p291:GetAttribute("Id") == "Turret" then
                task.wait()
                v_u_209(p291)
            end
        end)
    end)
end
return v20
