local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = require(v_u_2:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_7 = require(v_u_2:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("ArsenalController"))
local v_u_8 = require(v_u_2:WaitForChild("Services"):WaitForChild("ShopService"):WaitForChild("WeaponCatalog"))
local v_u_9 = require(v_u_2:WaitForChild("Services"):WaitForChild("NecroService"):WaitForChild("NecroConfig"))
local v10 = v_u_2:WaitForChild("Services"):WaitForChild("SettingsService")
local v_u_11 = require(v10:WaitForChild("TouchLayoutDefs"))
local v_u_12 = require(v10:WaitForChild("ClientTouchLayouts"))
local v_u_13 = require(v10:WaitForChild("ClientSettings"))
local v_u_14 = require(script.Parent:WaitForChild("SafeArea"))
local v_u_15 = require(v10:WaitForChild("LookSensitivity"))
local v_u_16 = require(v_u_2:WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("ShoulderCamera"))
local v_u_17 = {
    ["Fire"] = "rbxassetid://95036059594620",
    ["Aim"] = "rbxassetid://105193668931890",
    ["Reload"] = "rbxassetid://136226978750044",
    ["Sprint"] = "rbxassetid://131875466920274",
    ["Jump"] = "rbxassetid://74722412528511",
    ["PackUp"] = "rbxassetid://105848184436021",
    ["SwapRound"] = "rbxassetid://108899178940990",
    ["Rotate"] = "rbxassetid://80659397865263",
    ["Place"] = "rbxassetid://86747297831599",
    ["SetUp"] = "rbxassetid://71403560067865",
    ["ShellHE"] = "rbxassetid://84393988390165",
    ["ShellFlechette"] = "rbxassetid://95711090370876",
    ["CameraLocked"] = "rbxassetid://84246478796742",
    ["CameraUnlocked"] = "rbxassetid://139422176037459",
    ["View"] = "rbxassetid://139422176037459"
}
local v_u_18 = Color3.fromRGB(22, 15, 28)
local v_u_19 = Color3.fromRGB(214, 196, 255)
local v_u_20 = Color3.fromRGB(200, 242, 90)
local v_u_21 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_22 = v1.LocalPlayer
local v_u_23 = {
    ["Icons"] = v_u_17
}
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = {}
local v_u_27 = {
    ["View"] = UDim2.fromScale(0, -0.075),
    ["Sprint"] = UDim2.fromScale(0, -0.03),
    ["Gadget"] = UDim2.fromScale(0, 0.03)
}
local v_u_28 = {
    ["Fire"] = "Fire",
    ["Aim"] = "Aim",
    ["Reload"] = "Reload",
    ["Sprint"] = "Sprint",
    ["Jump"] = "Jump",
    ["Gadget"] = "Gadget",
    ["View"] = "Lock zoom"
}
local v_u_29 = {
    ["HealPistol"] = "Heal ally",
    ["StickyPistol"] = "Detonate",
    ["ReaperScythe"] = "Throw",
    ["PowerBow"] = "Let down"
}
function v_u_23.DefaultSpot(p30) -- name: DefaultSpot
    -- upvalues: (copy) v_u_26, (ref) v_u_24, (ref) v_u_25, (copy) v_u_14
    local v31 = v_u_26[p30]
    local v32 = v_u_25
    local v33, v34, v35
    if v_u_24 == nil or v32 == nil then
        v33 = nil
        v34 = nil
        v35 = nil
    else
        local v36
        v36, v35 = v_u_14.Screen()
        if v35.X < 1 or v35.Y < 1 then
            v33 = nil
            v34 = nil
            v35 = nil
        else
            local v37
            v37, v34 = v_u_14.Box(v32)
            v33 = v37 - v36
        end
    end
    if v31 == nil or (v33 == nil or (v34 == nil or v35 == nil)) then
        return nil
    end
    local v38 = {
        ["X"] = (v33.X + v31.Position.X.Scale * v34.X) / v35.X,
        ["Y"] = (v33.Y + v31.Position.Y.Scale * v34.Y) / v35.Y
    }
    local v39 = v31.Size.Y.Scale
    local v40 = v_u_26.Aim
    v38.S = v39 / (not v40 and 0.36 or v40.Size.Y.Scale)
    return v38
end
function v_u_23.BaseHeight(_) -- name: BaseHeight
    -- upvalues: (ref) v_u_24, (ref) v_u_25, (copy) v_u_14, (copy) v_u_26
    local v41 = v_u_25
    local v42, v43
    if v_u_24 == nil or v41 == nil then
        v42 = nil
        v43 = nil
    else
        local v44
        v44, v43 = v_u_14.Screen()
        if v43.X < 1 or v43.Y < 1 then
            v42 = nil
            v43 = nil
        else
            local v45
            v45, v42 = v_u_14.Box(v41)
            local _ = v45 - v44
        end
    end
    if v42 == nil or v43 == nil then
        return 0.15
    end
    local v46 = v_u_26.Aim
    return (not v46 and 0.36 or v46.Size.Y.Scale) * v42.Y / v43.Y
end
function v_u_23.Button(p47) -- name: Button
    -- upvalues: (ref) v_u_25
    local v48 = v_u_25
    if v48 then
        return v48:FindFirstChild(p47)
    else
        return nil
    end
end
local function v_u_55(p49) -- name: buildLabels
    -- upvalues: (copy) v_u_28, (copy) v_u_13, (copy) v_u_18
    for v50, v51 in v_u_28 do
        local v52 = p49:FindFirstChild(v50)
        if v52 == nil or v52:FindFirstChild("ActionLabel") then
            continue
        end
        local v53 = Instance.new("TextLabel")
        v53.Name = "ActionLabel"
        v53.BackgroundTransparency = 1
        v53.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)
        v53.TextColor3 = Color3.new(1, 1, 1)
        v53.Text = v51
        v53.AnchorPoint = Vector2.new(0.5, 0)
        v53.Position = UDim2.fromScale(0.5, 1)
        v53.Visible = v_u_13.TouchLabels()
        local v54 = Instance.new("UIStroke")
        v54.Color = v_u_18
        v54.Thickness = 1.5
        v54.Transparency = 0.2
        v54.Parent = v53
        v53.Parent = v52
    end
