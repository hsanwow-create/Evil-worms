local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("UserInputService")
local v6 = v2:WaitForChild("Services")
local v7 = v6:WaitForChild("SettingsService")
local v_u_8 = require(v7:WaitForChild("TouchLayoutDefs"))
local v_u_9 = require(v7:WaitForChild("ClientTouchLayouts"))
local v_u_10 = require(v6:WaitForChild("ShopService"):WaitForChild("WeaponCatalog"))
local v_u_11 = require(v6:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_12 = require(script.Parent:WaitForChild("StrokeThickness"))
local v_u_13 = require(script.Parent:WaitForChild("TouchControls"))
local v_u_14 = require(script.Parent:WaitForChild("SafeArea"))
local v_u_15 = Color3.fromRGB(22, 15, 28)
local v_u_16 = Color3.fromRGB(214, 196, 255)
local v_u_17 = Color3.fromRGB(200, 242, 90)
local v_u_18 = Color3.fromRGB(58, 46, 68)
local v_u_19 = Color3.fromRGB(201, 191, 211)
local v_u_20 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_21 = {
    ["Fire"] = "Fire",
    ["Aim"] = "Aim",
    ["Reload"] = "Reload",
    ["Sprint"] = "Sprint",
    ["Jump"] = "Jump",
    ["Gadget"] = "Gadget",
    ["View"] = "Lock zoom"
}
local v_u_22 = v1.LocalPlayer
local v23 = {}
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = nil
local v_u_27 = nil
local v_u_28 = false
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = nil
local v_u_32 = nil
local v_u_33 = nil
local v_u_34 = nil
local v_u_35 = {}
local v_u_36 = false
local v_u_37 = nil
local v_u_38 = {}
local v_u_39 = {}
local v_u_40 = 1
local v_u_41 = nil
local v_u_42 = {}
local v_u_43 = nil
local v_u_44 = false
local v_u_45 = nil
local function v_u_48(p46) -- name: hookButton
    -- upvalues: (copy) v_u_4, (copy) v_u_20
    local v_u_47 = p46:FindFirstChildOfClass("UIScale")
    if v_u_47 == nil then
        v_u_47 = Instance.new("UIScale")
        v_u_47.Parent = p46
    end
    p46.MouseButton1Down:Connect(function()
        -- upvalues: (ref) v_u_4, (copy) v_u_47, (ref) v_u_20
        v_u_4:Create(v_u_47, v_u_20, {
            ["Scale"] = 0.94
        }):Play()
    end)
    p46.MouseButton1Up:Connect(function()
        -- upvalues: (ref) v_u_4, (copy) v_u_47, (ref) v_u_20
        v_u_4:Create(v_u_47, v_u_20, {
            ["Scale"] = 1
        }):Play()
    end)
    p46.MouseLeave:Connect(function()
        -- upvalues: (ref) v_u_4, (copy) v_u_47, (ref) v_u_20
        v_u_4:Create(v_u_47, v_u_20, {
            ["Scale"] = 1
        }):Play()
    end)
end
local function v_u_53(p49) -- name: fullLayout
    -- upvalues: (copy) v_u_8, (copy) v_u_13
    local v50 = {}
    for _, v51 in v_u_8.Buttons do
        local v52 = p49[v51] or (v_u_13.DefaultSpot(v51) or {
            ["X"] = 0.5,
            ["Y"] = 0.5,
            ["S"] = 1
        })
        v50[v51] = {
            ["X"] = v52.X,
            ["Y"] = v52.Y,
            ["S"] = v52.S
        }
    end
    return v50
end
local function v_u_64(p54) -- name: changedOnly
    -- upvalues: (copy) v_u_14, (copy) v_u_8, (copy) v_u_13
    local _, v55 = v_u_14.Screen()
    local v56 = {}
    for _, v57 in v_u_8.Buttons do
        local v58 = p54[v57]
        local v59 = v_u_13.DefaultSpot(v57) or {
            ["X"] = 0.5,
            ["Y"] = 0.5,
            ["S"] = 1
        }
        if not v58 then
            continue
        end
        local v60 = (v58.X - v59.X) * v55.X
        local v61
        if math.abs(v60) > 2 then
            v61 = true
        else
            local v62 = (v58.Y - v59.Y) * v55.Y
            v61 = math.abs(v62) > 2
        end
        if not v61 then
            local v63 = v58.S - v59.S
            if math.abs(v63) <= 0.005 then
                continue
            end
        end
        v56[v57] = v58
    end
    return v56
end
local function v_u_73(p65, p66) -- name: clampSpot
    -- upvalues: (copy) v_u_14, (copy) v_u_13
    local _, v67 = v_u_14.Screen()
    local v68 = v_u_13.BaseHeight(p65) * p66.S * v67.Y
    local v69 = v_u_14.Screen() + Vector2.new(p66.X * v67.X, p66.Y * v67.Y)
    local v70 = v_u_14.Fit(v69 - Vector2.new(v68, v68) / 2, Vector2.new(v68, v68))
    local v71 = p66.X + v70.X / v67.X
    local v72 = p66.Y + v70.Y / v67.Y
    p66.X = v71
    p66.Y = v72
end
local function v_u_83(p74) -- name: placeToolbar
    -- upvalues: (ref) v_u_26, (copy) v_u_14
    v_u_26.Position = p74
    local v75, v76 = v_u_14.Box(v_u_26)
    local v77 = v_u_14.UnderTopbar(v75, v76) - v75
    local v78 = v_u_26
    local v79 = UDim2.fromOffset
    local v80 = v77.X + 0.5
    local v81 = math.floor(v80)
    local v82 = v77.Y + 0.5
    v78.Position = p74 + v79(v81, (math.floor(v82)))
end
local function v_u_100(p84) -- name: setCollapsed
    -- upvalues: (ref) v_u_28, (ref) v_u_26, (ref) v_u_43, (ref) v_u_27, (copy) v_u_14
    v_u_28 = p84
    local v85 = v_u_26
    local v86 = not p84
    if v86 then
        v86 = v_u_43 == nil
    end
    v85.Visible = v86
    v_u_27.Visible = p84
    if p84 then
        local v87, v88 = v_u_14.Box(v_u_26)
        local v89 = v87 + Vector2.new(v88.X / 2, 0) - v_u_14.Screen()
        local _, v90 = v_u_14.Screen()
        v_u_27.Position = UDim2.fromScale(v89.X / v90.X, v89.Y / v90.Y)
        local v91, v92 = v_u_14.Box(v_u_27)
        local v93 = v_u_14.UnderTopbar(v91, v92) - v91
        local v94 = v_u_27
        local v95 = v94.Position
        local v96 = UDim2.fromOffset
        local v97 = v93.X + 0.5
        local v98 = math.floor(v97)
        local v99 = v93.Y + 0.5
        v94.Position = v95 + v96(v98, (math.floor(v99)))
    end
end
local function v_u_111(p101) -- name: drawGhost
    -- upvalues: (ref) v_u_42, (ref) v_u_38, (ref) v_u_40, (copy) v_u_13, (copy) v_u_14, (ref) v_u_41, (copy) v_u_17, (copy) v_u_16, (copy) v_u_15
    local v102 = v_u_42[p101]
    local v103 = v_u_38[v_u_40]
    if v103 then
        v103 = v_u_38[v_u_40][p101]
    end
    if v102 ~= nil and v103 ~= nil then
        local v104 = v_u_13.BaseHeight(p101) * v103.S
        v102.Position = UDim2.fromScale(v103.X, v103.Y)
        v102.Size = UDim2.fromScale(v104, v104)
        local _, v105 = v_u_14.Screen()
        local v106 = v105.Y
        v_u_13.PlaceLabel(v102, (v103.Y + v104 / 2) * v106, v106)
        local v107 = v102:FindFirstChildOfClass("UIStroke")
        if v107 then
            local v108 = v_u_41 == p101
            local v109
            if v108 then
                v109 = v_u_17
            else
                v109 = v_u_16
            end
            v107.Color = v109
            v107.Transparency = v108 and 0 or 0.6
        end
        local v110
        if v_u_41 == p101 then
            v110 = Color3.fromRGB(40, 48, 22)
        else
            v110 = v_u_15
        end
        v102.BackgroundColor3 = v110
    end
end
local function v_u_117() -- name: drawSize
    -- upvalues: (ref) v_u_41, (ref) v_u_38, (ref) v_u_40, (ref) v_u_34, (ref) v_u_31, (ref) v_u_32, (ref) v_u_33, (ref) v_u_29, (copy) v_u_8, (copy) v_u_21
    local v112 = v_u_41
    local v113
    if v112 then
        v113 = v_u_38[v_u_40][v112]
    else
        v113 = v112
    end
    if v112 == nil or v113 == nil then
        v_u_34.Text = "Tap a button first"
        v_u_31.Size = UDim2.fromScale(0, 1)
        v_u_32.Visible = false
        v_u_33.Text = ""
        v_u_29.BackgroundTransparency = 0.5
    else
        local v114 = (v113.S - v_u_8.MinSize) / (v_u_8.MaxSize - v_u_8.MinSize)
        v_u_34.Text = v_u_21[v112] or v112
        v_u_31.Size = UDim2.fromScale(v114, 1)
        v_u_32.Visible = true
        v_u_32.Position = UDim2.new(v114, 0, 0.5, 0)
        local v115 = v_u_33
        local v116 = v113.S * 100 + 0.5
        v115.Text = math.floor(v116) .. "%"
        v_u_29.BackgroundTransparency = 0
    end
end
local function v_u_123() -- name: drawSlots
    -- upvalues: (copy) v_u_35, (ref) v_u_40, (copy) v_u_17, (copy) v_u_18, (copy) v_u_15, (copy) v_u_9, (ref) v_u_39, (copy) v_u_19
    for v118, v119 in v_u_35 do
        local v120 = v118 == v_u_40
        local v121
        if v120 then
            v121 = v_u_17
        else
            v121 = v_u_18
        end
        v119.BackgroundColor3 = v121
        local v122
        if v120 then
            v122 = v_u_15
        elseif v_u_9.IsDefault(v118) and not v_u_39[v118] then
            v122 = v_u_19
        else
            v122 = Color3.new(1, 1, 1)
        end
        v119.TextColor3 = v122
    end
end
local function v_u_141() -- name: buildGhosts
    -- upvalues: (ref) v_u_25, (ref) v_u_42, (copy) v_u_8, (copy) v_u_13, (copy) v_u_22, (copy) v_u_10, (ref) v_u_43, (ref) v_u_38, (ref) v_u_40, (copy) v_u_14, (ref) v_u_41, (copy) v_u_111, (copy) v_u_117, (copy) v_u_123, (copy) v_u_4, (copy) v_u_20
    v_u_25:ClearAllChildren()
    v_u_42 = {}
    for _, v_u_124 in v_u_8.Buttons do
        local v125 = v_u_13.Button(v_u_124)
        if v125 == nil then
            continue
        end
        local v_u_126 = v125:Clone()
        v_u_126.Name = v_u_124
        v_u_126.Visible = true
        v_u_126.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_126.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v_u_126.BackgroundTransparency = 0.25
        v_u_126.ZIndex = 2
        for _, v127 in v_u_126:GetDescendants() do
            if v127:IsA("GuiObject") then
                v127.ZIndex = 2
            end
            if v127.Name ~= "Badge" and v127.Name ~= "Cooldown" then
                continue
            end
            v127.Visible = false
        end
        local v128 = v_u_126:FindFirstChild("Icon")
        if v128 then
            v128.ImageTransparency = 0
            local v129 = v_u_13.Icons[v_u_124]
            if v_u_124 == "Gadget" then
                local v130 = v_u_22:GetAttribute("Loadout_Gadget")
                local v131
                if type(v130) == "string" then
                    v131 = v_u_10.ById[v130]
                else
                    v131 = nil
                end
                local v132 = (not v131 or v131.Kind ~= "Item") and "Grenade" or v130
                local v133 = v_u_10.Images[v132]
                v128.Image = not v133 and "" or v133.Hotbar
            elseif v129 then
                v128.Image = v129
            end
        end
        v_u_126.InputBegan:Connect(function(p134)
            -- upvalues: (ref) v_u_43, (ref) v_u_38, (ref) v_u_40, (copy) v_u_124, (ref) v_u_14, (ref) v_u_41, (ref) v_u_42, (ref) v_u_111, (ref) v_u_117, (ref) v_u_123, (ref) v_u_4, (copy) v_u_126, (ref) v_u_20
            if (p134.UserInputType == Enum.UserInputType.Touch and true or p134.UserInputType == Enum.UserInputType.MouseButton1) and v_u_43 == nil then
                local v135 = v_u_38[v_u_40][v_u_124]
                local _, v136 = v_u_14.Screen()
                v_u_43 = {
                    ["Id"] = v_u_124,
                    ["Input"] = p134,
                    ["Offset"] = Vector2.new(v135.X * v136.X, v135.Y * v136.Y) - (Vector2.new(p134.Position.X, p134.Position.Y) - v_u_14.Screen())
                }
                v_u_41 = v_u_124
                for v137 in v_u_42 do
                    v_u_111(v137)
                end
                v_u_117()
                v_u_123()
                local v138 = v_u_4
                local v139 = v_u_126
                local v140 = v139:FindFirstChildOfClass("UIScale")
                if v140 == nil then
                    v140 = Instance.new("UIScale")
                    v140.Parent = v139
                end
                v138:Create(v140, v_u_20, {
                    ["Scale"] = 1.08
                }):Play()
            end
        end)
        v_u_126.Parent = v_u_25
        v_u_42[v_u_124] = v_u_126
    end
end
local function v_u_149(p142) -- name: moveDrag
    -- upvalues: (ref) v_u_43, (ref) v_u_38, (ref) v_u_40, (copy) v_u_14, (copy) v_u_73, (ref) v_u_39, (ref) v_u_26, (copy) v_u_111
    local v143 = v_u_43
    if v143 ~= nil then
        local v144 = v_u_38[v_u_40][v143.Id]
        local _, v145 = v_u_14.Screen()
        local v146 = Vector2.new(p142.Position.X, p142.Position.Y) - v_u_14.Screen() + v143.Offset
        local v147 = v146.X / v145.X
        local v148 = v146.Y / v145.Y
        v144.X = v147
        v144.Y = v148
        v_u_73(v143.Id, v144)
        v_u_39[v_u_40] = true
        v_u_26.Visible = false
        v_u_111(v143.Id)
    end
end
local function v_u_158(p150) -- name: setSizeFrom
    -- upvalues: (ref) v_u_41, (ref) v_u_30, (ref) v_u_38, (ref) v_u_40, (copy) v_u_8, (copy) v_u_73, (ref) v_u_39, (copy) v_u_111, (copy) v_u_117
    local v151 = v_u_41
    if v151 ~= nil then
        local v152 = v_u_30.AbsolutePosition.X
        local v153 = v_u_30.AbsoluteSize.X
        local v154 = (p150 - v152) / math.max(v153, 1)
        local v155 = math.clamp(v154, 0, 1)
        local v156 = v_u_38[v_u_40][v151]
        local v157 = (v_u_8.MinSize + v155 * (v_u_8.MaxSize - v_u_8.MinSize)) * 20 + 0.5
        v156.S = math.floor(v157) / 20
        v_u_73(v151, v156)
        v_u_39[v_u_40] = true
        v_u_111(v151)
        v_u_117()
    end
end
local function v_u_163(p159) -- name: close
    -- upvalues: (ref) v_u_36, (ref) v_u_39, (copy) v_u_64, (ref) v_u_38, (copy) v_u_9, (ref) v_u_40, (copy) v_u_11, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (ref) v_u_24, (ref) v_u_25, (ref) v_u_42, (ref) v_u_37
    if v_u_36 then
        if p159 then
            local v160 = {}
            for v161 in v_u_39 do
                v160[v161] = v_u_64(v_u_38[v161])
            end
            v_u_9.Save(v160, v_u_40)
            v_u_11.Play(v_u_11.Has("Menu.Click") and "Menu.Click" or "UI.Switch")
        else
            v_u_11.Play(v_u_11.Has("Menu.Close") and "Menu.Close" or "UI.Switch")
        end
        v_u_36 = false
        v_u_43 = nil
        v_u_44 = false
        v_u_45 = nil
        v_u_24.Enabled = false
        v_u_25:ClearAllChildren()
        v_u_42 = {}
        local v162 = v_u_37
        v_u_37 = nil
        if v162 then
            v162()
        end
    end
end
function v23.Open(p164) -- name: Open
    -- upvalues: (ref) v_u_36, (ref) v_u_37, (copy) v_u_14, (ref) v_u_38, (ref) v_u_39, (copy) v_u_8, (copy) v_u_53, (copy) v_u_9, (ref) v_u_40, (ref) v_u_41, (ref) v_u_26, (ref) v_u_24, (copy) v_u_83, (ref) v_u_28, (ref) v_u_43, (ref) v_u_27, (copy) v_u_73, (copy) v_u_141, (ref) v_u_42, (copy) v_u_111, (copy) v_u_117, (copy) v_u_123, (copy) v_u_11, (copy) v_u_13, (copy) v_u_3
    if not v_u_36 then
        v_u_36 = true
        v_u_37 = p164
        v_u_14.Refresh()
        v_u_38 = {}
        v_u_39 = {}
        for v165 = 1, v_u_8.Slots do
            v_u_38[v165] = v_u_53(v_u_9.Get(v165))
        end
        v_u_40 = v_u_9.Active()
        v_u_41 = nil
        v_u_26.Visible = true
        v_u_24.Enabled = true
        v_u_83(UDim2.fromScale(0.5, 0.03))
        v_u_28 = false
        v_u_26.Visible = v_u_43 == nil
        v_u_27.Visible = false
        for v166 = 1, v_u_8.Slots do
            for v167, v168 in v_u_38[v166] do
                v_u_73(v167, v168)
            end
        end
        v_u_141()
        for v169 in v_u_42 do
            v_u_111(v169)
        end
        v_u_117()
        v_u_123()
        v_u_11.Play(v_u_11.Has("Menu.Open") and "Menu.Open" or "UI.Switch")
        local v170, v171 = v_u_14.Rect()
        local v172 = v_u_13.DefaultSpot("Fire")
        if v_u_3:IsStudio() then
            local v173 = print
            local v174 = string.format
            local _, v175 = v_u_14.Screen()
            local v176 = tostring(v175)
            local v177 = v_u_14.Screen()
            local v178 = tostring(v177)
            local v179 = v_u_24.AbsoluteSize
            v173(v174("[TouchEditor] screen %s at %s, safe %s at %s, Fire default %s", v176, v178 .. " (gui reads " .. tostring(v179) .. ")", tostring(v171), tostring(v170), not v172 and "none" or string.format("%.3f, %.3f", v172.X, v172.Y)))
        end
    end
end
function v23.Cancel() -- name: Cancel
    -- upvalues: (ref) v_u_36, (copy) v_u_11, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (ref) v_u_24, (ref) v_u_25, (ref) v_u_42, (ref) v_u_37
    if v_u_36 then
        v_u_11.Play(v_u_11.Has("Menu.Close") and "Menu.Close" or "UI.Switch")
        v_u_36 = false
        v_u_43 = nil
        v_u_44 = false
        v_u_45 = nil
        v_u_24.Enabled = false
        v_u_25:ClearAllChildren()
        v_u_42 = {}
        local v180 = v_u_37
        v_u_37 = nil
        if v180 then
            v180()
        end
    end
end
function v23.Finish() -- name: Finish
    -- upvalues: (copy) v_u_163, (ref) v_u_39
    v_u_163(next(v_u_39) ~= nil)
end
function v23.IsOpen() -- name: IsOpen
    -- upvalues: (ref) v_u_36
    return v_u_36
end
function v23.Init() -- name: Init
    -- upvalues: (ref) v_u_24, (copy) v_u_22, (copy) v_u_12, (ref) v_u_25, (ref) v_u_26, (ref) v_u_27, (ref) v_u_29, (ref) v_u_30, (ref) v_u_31, (ref) v_u_32, (ref) v_u_33, (ref) v_u_34, (copy) v_u_8, (copy) v_u_35, (copy) v_u_48, (ref) v_u_40, (ref) v_u_41, (copy) v_u_11, (ref) v_u_42, (copy) v_u_111, (copy) v_u_117, (copy) v_u_123, (ref) v_u_44, (copy) v_u_158, (ref) v_u_45, (copy) v_u_5, (ref) v_u_36, (ref) v_u_43, (copy) v_u_149, (copy) v_u_14, (copy) v_u_83, (ref) v_u_28, (copy) v_u_4, (copy) v_u_20, (ref) v_u_38, (copy) v_u_53, (ref) v_u_39, (copy) v_u_163, (ref) v_u_37, (copy) v_u_100
    v_u_24 = v_u_22:WaitForChild("PlayerGui"):WaitForChild("TouchEditorGui")
    v_u_12.Apply(v_u_24)
    v_u_24.Enabled = false
    v_u_25 = v_u_24:WaitForChild("Canvas")
    v_u_26 = v_u_24:WaitForChild("Toolbar")
    v_u_27 = v_u_24:WaitForChild("Expand")
    v_u_29 = v_u_26:WaitForChild("Row_Size")
    v_u_30 = v_u_29:WaitForChild("Track")
    v_u_31 = v_u_30:WaitForChild("Fill")
    v_u_32 = v_u_30:WaitForChild("Knob")
    v_u_33 = v_u_29:WaitForChild("Value"):FindFirstChildOfClass("TextLabel")
    v_u_34 = v_u_29:WaitForChild("Hint")
    local v181 = v_u_26:WaitForChild("Slots")
    for v_u_182 = 1, v_u_8.Slots do
        local v183 = v181:WaitForChild("Slot" .. v_u_182)
        v_u_35[v_u_182] = v183
        v_u_48(v183)
        v183.Activated:Connect(function()
            -- upvalues: (ref) v_u_40, (copy) v_u_182, (ref) v_u_41, (ref) v_u_11, (ref) v_u_42, (ref) v_u_111, (ref) v_u_117, (ref) v_u_123
            if v_u_40 ~= v_u_182 then
                v_u_40 = v_u_182
                v_u_41 = nil
                v_u_11.Play(v_u_11.Has("Menu.Click") and "Menu.Click" or "UI.Switch")
                for v184 in v_u_42 do
                    v_u_111(v184)
                end
                v_u_117()
                v_u_123()
            end
        end)
    end
    v_u_30:WaitForChild("Hit").InputBegan:Connect(function(p185)
        -- upvalues: (ref) v_u_41, (ref) v_u_44, (ref) v_u_158
        if (p185.UserInputType == Enum.UserInputType.Touch and true or p185.UserInputType == Enum.UserInputType.MouseButton1) and v_u_41 ~= nil then
            v_u_44 = true
            v_u_158(p185.Position.X)
        end
    end)
    local v186 = v_u_26:WaitForChild("Header")
    v186:WaitForChild("Grab").InputBegan:Connect(function(p187)
        -- upvalues: (ref) v_u_45, (ref) v_u_26
        if p187.UserInputType == Enum.UserInputType.Touch and true or p187.UserInputType == Enum.UserInputType.MouseButton1 then
            v_u_45 = {
                ["Input"] = p187,
                ["Start"] = Vector2.new(p187.Position.X, p187.Position.Y),
                ["From"] = v_u_26.Position
            }
        end
    end)
    v_u_5.InputChanged:Connect(function(p188)
        -- upvalues: (ref) v_u_36, (ref) v_u_43, (ref) v_u_149, (ref) v_u_44, (ref) v_u_158, (ref) v_u_45, (ref) v_u_14, (ref) v_u_83
        if v_u_36 then
            local v189 = p188.UserInputType
            if v189 == Enum.UserInputType.Touch or v189 == Enum.UserInputType.MouseMovement then
                local v190 = v_u_43
                if v190 then
                    local v191 = v190.Input
                    local v192
                    if v191 == p188 then
                        v192 = true
                    elseif v191.UserInputType == Enum.UserInputType.MouseButton1 then
                        v192 = p188.UserInputType == Enum.UserInputType.MouseMovement
                    else
                        v192 = false
                    end
                    if v192 then
                        v_u_149(p188)
                    end
                end
                if v_u_44 then
                    v_u_158(p188.Position.X)
                end
                local v193 = v_u_45
                if v193 then
                    local v194 = v193.Input
                    local v195
                    if v194 == p188 then
                        v195 = true
                    elseif v194.UserInputType == Enum.UserInputType.MouseButton1 then
                        v195 = p188.UserInputType == Enum.UserInputType.MouseMovement
                    else
                        v195 = false
                    end
                    if v195 then
                        local _, v196 = v_u_14.Screen()
                        local v197 = Vector2.new(p188.Position.X, p188.Position.Y) - v193.Start
                        v_u_83(UDim2.fromScale(v193.From.X.Scale + v197.X / v196.X, v193.From.Y.Scale + v197.Y / v196.Y))
                    end
                end
            end
        else
            return
        end
    end)
    v_u_5.InputEnded:Connect(function(p198)
        -- upvalues: (ref) v_u_43, (ref) v_u_26, (ref) v_u_36, (ref) v_u_28, (ref) v_u_42, (ref) v_u_4, (ref) v_u_20, (ref) v_u_45, (ref) v_u_44
        if p198.UserInputType == Enum.UserInputType.Touch and true or p198.UserInputType == Enum.UserInputType.MouseButton1 then
            local v199 = v_u_43
            if v199 and v199.Input == p198 then
                v_u_43 = nil
                local v200 = v_u_26
                local v201 = v_u_36
                if v201 then
                    v201 = not v_u_28
                end
                v200.Visible = v201
                local v202 = v_u_42[v199.Id]
                if v202 then
                    local v203 = v_u_4
                    local v204 = v202:FindFirstChildOfClass("UIScale")
                    if v204 == nil then
                        v204 = Instance.new("UIScale")
                        v204.Parent = v202
                    end
                    v203:Create(v204, v_u_20, {
                        ["Scale"] = 1
                    }):Play()
                end
            end
            local v205 = v_u_45
            if v205 and v205.Input == p198 then
                v_u_45 = nil
            end
            v_u_44 = false
        end
    end)
    local v206 = v_u_26:WaitForChild("Reset")
    v_u_48(v206)
    v206.Activated:Connect(function()
        -- upvalues: (ref) v_u_38, (ref) v_u_40, (ref) v_u_53, (ref) v_u_39, (ref) v_u_11, (ref) v_u_42, (ref) v_u_111, (ref) v_u_117, (ref) v_u_123
        v_u_38[v_u_40] = v_u_53({})
        v_u_39[v_u_40] = true
        v_u_11.Play(v_u_11.Has("Menu.Click") and "Menu.Click" or "UI.Switch")
        for v207 in v_u_42 do
            v_u_111(v207)
        end
        v_u_117()
        v_u_123()
    end)
    local v208 = v_u_26:WaitForChild("Save")
    v_u_48(v208)
    v208.Activated:Connect(function()
        -- upvalues: (ref) v_u_163
        v_u_163(true)
    end)
    local v209 = v_u_26:WaitForChild("Cancel")
    v_u_48(v209)
    v209.Activated:Connect(function()
        -- upvalues: (ref) v_u_36, (ref) v_u_11, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (ref) v_u_24, (ref) v_u_25, (ref) v_u_42, (ref) v_u_37
        if v_u_36 then
            v_u_11.Play(v_u_11.Has("Menu.Close") and "Menu.Close" or "UI.Switch")
            v_u_36 = false
            v_u_43 = nil
            v_u_44 = false
            v_u_45 = nil
            v_u_24.Enabled = false
            v_u_25:ClearAllChildren()
            v_u_42 = {}
            local v210 = v_u_37
            v_u_37 = nil
            if v210 then
                v210()
            end
        end
    end)
    local v211 = v186:WaitForChild("Collapse")
    v_u_48(v211)
    v211.Activated:Connect(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_100
        v_u_11.Play(v_u_11.Has("Menu.Click") and "Menu.Click" or "UI.Switch")
        v_u_100(true)
    end)
    v_u_48(v_u_27)
    v_u_27.Activated:Connect(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_28, (ref) v_u_26, (ref) v_u_43, (ref) v_u_27
        v_u_11.Play(v_u_11.Has("Menu.Click") and "Menu.Click" or "UI.Switch")
        v_u_28 = false
        v_u_26.Visible = v_u_43 == nil
        v_u_27.Visible = false
    end)
    v186:WaitForChild("Close").Activated:Connect(function()
        -- upvalues: (ref) v_u_36, (ref) v_u_11, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (ref) v_u_24, (ref) v_u_25, (ref) v_u_42, (ref) v_u_37
        if v_u_36 then
            v_u_11.Play(v_u_11.Has("Menu.Close") and "Menu.Close" or "UI.Switch")
            v_u_36 = false
            v_u_43 = nil
            v_u_44 = false
            v_u_45 = nil
            v_u_24.Enabled = false
            v_u_25:ClearAllChildren()
            v_u_42 = {}
            local v212 = v_u_37
            v_u_37 = nil
            if v212 then
                v212()
            end
        end
    end)
end
return v23