end
function v_u_23.PlaceLabel(p56, p57, p58) -- name: PlaceLabel
    local v59 = p56:FindFirstChild("ActionLabel")
    if v59 ~= nil then
        local v60 = p58 * 0.031 + 0.5
        local v61 = math.floor(v60)
        local v62 = math.clamp(v61, 11, 24)
        v59.TextSize = v62
        v59.Size = UDim2.fromOffset(v62 * 8, v62)
        local v63 = p58 < p57 + v62 + 2
        v59.AnchorPoint = Vector2.new(0.5, v63 and 1 or 0)
        local v64
        if v63 then
            v64 = UDim2.new(0.5, 0, 0, -1)
        else
            v64 = UDim2.new(0.5, 0, 1, 1)
        end
        v59.Position = v64
    end
end
local function v_u_86() -- name: applyLayout
    -- upvalues: (ref) v_u_25, (ref) v_u_24, (copy) v_u_14, (copy) v_u_12, (copy) v_u_26, (copy) v_u_23
    local v65 = v_u_25
    local v66 = v_u_25
    local v67, v68, v69
    if v_u_24 == nil or v66 == nil then
        v67 = nil
        v68 = nil
        v69 = nil
    else
        local v70
        v70, v69 = v_u_14.Screen()
        if v69.X < 1 or v69.Y < 1 then
            v67 = nil
            v68 = nil
            v69 = nil
        else
            local v71
            v71, v68 = v_u_14.Box(v66)
            v67 = v71 - v70
        end
    end
    if v65 ~= nil and (v67 ~= nil and (v68 ~= nil and v69 ~= nil)) then
        local v72 = v_u_12.Current()
        for v73, v74 in v_u_26 do
            local v75 = v65:FindFirstChild(v73)
            if v75 == nil then
                continue
            end
            local v76 = v72[v73]
            if v76 then
                local v77 = v_u_14.Screen()
                local v78 = v_u_26.Aim
                local v79 = (not v78 and 0.36 or v78.Size.Y.Scale) * v76.S * v68.Y
                local v80 = Vector2.new(v76.X * v69.X, v76.Y * v69.Y)
                local v81 = v80 + v_u_14.Fit(v77 + v80 - Vector2.new(v79, v79) / 2, Vector2.new(v79, v79))
                v75.Position = UDim2.fromScale((v81.X - v67.X) / v68.X, (v81.Y - v67.Y) / v68.Y)
                local v82 = UDim2.new
                local v83 = v74.Size.X.Scale
                local v84 = v74.Size.X.Offset
                local v85 = v_u_26.Aim
                v75.Size = v82(v83, v84, (not v85 and 0.36 or v85.Size.Y.Scale) * v76.S, v74.Size.Y.Offset)
            else
                v75.Position = v74.Position
                v75.Size = v74.Size
            end
            v_u_23.PlaceLabel(v75, v67.Y + (v75.Position.Y.Scale + v75.Size.Y.Scale / 2) * v68.Y, v69.Y)
        end
    end
end
local v_u_87 = {}
v_u_5.InputBegan:Connect(function(p88)
    -- upvalues: (copy) v_u_87
    if p88.UserInputType == Enum.UserInputType.Touch then
        v_u_87[p88] = os.clock()
    end
end)
v_u_5.InputEnded:Connect(function(p89)
    -- upvalues: (copy) v_u_87
    v_u_87[p89] = nil
end)
local function v_u_99(p90) -- name: turnsView
    -- upvalues: (copy) v_u_87, (copy) v_u_5, (copy) v_u_15
    local v_u_91 = {}
    p90.InputBegan:Connect(function(p92)
        -- upvalues: (ref) v_u_87, (copy) v_u_91
        if p92.UserInputType == Enum.UserInputType.Touch then
            local v93 = v_u_87[p92]
            local v94
            if v93 == nil then
                v94 = false
            else
                v94 = os.clock() - v93 > 0.01
            end
            if not v94 then
                v_u_91[p92] = {
                    ["Last"] = nil,
                    ["Turning"] = false,
                    ["Last"] = Vector2.new(p92.Position.X, p92.Position.Y)
                }
            end
        end
    end)
    v_u_5.InputChanged:Connect(function(p95)
        -- upvalues: (copy) v_u_91, (ref) v_u_15
        local v96 = v_u_91[p95]
        if v96 ~= nil then
            local v97 = Vector2.new(p95.Position.X, p95.Position.Y)
            if v96.Turning then
                v_u_15.Turn(v97 - v96.Last)
            elseif (v97 - v96.Last).Magnitude < 6 then
                return
            end
            v96.Turning = true
            v96.Last = v97
        end
    end)
    v_u_5.InputEnded:Connect(function(p98)
        -- upvalues: (copy) v_u_91
        v_u_91[p98] = nil
    end)
end
local function v_u_117(p100, p_u_101, p_u_102) -- name: onHold
    -- upvalues: (copy) v_u_87, (copy) v_u_4, (copy) v_u_21, (copy) v_u_5
    local v_u_103 = p100:FindFirstChildOfClass("UIScale")
    local v_u_104 = {}
    p100.InputBegan:Connect(function(p105)
        -- upvalues: (ref) v_u_87, (copy) v_u_104, (copy) v_u_103, (ref) v_u_4, (ref) v_u_21, (copy) p_u_101
        local v106 = p105.UserInputType
        if v106 == Enum.UserInputType.Touch or v106 == Enum.UserInputType.MouseButton1 then
            local v107 = v_u_87[p105]
            local v108
            if v107 == nil then
                v108 = false
            else
                v108 = os.clock() - v107 > 0.01
            end
            if not v108 then
                local v109 = 0
                for _ in v_u_104 do
                    v109 = v109 + 1
                end
                local v110 = v109 == 0
                v_u_104[p105] = true
                if v110 then
                    if v_u_103 then
                        v_u_4:Create(v_u_103, v_u_21, {
                            ["Scale"] = 0.92
                        }):Play()
                    end
                    p_u_101()
                end
                return
            end
        end
    end)
    local function v_u_114(p111, p112) -- name: letGo
        -- upvalues: (copy) v_u_104, (copy) v_u_103, (ref) v_u_4, (ref) v_u_21, (copy) p_u_102
        if v_u_104[p111] ~= nil then
            v_u_104[p111] = nil
            local v113 = 0
            for _ in v_u_104 do
                v113 = v113 + 1
            end
            if v113 == 0 then
                if v_u_103 then
                    v_u_4:Create(v_u_103, v_u_21, {
                        ["Scale"] = 1
                    }):Play()
                end
                if p_u_102 then
                    p_u_102(p112)
                end
            end
        end
    end
    v_u_5.InputEnded:Connect(function(p115)
        -- upvalues: (copy) v_u_114
        v_u_114(p115, false)
    end)
    return function()
        -- upvalues: (copy) v_u_104, (copy) v_u_114
        for v116 in table.clone(v_u_104) do
            v_u_114(v116, true)
        end
    end
end
local function v_u_131() -- name: hideRobloxJump
    -- upvalues: (copy) v_u_22
    local v118 = v_u_22:WaitForChild("PlayerGui")
    local v_u_119 = {}
    local function v_u_123(p_u_120) -- name: watch
        -- upvalues: (copy) v_u_119, (ref) v_u_22
        if p_u_120:IsA("GuiObject") then
            local v121 = v_u_119
            table.insert(v121, p_u_120)
            p_u_120.Visible = v_u_22:GetAttribute("Ghost") == true
            p_u_120:GetPropertyChangedSignal("Visible"):Connect(function()
                -- upvalues: (copy) p_u_120, (ref) v_u_22
                if p_u_120.Visible and v_u_22:GetAttribute("Ghost") ~= true then
                    p_u_120.Visible = false
                end
            end)
            p_u_120.Destroying:Connect(function()
                -- upvalues: (ref) v_u_119, (copy) p_u_120
                local v122 = table.find(v_u_119, p_u_120)
                if v122 then
                    table.remove(v_u_119, v122)
                end
            end)
        end
    end
    v_u_22:GetAttributeChangedSignal("Ghost"):Connect(function()
        -- upvalues: (copy) v_u_119, (ref) v_u_22
        for _, v124 in v_u_119 do
            v124.Visible = v_u_22:GetAttribute("Ghost") == true
        end
    end)
    local function v_u_128(p125) -- name: scan
        -- upvalues: (copy) v_u_123
        for _, v126 in p125:GetDescendants() do
            if v126.Name ~= "JumpButton" then
                continue
            end
            v_u_123(v126)
        end
        p125.DescendantAdded:Connect(function(p127)
            -- upvalues: (ref) v_u_123
            if p127.Name == "JumpButton" then
                v_u_123(p127)
            end
        end)
    end
    local v129 = v118:FindFirstChild("TouchGui")
    if v129 then
        v_u_128(v129)
    end
    v118.ChildAdded:Connect(function(p130)
        -- upvalues: (copy) v_u_128
        if p130.Name == "TouchGui" then
            v_u_128(p130)
        end
    end)
end
function v_u_23.Init(p132, p_u_133) -- name: Init
    -- upvalues: (ref) v_u_24, (ref) v_u_25, (copy) v_u_11, (copy) v_u_26, (copy) v_u_27, (copy) v_u_55, (copy) v_u_13, (copy) v_u_28, (copy) v_u_12, (copy) v_u_86, (copy) v_u_14, (copy) v_u_2, (copy) v_u_131, (copy) v_u_16, (copy) v_u_117, (copy) v_u_3, (copy) v_u_99, (copy) v_u_22, (copy) v_u_20, (copy) v_u_18, (copy) v_u_19, (copy) v_u_8, (copy) v_u_5, (copy) v_u_6, (copy) v_u_17, (copy) v_u_29, (copy) v_u_9, (copy) v_u_7
    local v_u_134 = p132:WaitForChild("Touch")
    local v_u_135 = v_u_134:WaitForChild("Fire")
    local v_u_136 = v_u_134:WaitForChild("Aim")
    local v_u_137 = v_u_134:WaitForChild("Reload")
    local v_u_138 = v_u_134:WaitForChild("Sprint")
    local v_u_139 = v_u_134:WaitForChild("Jump")
    local v_u_140 = v_u_137:WaitForChild("Badge")
    local v_u_141 = v_u_134:FindFirstChild("View")
    v_u_24 = p132
    v_u_25 = v_u_134
    for _, v142 in v_u_11.Buttons do
        local v143 = v_u_134:FindFirstChild(v142)
        if not v143 then
            continue
        end
        v_u_26[v142] = {
            ["Position"] = v143.Position + (v_u_27[v142] or UDim2.new()),
            ["Size"] = v143.Size
        }
    end
    v_u_55(v_u_134)
    v_u_13.Changed:Connect(function(p144)
        -- upvalues: (ref) v_u_28, (copy) v_u_134, (ref) v_u_13
        if p144 == "TouchLabels" then
            for v145 in v_u_28 do
                local v146 = v_u_134:FindFirstChild(v145)
                if v146 then
                    v146 = v146:FindFirstChild("ActionLabel")
                end
                if not v146 then
                    continue
                end
                v146.Visible = v_u_13.TouchLabels()
            end
        end
    end)
    v_u_12.Changed:Connect(v_u_86)
    p132:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_86)
    v_u_134:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_86)
    v_u_134:GetPropertyChangedSignal("AbsolutePosition"):Connect(v_u_86)
    v_u_14.Changed:Connect(v_u_86)
    v_u_86()
    local v147 = Instance.new("InputBinding")
    v147.Name = "TouchReloadButton"
    v147.UIButton = v_u_137
    v147.Parent = v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay"):WaitForChild("Reload")
    local v_u_148 = v_u_134:FindFirstChild("Gadget")
    local v_u_149
    if v_u_148 then
        local v150 = Instance.new("InputBinding")
        v150.Name = "TouchGadgetButton"
        v150.UIButton = v_u_148
        local v151 = v_u_2:WaitForChild("Inputs"):WaitForChild("Gameplay"):FindFirstChild("Gadget")
        if v151 then
            v150.Parent = v151
        end
        local v152 = v_u_148:FindFirstChild("Cooldown")
        if v152 then
            v_u_149 = v152:FindFirstChild("Fill")
        else
            v_u_149 = nil
        end
    else
        v_u_149 = nil
    end
    v_u_131()
    local v_u_153 = nil
    local v_u_154 = ""
    local v_u_155 = false
    local v_u_156 = false
    local v_u_157 = false
    local v_u_158 = false
    local v_u_159 = nil
    local v_u_160 = false
    local v_u_161 = false
    local v_u_163 = v_u_117(v_u_135, function()
        -- upvalues: (ref) v_u_161, (ref) v_u_160, (ref) v_u_16, (copy) p_u_133, (ref) v_u_159, (ref) v_u_156, (ref) v_u_13
        v_u_161 = v_u_160
        if v_u_160 then
            if v_u_160 then
                v_u_160 = false
                v_u_16.SetFiring(false)
                p_u_133.Release(false)
                v_u_159()
            end
        else
            if v_u_156 then
                v_u_156 = false
                p_u_133.SetSprintHeld(false)
                v_u_159()
            end
            v_u_16.SetFiring(true)
            p_u_133.Press()
            if v_u_13.FireToggle() and (p_u_133.FireLatches() and p_u_133.IsHolding()) then
                v_u_160 = true
                v_u_159()
            end
            return
        end
    end, function(p162)
        -- upvalues: (ref) v_u_161, (ref) v_u_160, (ref) v_u_16, (copy) p_u_133, (ref) v_u_159
        if v_u_161 then
            v_u_161 = false
            return
        elseif not v_u_160 or p162 then
            if v_u_160 then
                v_u_160 = false
                v_u_16.SetFiring(false)
                p_u_133.Release(p162)
                v_u_159()
            end
            v_u_16.SetFiring(false)
            p_u_133.Release(p162)
        end
    end)
    v_u_3.Heartbeat:Connect(function()
        -- upvalues: (ref) v_u_160, (copy) p_u_133, (ref) v_u_16, (ref) v_u_159
        if v_u_160 and not p_u_133.IsHolding() then
            v_u_160 = false
            v_u_16.SetFiring(false)
            v_u_159()
        end
    end)
    v_u_13.Changed:Connect(function(p164)
        -- upvalues: (ref) v_u_160, (ref) v_u_16, (copy) p_u_133, (ref) v_u_159
        if p164 == "FireToggle" then
            if not v_u_160 then
                return
            end
            v_u_160 = false
            v_u_16.SetFiring(false)
            p_u_133.Release(true)
            v_u_159()
        end
    end)
    v_u_117(v_u_136, function()
        -- upvalues: (ref) v_u_153, (ref) v_u_156, (copy) p_u_133, (ref) v_u_159, (ref) v_u_155
        if v_u_153 == nil then
            return
        else
            if v_u_156 then
                v_u_156 = false
                p_u_133.SetSprintHeld(false)
                v_u_159()
            end
            if p_u_133.HasAltUse() then
                p_u_133.AltUse()
                return
            elseif v_u_155 or p_u_133.CanAim() then
                local v165 = not v_u_155
                v_u_155 = v165
                p_u_133.SetAimHeld(v165)
            end
        end
    end)
    v_u_117(v_u_138, function() -- name: toggleSprint
        -- upvalues: (ref) v_u_156, (ref) v_u_160, (ref) v_u_16, (copy) p_u_133, (ref) v_u_159, (ref) v_u_155
        local v166 = not v_u_156
        if v166 and v_u_160 then
            v_u_160 = false
            v_u_16.SetFiring(false)
            p_u_133.Release(true)
            v_u_159()
        end
        if v166 and v_u_155 then
            v_u_155 = false
            p_u_133.SetAimHeld(false)
        end
        v_u_156 = v166
        p_u_133.SetSprintHeld(v166)
        v_u_159()
    end)
    if v_u_141 then
        v_u_117(v_u_141, function()
            -- upvalues: (ref) v_u_16, (ref) v_u_159
            v_u_16.SetZoomLocked(not v_u_16.IsZoomLocked())
            v_u_159()
            v_u_16.IsZoomLocked()
        end)
    end
    local v_u_167 = 0
    local v_u_168 = v_u_117(v_u_139, function()
        -- upvalues: (ref) v_u_158, (ref) v_u_167
        v_u_158 = true
        v_u_167 = os.clock() + 0.15
    end, function()
        -- upvalues: (ref) v_u_158
        v_u_158 = false
    end)
    v_u_99(v_u_135)
    v_u_99(v_u_139)
    if v_u_148 then
        v_u_99(v_u_148)
    end
    v_u_3:BindToRenderStep("TouchJump", Enum.RenderPriority.Input.Value + 1, function()
        -- upvalues: (ref) v_u_158, (ref) v_u_167, (ref) v_u_22
        if v_u_158 or os.clock() < v_u_167 then
            local v169 = v_u_22.Character
            if v169 then
                v169 = v169:FindFirstChildOfClass("Humanoid")
            end
            if v169 then
                v169.Jump = true
            end
        end
    end)
    local function v_u_177(p170, p171, p172) -- name: paint
        -- upvalues: (ref) v_u_20, (ref) v_u_18, (ref) v_u_19
        local v173 = p170:FindFirstChildOfClass("UIStroke")
        local v174
        if p171 then
            v174 = v_u_20
        else
            v174 = v_u_18
        end
        p170.BackgroundColor3 = v174
        p170.BackgroundTransparency = p171 and 0.45 or (p172 and 0.6 or 0.38)
        if v173 then
            local v175
            if p171 then
                v175 = v_u_20
            else
                v175 = v_u_19
            end
            v173.Color = v175
            v173.Transparency = p171 and 0.1 or (p172 and 0.88 or 0.78)
        end
        p170:WaitForChild("Icon").ImageTransparency = p172 and 0.6 or 0
        local v176 = p170:FindFirstChild("ActionLabel")
        if v176 then
            v176.TextTransparency = p172 and 0.5 or 0
        end
    end
    local function v_u_182() -- name: gadgetItem
        -- upvalues: (ref) v_u_22, (ref) v_u_8
        local v178 = v_u_22:GetAttribute("Loadout_Gadget")
        for _, v179 in { v_u_22:FindFirstChildOfClass("Backpack"), v_u_22.Character } do
            for _, v180 in v179:GetChildren() do
                if not v180:IsA("Tool") or v180:GetAttribute("LoadoutSlot") ~= "Gadget" then
                    continue
                end
                v178 = v180.Name
            end
        end
        local v181
        if type(v178) == "string" then
            v181 = v_u_8.ById[v178]
        else
            v181 = nil
        end
        if v181 and v181.Kind == "Item" then
            return v181.Id
        else
            return nil
        end
    end
    v_u_159 = function() -- name: refresh
        -- upvalues: (ref) v_u_22, (copy) v_u_134, (ref) v_u_5, (ref) v_u_157, (copy) v_u_163, (ref) v_u_160, (ref) v_u_16, (copy) p_u_133, (ref) v_u_159, (copy) v_u_168, (ref) v_u_153, (copy) v_u_135, (copy) v_u_136, (copy) v_u_137, (ref) v_u_6, (ref) v_u_154, (ref) v_u_17, (ref) v_u_8, (ref) v_u_29, (ref) v_u_9, (ref) v_u_7, (copy) v_u_140, (copy) v_u_177, (ref) v_u_155, (copy) v_u_138, (ref) v_u_156, (ref) v_u_20, (ref) v_u_18, (ref) v_u_19, (copy) v_u_139, (copy) v_u_141, (copy) v_u_148, (copy) v_u_182
        local v183 = v_u_22.Character
        if v183 then
            v183 = v183:FindFirstChildOfClass("Humanoid")
        end
        local v184
        if v183 == nil then
            v184 = false
        else
            v184 = v183.Health > 0
        end
        local v185 = v_u_134
        local v186 = v_u_5.PreferredInput == Enum.PreferredInput.Touch
        if v186 then
            if v184 then
                v184 = not v_u_157
            end
        else
            v184 = v186
        end
        v185.Visible = v184
        if v_u_134.Visible then
            local v187 = v_u_153 ~= nil
            if not v187 then
                v_u_163()
                if v_u_160 then
                    v_u_160 = false
                    v_u_16.SetFiring(false)
                    p_u_133.Release(true)
                    v_u_159()
                end
            end
            local v188 = v_u_136
            local v189 = v_u_137
            v_u_135.Visible = v187
            v188.Visible = v187
            v189.Visible = v187
            local v190 = p_u_133.IsSprinting()
            local v191
            if v_u_153 == nil then
                v191 = false
            else
                v191 = v_u_153:GetAttribute("Deployed") == true
            end
            local v192 = v_u_6.Guns[v_u_154]
            local v193 = v_u_6.Arsenal[v_u_154]
            local v194 = v_u_154 == "Blueprint" and true or v_u_154 == "BuildingPlans"
            local v195 = v_u_135:WaitForChild("Icon")
            local v196
            if v194 then
                v196 = v_u_17.Place
            elseif v_u_154 == "M2Browning" and not v191 then
                v196 = v_u_17.SetUp
            else
                v196 = v_u_17.Fire
            end
            v195.Image = v196
            local v197 = v_u_135
            local v198 = v194 and "Place" or (v_u_154 == "M2Browning" and not v191 and "Set up" or (v_u_154 == "HealPistol" and "Heal self" or (v_u_8.ById[v_u_154] and v_u_8.ById[v_u_154].Kind == "Item" and "Use" or (v193 and v193.MaxAmmo <= 0 and "Attack" or "Fire"))))
            local v199 = v197:FindFirstChild("ActionLabel")
            if v199 then
                v199.Text = v198
            end
            local v200 = v_u_136
            local v201
            if p_u_133.HasAltUse() then
                v201 = v_u_29[v_u_154] or "Special"
            else
                v201 = v_u_154 == "RiotShield" and "Block" or "Aim"
            end
            local v202 = v200:FindFirstChild("ActionLabel")
            if v202 then
                v202.Text = v201
            end
            local v203 = v_u_17.Reload
            local v204 = false
            local v205 = nil
            local v206 = "Reload"
            if v194 then
                v203 = v_u_17.Rotate
                v206 = "Rotate"
            elseif v_u_154 == "NecroStaff" then
                v206 = "Next summon"
                local v207 = v_u_9.Kinds
                local v208 = v_u_22:GetAttribute("NecroKind")
                local v209 = v207[((typeof(v208) ~= "number" or not v207[v208]) and 1 or v208) % #v207 + 1]
                v203 = v_u_17.Rotate
                if v209 and v209.Image then
                    v205 = v209.Image
                else
                    v205 = nil
                end
            elseif v192 and v192.InfiniteAmmo then
                if v191 then
                    v203 = v_u_17.PackUp
                    v206 = "Pack up"
                else
                    v204 = true
                end
            elseif v_u_154 == "" or v_u_6.CanReload(v_u_154) then
                if v_u_154 == "RecoillessRifle" then
                    local v210, _, v211 = v_u_7.Get(v_u_154)
                    if v210 >= 1 then
                        v203 = v_u_17.SwapRound
                        v206 = "Swap round"
                        if v211 == 1 then
                            v205 = v_u_17.ShellFlechette
                        else
                            v205 = v_u_17.ShellHE
                        end
                    end
                end
            else
                v204 = true
            end
            v_u_137:WaitForChild("Icon").Image = v203
            local v212 = v_u_137:FindFirstChild("ActionLabel")
            if v212 then
                v212.Text = v206
            end
            v_u_140.Visible = v205 ~= nil
            if v205 then
                v_u_140:WaitForChild("Icon").Image = v205
            end
            v_u_177(v_u_135, v_u_160, v190)
            local v213 = v_u_177
            local v214 = v_u_136
            local v215 = v_u_155
            if v215 then
                v215 = not v190
            end
            v213(v214, v215, v190 or not p_u_133.CanAim())
            v_u_177(v_u_137, false, v204 or v190)
            local v216 = v_u_138
            local v217 = v_u_156
            local v218 = v216:FindFirstChildOfClass("UIStroke")
            local v219
            if v217 then
                v219 = v_u_20
            else
                v219 = v_u_18
            end
            v216.BackgroundColor3 = v219
            v216.BackgroundTransparency = v217 and 0.45 or 0.38
            if v218 then
                local v220
                if v217 then
                    v220 = v_u_20
                else
                    v220 = v_u_19
                end
                v218.Color = v220
                v218.Transparency = v217 and 0.1 or 0.78
            end
            v216:WaitForChild("Icon").ImageTransparency = 0
            local v221 = v216:FindFirstChild("ActionLabel")
            if v221 then
                v221.TextTransparency = 0
            end
            v_u_177(v_u_139, false, v191)
            if v_u_141 then
                local v222 = v_u_16.IsZoomLocked()
                local v223 = v_u_141:WaitForChild("Icon")
                local v224
                if v222 then
                    v224 = v_u_17.CameraLocked
                else
                    v224 = v_u_17.CameraUnlocked
                end
                v223.Image = v224
                local v225 = v_u_141
                local v226 = v225:FindFirstChildOfClass("UIStroke")
                local v227
                if v222 then
                    v227 = v_u_20
                else
                    v227 = v_u_18
                end
                v225.BackgroundColor3 = v227
                v225.BackgroundTransparency = v222 and 0.45 or 0.38
                if v226 then
                    local v228
                    if v222 then
                        v228 = v_u_20
                    else
                        v228 = v_u_19
                    end
                    v226.Color = v228
                    v226.Transparency = v222 and 0.1 or 0.78
                end
                v225:WaitForChild("Icon").ImageTransparency = 0
                local v229 = v225:FindFirstChild("ActionLabel")
                if v229 then
                    v229.TextTransparency = 0
                end
                local v230 = v222 and "Unlock zoom" or "Lock zoom"
                local v231 = v_u_141:FindFirstChild("ActionLabel")
                if v231 then
                    v231.Text = v230
                end
            end
            if v_u_148 then
                local v232 = v_u_182()
                v_u_148.Visible = v232 ~= nil
                if v232 then
                    local v233 = v_u_8.Images[v232]
                    v_u_148:WaitForChild("Icon").Image = not v233 and "" or v233.Hotbar
                    v_u_177(v_u_148, false, v190)
                end
            end
        else
            v_u_163()
            if v_u_160 then
                v_u_160 = false
                v_u_16.SetFiring(false)
                p_u_133.Release(true)
                v_u_159()
            end
            v_u_168()
        end
    end
    if v_u_148 and v_u_149 then
        local v_u_234 = v_u_149.Parent
        local v_u_235 = -1
        v_u_3.RenderStepped:Connect(function()
            -- upvalues: (copy) v_u_148, (copy) v_u_182, (ref) v_u_6, (ref) v_u_7, (copy) v_u_234, (ref) v_u_235, (copy) v_u_149
            if v_u_148.Visible then
                local v236 = v_u_182()
                local v237
                if v236 then
                    v237 = v_u_6.Arsenal[v236]
                else
                    v237 = nil
                end
                local v238 = not (v236 and (v237 and v237.Recharge)) and 0 or v_u_7.RechargeLeft(v236)
                local v239
                if v236 == nil or v238 <= 0 then
                    v239 = false
                else
                    v239 = v_u_7.Get(v236) < 1
                end
                v_u_234.Visible = v239
                if v239 and (v237 and v237.Recharge) then
                    local v240 = (1 - v238 / v237.Recharge) * 200
                    local v241 = math.floor(v240) / 200
                    local v242 = math.clamp(v241, 0.001, 0.998)
                    if v242 == v_u_235 then
                        return
                    end
                    v_u_235 = v242
                    v_u_149.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(v242, 1),
                        NumberSequenceKeypoint.new(v242 + 0.001, 0),
                        NumberSequenceKeypoint.new(1, 0)
                    })
                end
            end
        end)
    end
    local v_u_243 = nil
    p_u_133.Equipped:Connect(function(p244, p245)
        -- upvalues: (ref) v_u_153, (ref) v_u_154, (ref) v_u_243, (ref) v_u_159
        v_u_153 = p244
        v_u_154 = p245.Id
        if v_u_243 then
            v_u_243:Disconnect()
        end
        v_u_243 = p244:GetAttributeChangedSignal("Deployed"):Connect(v_u_159)
        v_u_159()
    end)
    p_u_133.Unequipped:Connect(function()
        -- upvalues: (ref) v_u_153, (ref) v_u_154, (ref) v_u_243, (ref) v_u_155, (copy) p_u_133, (ref) v_u_159
        v_u_153 = nil
        v_u_154 = ""
        if v_u_243 then
            v_u_243:Disconnect()
            v_u_243 = nil
        end
        if v_u_155 then
            v_u_155 = false
            p_u_133.SetAimHeld(false)
        end
        p_u_133.Release()
        v_u_159()
    end)
    p_u_133.SprintCancelled:Connect(function()
        -- upvalues: (ref) v_u_156, (ref) v_u_159
        v_u_156 = false
        v_u_159()
    end)
    if v_u_3:IsStudio() then
        local v246 = Instance.new("BindableFunction")
        v246.Name = "TouchDebug"
        function v246.OnInvoke(p247)
            -- upvalues: (ref) v_u_156, (ref) v_u_160, (ref) v_u_16, (copy) p_u_133, (ref) v_u_159, (ref) v_u_155, (ref) v_u_13, (copy) v_u_135, (ref) v_u_20, (copy) v_u_141, (copy) v_u_138
            if p247 == "Sprint" then
                local v248 = not v_u_156
                if v248 and v_u_160 then
                    v_u_160 = false
                    v_u_16.SetFiring(false)
                    p_u_133.Release(true)
                    v_u_159()
                end
                if v248 and v_u_155 then
                    v_u_155 = false
                    p_u_133.SetAimHeld(false)
                end
                v_u_156 = v248
                p_u_133.SetSprintHeld(v248)
                v_u_159()
            elseif p247 == "Fire" then
                if v_u_156 then
                    v_u_156 = false
                    p_u_133.SetSprintHeld(false)
                    v_u_159()
                end
                p_u_133.Press()
                p_u_133.Release()
            else
                if p247 == "FireTap" then
                    if v_u_160 then
                        if v_u_160 then
                            v_u_160 = false
                            v_u_16.SetFiring(false)
                            p_u_133.Release(false)
                            v_u_159()
                        end
                    else
                        p_u_133.Press()
                        if v_u_13.FireToggle() and (p_u_133.FireLatches() and p_u_133.IsHolding()) then
                            v_u_160 = true
                            v_u_159()
                        else
                            p_u_133.Release()
                        end
                    end
                    return {
                        ["On"] = v_u_160,
                        ["Holding"] = p_u_133.IsHolding(),
                        ["Lit"] = v_u_135.BackgroundColor3 == v_u_20
                    }
                end
                if p247 == "FireState" then
                    return {
                        ["On"] = v_u_160,
                        ["Holding"] = p_u_133.IsHolding(),
                        ["Lit"] = v_u_135.BackgroundColor3 == v_u_20
                    }
                end
                if p247 == "Reload" then
                    p_u_133.ReloadPressed()
                elseif p247 == "Gadget" then
                    p_u_133.QuickUse()
                elseif p247 == "Lock" then
                    p_u_133.SetLocked(true)
                    p_u_133.SetLocked(false)
                else
                    if p247 == "View" then
                        v_u_16.SetZoomLocked(not v_u_16.IsZoomLocked())
                        v_u_159()
                        v_u_16.IsZoomLocked()
                        return v_u_16.Debug()
                    end
                    if p247 == "ViewState" then
                        local v249 = v_u_16.Debug()
                        local v250
                        if v_u_141 == nil then
                            v250 = false
                        else
                            v250 = v_u_141.BackgroundColor3 == v_u_20
                        end
                        v249.ViewLit = v250
                        local v251
                        if v_u_141 == nil then
                            v251 = false
                        else
                            v251 = v_u_141.Visible
                        end
                        v249.ViewVisible = v251
                        local v252
                        if v_u_141 then
                            v252 = v_u_141:WaitForChild("Icon").Image
                        else
                            v252 = nil
                        end
                        v249.ViewIcon = v252
                        return v249
                    end
                end
            end
            return {
                ["SprintOn"] = v_u_156,
                ["Sprinting"] = p_u_133.IsSprinting(),
                ["Lit"] = v_u_138.BackgroundColor3 == v_u_20
            }
        end
        v246.Parent = v_u_22
    end
    v_u_22:GetAttributeChangedSignal("Loadout_Gadget"):Connect(v_u_159)
    v_u_22:GetAttributeChangedSignal("NecroKind"):Connect(v_u_159)
    p_u_133.SprintChanged:Connect(v_u_159)
    p_u_133.AimChanged:Connect(v_u_159)
    v_u_7.Changed:Connect(function(p253)
        -- upvalues: (ref) v_u_154, (ref) v_u_159
        if p253 == v_u_154 then
            v_u_159()
        end
    end)
    v_u_5:GetPropertyChangedSignal("PreferredInput"):Connect(function()
        -- upvalues: (ref) v_u_5, (ref) v_u_155, (copy) p_u_133, (ref) v_u_156, (ref) v_u_159, (ref) v_u_158, (ref) v_u_16
        if v_u_5.PreferredInput ~= Enum.PreferredInput.Touch then
            if v_u_155 then
                v_u_155 = false
                p_u_133.SetAimHeld(false)
            end
            if v_u_156 then
                v_u_156 = false
                p_u_133.SetSprintHeld(false)
                v_u_159()
            end
            v_u_158 = false
            v_u_16.SetZoomLocked(false)
        end
        v_u_159()
    end)
    local function v256(p254) -- name: watchCharacter
        -- upvalues: (ref) v_u_155, (ref) v_u_156, (ref) v_u_158, (copy) p_u_133, (ref) v_u_159
        v_u_155 = false
        v_u_156 = false
        v_u_158 = false
        p_u_133.SetSprintHeld(false)
        p_u_133.SetAimHeld(false)
        local v255 = p254:WaitForChild("Humanoid", 5)
        if v255 then
            v255.HealthChanged:Connect(v_u_159)
            v255.Died:Connect(function()
                -- upvalues: (ref) v_u_156, (ref) v_u_155, (ref) v_u_158, (ref) p_u_133, (ref) v_u_159
                v_u_156 = false
                v_u_155 = false
                v_u_158 = false
                p_u_133.SetSprintHeld(false)
                p_u_133.SetAimHeld(false)
                v_u_159()
            end)
        end
        v_u_159()
    end
    v_u_22.CharacterAdded:Connect(v256)
    v_u_22.CharacterRemoving:Connect(function()
        -- upvalues: (ref) v_u_159
        task.defer(v_u_159)
    end)
    if v_u_22.Character then
        task.spawn(v256, v_u_22.Character)
    end
    v_u_159()
    return function(p257)
        -- upvalues: (ref) v_u_157, (ref) v_u_159
        v_u_157 = p257
        v_u_159()
    end
end
return v_u_23
