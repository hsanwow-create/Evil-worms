local v_u_1 = {}
local v_u_2 = game:GetService("Players").LocalPlayer
function v_u_1.createStagger(p3, p_u_4, p_u_5) -- name: createStagger
    local v_u_6 = false
    local v_u_7 = false
    local v_u_8 = (not p3 or p3 == 0) and 0.01 or p3
    local function v_u_12(...) -- name: staggeredCallback
        -- upvalues: (ref) v_u_6, (ref) v_u_7, (copy) p_u_5, (ref) v_u_8, (copy) p_u_4, (copy) v_u_12
        if v_u_6 then
            v_u_7 = true
        else
            local v_u_9 = table.pack(...)
            v_u_6 = true
            v_u_7 = false
            task.spawn(function()
                -- upvalues: (ref) p_u_5, (ref) v_u_8, (ref) p_u_4, (copy) v_u_9
                if p_u_5 then
                    task.wait(v_u_8)
                end
                local v10 = v_u_9
                p_u_4(table.unpack(v10))
            end)
            task.delay(v_u_8, function()
                -- upvalues: (ref) v_u_6, (ref) v_u_7, (ref) v_u_12, (copy) v_u_9
                v_u_6 = false
                if v_u_7 then
                    local v11 = v_u_9
                    v_u_12(table.unpack(v11))
                end
            end)
        end
    end
    return v_u_12
end
function v_u_1.round(p13) -- name: round
    local v14 = p13 + 0.5
    return math.floor(v14)
end
function v_u_1.reverseTable(p15) -- name: reverseTable
    local v16 = #p15 / 2
    for v17 = 1, math.floor(v16) do
        local v18 = #p15 - v17 + 1
        local v19 = p15[v18]
        local v20 = p15[v17]
        p15[v17] = v19
        p15[v18] = v20
    end
end
function v_u_1.copyTable(p21) -- name: copyTable
    -- upvalues: (copy) v_u_1
    local v22 = type(p21) == "table"
    assert(v22, "First argument must be a table")
    local v23 = #p21
    local v24 = table.create(v23)
    for v25, v26 in pairs(p21) do
        if type(v26) == "table" then
            v24[v25] = v_u_1.copyTable(v26)
        else
            v24[v25] = v26
        end
    end
    return v24
end
local v_u_27 = {
    "a",
    "b",
    "c",
    "d",
    "e",
    "f",
    "g",
    "h",
    "i",
    "j",
    "k",
    "l",
    "m",
    "n",
    "o",
    "p",
    "q",
    "r",
    "s",
    "t",
    "u",
    "v",
    "w",
    "x",
    "y",
    "z",
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
    "M",
    "N",
    "O",
    "P",
    "Q",
    "R",
    "S",
    "T",
    "U",
    "V",
    "W",
    "X",
    "Y",
    "Z",
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
    "0",
    "<",
    ">",
    "?",
    "@",
    "{",
    "}",
    "[",
    "]",
    "!",
    "(",
    ")",
    "=",
    "+",
    "~",
    "#"
}
function v_u_1.generateUID(p28) -- name: generateUID
    -- upvalues: (copy) v_u_27
    local v29 = v_u_27
    local v30 = #v29
    local v31 = ""
    for _ = 1, p28 or 8 do
        v31 = v31 .. v29[math.random(1, v30)]
    end
    return v31
end
local v_u_32 = {}
function v_u_1.setVisible(p_u_33, p34, p35) -- name: setVisible
    -- upvalues: (copy) v_u_32
    local v36 = v_u_32[p_u_33]
    if not v36 then
        v36 = {}
        v_u_32[p_u_33] = v36
        p_u_33.Destroying:Once(function()
            -- upvalues: (ref) v_u_32, (copy) p_u_33
            v_u_32[p_u_33] = nil
        end)
    end
    if p34 then
        v36[p35] = nil
    else
        v36[p35] = true
    end
    if p34 then
        for _, _ in pairs(v36) do
            p34 = false
        end
    end
    p_u_33.Visible = p34
end
function v_u_1.formatStateName(p37) -- name: formatStateName
    return string.upper((string.sub(p37, 1, 1))) .. string.lower((string.sub(p37, 2)))
end
function v_u_1.localPlayerRespawned(p38) -- name: localPlayerRespawned
    -- upvalues: (copy) v_u_2
    v_u_2.CharacterRemoving:Connect(p38)
end
function v_u_1.getClippedContainer(p39) -- name: getClippedContainer
    local v40 = p39:FindFirstChild("ClippedContainer")
    if not v40 then
        v40 = Instance.new("Folder")
        v40.Name = "ClippedContainer"
        v40.Parent = p39
    end
    return v40
end
local v_u_41 = require(script.Parent.Packages.Janitor)
local v_u_42 = game:GetService("GuiService")
function v_u_1.clipOutside(p_u_43, p_u_44) -- name: clipOutside
    -- upvalues: (copy) v_u_41, (copy) v_u_1, (copy) v_u_42
    local v_u_45 = p_u_43.janitor:add(v_u_41.new())
    p_u_44.Destroying:Once(function()
        -- upvalues: (copy) v_u_45
        v_u_45:Destroy()
    end)
    p_u_43.janitor:add(p_u_44)
    local v_u_46 = p_u_44.Parent
    local v_u_47 = v_u_45:add(Instance.new("Frame"))
    v_u_47:SetAttribute("IsAClippedClone", true)
    v_u_47.Name = p_u_44.Name
    v_u_47.AnchorPoint = p_u_44.AnchorPoint
    v_u_47.Size = p_u_44.Size
    v_u_47.Position = p_u_44.Position
    v_u_47.BackgroundTransparency = 1
    v_u_47.LayoutOrder = p_u_44.LayoutOrder
    v_u_47.Parent = v_u_46
    local v48 = Instance.new("ObjectValue")
    v48.Name = "OriginalInstance"
    v48.Value = p_u_44
    v48.Parent = v_u_47
    local v49 = v48:Clone()
    p_u_44:SetAttribute("HasAClippedClone", true)
    v49.Name = "ClippedClone"
    v49.Value = v_u_47
    v49.Parent = p_u_44
    local v_u_50 = nil
    local v_u_51 = require(p_u_43.iconModule)
    local v_u_52 = v_u_51.container
    local function v54() -- name: updateScreenGui
        -- upvalues: (copy) v_u_46, (ref) v_u_50, (copy) v_u_52, (copy) p_u_44, (ref) v_u_1
        local v53 = v_u_46:FindFirstAncestorWhichIsA("ScreenGui")
        if not string.match(v53.Name, "Clipped") then
            v53 = v_u_52[v53.Name .. "Clipped"]
        end
        v_u_50 = v53
        p_u_44.AnchorPoint = Vector2.new(0, 0)
        p_u_44.Parent = v_u_1.getClippedContainer(v_u_50)
    end
    v_u_45:add(p_u_43.alignmentChanged:Connect(v54))
    v54()
    local v_u_55 = v_u_50
    for _, v56 in pairs(p_u_44:GetChildren()) do
        if not v56:IsA("UIAspectRatioConstraint") then
            continue
        end
        v56:Clone().Parent = v_u_47
    end
    local v_u_57 = p_u_43.widget
    local v_u_58 = false
    local v_u_59 = p_u_44:GetAttribute("IgnoreVisibilityUpdater")
    local function v61() -- name: updateVisibility
        -- upvalues: (copy) v_u_59, (copy) v_u_57, (ref) v_u_58, (ref) v_u_1, (copy) p_u_44
        if not v_u_59 then
            local v60 = v_u_57.Visible
            if v_u_58 then
                v60 = false
            end
            v_u_1.setVisible(p_u_44, v60, "ClipHandler")
        end
    end
    v_u_45:add(v_u_57:GetPropertyChangedSignal("Visible"):Connect(v61))
    local v_u_62 = nil
    local function v_u_76() -- name: checkIfOutsideParentXBounds
        -- upvalues: (copy) p_u_43, (copy) p_u_44, (copy) v_u_51, (ref) v_u_58, (copy) v_u_59, (copy) v_u_57, (ref) v_u_1, (ref) v_u_62, (copy) v_u_76, (copy) v_u_45
        task.defer(function()
            -- upvalues: (ref) p_u_43, (ref) p_u_44, (ref) v_u_51, (ref) v_u_58, (ref) v_u_59, (ref) v_u_57, (ref) v_u_1, (ref) v_u_62, (ref) v_u_76, (ref) v_u_45
            local v63 = nil
            local v64 = p_u_43.UID
            local v65
            if p_u_44:GetAttribute("ClipToJoinedParent") then
                v65 = v64
                for _ = 1, 10 do
                    local v66 = v_u_51.getIconByUID(v64)
                    if not v66 then
                        break
                    end
                    local v67 = v66.joinedFrame
                    v64 = v66.parentIconUID
                    if not v67 then
                        break
                    end
                    if v67 and v67.Name == "DropdownScroller" then
                        v63 = v67
                        break
                    end
                    v63 = v67
                end
            else
                v65 = v64
            end
            if v63 then
                local v68 = p_u_44.AbsolutePosition
                local v69 = p_u_44.AbsoluteSize / 2
                local v70 = v63.AbsolutePosition
                local v71 = v63.AbsoluteSize
                local v72 = v68 + v69
                local v73 = v72.X < v70.X or (v72.X > v70.X + v71.X or (v72.Y < v70.Y or v72.Y > v70.Y + v71.Y))
                if v73 ~= v_u_58 then
                    v_u_58 = v73
                    if not v_u_59 then
                        local v74 = v_u_57.Visible
                        if v_u_58 then
                            v74 = false
                        end
                        v_u_1.setVisible(p_u_44, v74, "ClipHandler")
                    end
                end
                if v63:IsA("ScrollingFrame") and v_u_62 ~= v63 then
                    v_u_62 = v63
                    v_u_45:add(v63:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
                        -- upvalues: (ref) v_u_76
                        v_u_76()
                    end), "Disconnect", "TrackUtilityScroller-" .. v65)
                end
                return
            else
                v_u_58 = false
                if not v_u_59 then
                    local v75 = v_u_57.Visible
                    if v_u_58 then
                        v75 = false
                    end
                    v_u_1.setVisible(p_u_44, v75, "ClipHandler")
                end
            end
        end)
    end
    local v_u_77 = workspace.CurrentCamera
    local v_u_78 = p_u_44:GetAttribute("AdditionalOffsetX") or 0
    local function v107(p_u_79) -- name: trackProperty
        -- upvalues: (copy) v_u_47, (copy) v_u_77, (copy) p_u_44, (ref) v_u_42, (ref) v_u_55, (copy) v_u_51, (copy) v_u_78, (copy) p_u_43, (ref) v_u_58, (copy) v_u_59, (copy) v_u_57, (ref) v_u_1, (ref) v_u_62, (copy) v_u_76, (copy) v_u_45
        local v_u_80 = "Absolute" .. p_u_79
        local function v104() -- name: updateProperty
            -- upvalues: (ref) v_u_47, (copy) v_u_80, (copy) p_u_79, (ref) v_u_77, (ref) p_u_44, (ref) v_u_42, (ref) v_u_55, (ref) v_u_51, (ref) v_u_78, (ref) p_u_43, (ref) v_u_58, (ref) v_u_59, (ref) v_u_57, (ref) v_u_1, (ref) v_u_62, (ref) v_u_76, (ref) v_u_45
            local v81 = v_u_47[v_u_80]
            local v82 = UDim2.fromOffset(v81.X, v81.Y)
            if p_u_79 == "Position" then
                local v83 = v_u_77.ViewportSize.X - p_u_44.AbsoluteSize.X - 4
                local v84 = v82.X.Offset
                if v84 < 4 then
                    v83 = 4
                elseif v83 >= v84 then
                    v83 = v84
                end
                local v85 = UDim2.fromOffset(v83, v82.Y.Offset)
                local v86 = v_u_42.TopbarInset
                local v87 = workspace.CurrentCamera.ViewportSize.X
                local v88 = v_u_55.AbsoluteSize.X
                local v89 = v_u_55.AbsolutePosition.X
                if not v_u_51.isOldTopbar then
                    v89 = v87 - v88 - 0
                end
                local v90 = v89 - v_u_78
                v82 = v85 + UDim2.fromOffset(-v90, v86.Height)
                task.defer(function()
                    -- upvalues: (ref) p_u_43, (ref) p_u_44, (ref) v_u_51, (ref) v_u_58, (ref) v_u_59, (ref) v_u_57, (ref) v_u_1, (ref) v_u_62, (ref) v_u_76, (ref) v_u_45
                    local v91 = nil
                    local v92 = p_u_43.UID
                    local v93
                    if p_u_44:GetAttribute("ClipToJoinedParent") then
                        v93 = v92
                        for _ = 1, 10 do
                            local v94 = v_u_51.getIconByUID(v92)
                            if not v94 then
                                break
                            end
                            local v95 = v94.joinedFrame
                            v92 = v94.parentIconUID
                            if not v95 then
                                break
                            end
                            if v95 and v95.Name == "DropdownScroller" then
                                v91 = v95
                                break
                            end
                            v91 = v95
                        end
                    else
                        v93 = v92
                    end
                    if v91 then
                        local v96 = p_u_44.AbsolutePosition
                        local v97 = p_u_44.AbsoluteSize / 2
                        local v98 = v91.AbsolutePosition
                        local v99 = v91.AbsoluteSize
                        local v100 = v96 + v97
                        local v101 = v100.X < v98.X or (v100.X > v98.X + v99.X or (v100.Y < v98.Y or v100.Y > v98.Y + v99.Y))
                        if v101 ~= v_u_58 then
                            v_u_58 = v101
                            if not v_u_59 then
                                local v102 = v_u_57.Visible
                                if v_u_58 then
                                    v102 = false
                                end
                                v_u_1.setVisible(p_u_44, v102, "ClipHandler")
                            end
                        end
                        if v91:IsA("ScrollingFrame") and v_u_62 ~= v91 then
                            v_u_62 = v91
                            v_u_45:add(v91:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
                                -- upvalues: (ref) v_u_76
                                v_u_76()
                            end), "Disconnect", "TrackUtilityScroller-" .. v93)
                        end
                        return
                    else
                        v_u_58 = false
                        if not v_u_59 then
                            local v103 = v_u_57.Visible
                            if v_u_58 then
                                v103 = false
                            end
                            v_u_1.setVisible(p_u_44, v103, "ClipHandler")
                        end
                    end
                end)
            end
            p_u_44[p_u_79] = v82
        end
        local v_u_105 = v_u_1.createStagger(0.01, v104)
        v_u_45:add(v_u_47:GetPropertyChangedSignal(v_u_80):Connect(v_u_105))
        v_u_45:add(v_u_47:GetAttributeChangedSignal("ForceUpdate"):Connect(function()
            -- upvalues: (copy) v_u_105
            v_u_105()
        end))
        local v106 = v_u_1.createStagger(0.5, v104, true)
        v_u_45:add(v_u_47:GetPropertyChangedSignal(v_u_80):Connect(v106))
        if p_u_79 == "Position" then
            v_u_45:add(v_u_55:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                -- upvalues: (copy) v_u_105
                v_u_105()
            end))
        end
    end
    task.delay(0.1, v_u_76)
    task.defer(function()
        -- upvalues: (copy) p_u_43, (copy) p_u_44, (copy) v_u_51, (ref) v_u_58, (copy) v_u_59, (copy) v_u_57, (ref) v_u_1, (ref) v_u_62, (copy) v_u_76, (copy) v_u_45
        local v108 = nil
        local v109 = p_u_43.UID
        local v110
        if p_u_44:GetAttribute("ClipToJoinedParent") then
            v110 = v109
            for _ = 1, 10 do
                local v111 = v_u_51.getIconByUID(v109)
                if not v111 then
                    break
                end
                local v112 = v111.joinedFrame
                v109 = v111.parentIconUID
                if not v112 then
                    break
                end
                if v112 and v112.Name == "DropdownScroller" then
                    v108 = v112
                    break
                end
                v108 = v112
            end
        else
            v110 = v109
        end
        if v108 then
            local v113 = p_u_44.AbsolutePosition
            local v114 = p_u_44.AbsoluteSize / 2
            local v115 = v108.AbsolutePosition
            local v116 = v108.AbsoluteSize
            local v117 = v113 + v114
            local v118 = v117.X < v115.X or (v117.X > v115.X + v116.X or (v117.Y < v115.Y or v117.Y > v115.Y + v116.Y))
            if v118 ~= v_u_58 then
                v_u_58 = v118
                if not v_u_59 then
                    local v119 = v_u_57.Visible
                    if v_u_58 then
                        v119 = false
                    end
                    v_u_1.setVisible(p_u_44, v119, "ClipHandler")
                end
            end
            if v108:IsA("ScrollingFrame") and v_u_62 ~= v108 then
                v_u_62 = v108
                v_u_45:add(v108:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
                    -- upvalues: (ref) v_u_76
                    v_u_76()
                end), "Disconnect", "TrackUtilityScroller-" .. v110)
            end
            return
        else
            v_u_58 = false
            if not v_u_59 then
                local v120 = v_u_57.Visible
                if v_u_58 then
                    v120 = false
                end
                v_u_1.setVisible(p_u_44, v120, "ClipHandler")
            end
        end
    end)
    if not v_u_59 then
        local v121 = v_u_57.Visible
        if v_u_58 then
            v121 = false
        end
        v_u_1.setVisible(p_u_44, v121, "ClipHandler")
    end
    v107("Position")
    v_u_45:add(p_u_44:GetPropertyChangedSignal("Visible"):Connect(function() end))
    if p_u_44:GetAttribute("TrackCloneSize") then
        v107("Size")
    else
        v_u_45:add(p_u_44:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            -- upvalues: (copy) p_u_44, (copy) v_u_47
            local v122 = p_u_44.AbsoluteSize
            v_u_47.Size = UDim2.fromOffset(v122.X, v122.Y)
        end))
    end
    return v_u_47
end
function v_u_1.joinFeature(p_u_123, p_u_124, p_u_125, p126) -- name: joinFeature
    local v127 = p_u_123.joinJanitor
    v127:clean()
    if p126 then
        p_u_123.parentIconUID = p_u_124.UID
        p_u_123.joinedFrame = p126
        v127:add(p_u_124.alignmentChanged:Connect(function() -- name: updateAlignent
            -- upvalues: (copy) p_u_124, (copy) p_u_123
            local v128 = p_u_124.alignment
            p_u_123:setAlignment(v128 == "Center" and "Left" or v128, true)
        end))
        local v129 = p_u_124.alignment
        p_u_123:setAlignment(v129 == "Center" and "Left" or v129, true)
        p_u_123:modifyTheme({ "IconButton", "BackgroundTransparency", 1 }, "JoinModification")
        p_u_123:modifyTheme({ "ClickRegion", "Active", false }, "JoinModification")
        if p_u_124.childModifications then
            task.defer(function()
                -- upvalues: (copy) p_u_123, (copy) p_u_124
                p_u_123:modifyTheme(p_u_124.childModifications, p_u_124.childModificationsUID)
            end)
        end
        local v_u_130 = p_u_123:getInstance("ClickRegion")
        local function v131() -- name: makeSelectable
            -- upvalues: (copy) v_u_130, (copy) p_u_124
            v_u_130.Selectable = p_u_124.isSelected
        end
        v127:add(p_u_124.toggled:Connect(v131))
        task.defer(v131)
        v127:add(function()
            -- upvalues: (copy) v_u_130
            v_u_130.Selectable = true
        end)
        local v_u_132 = p_u_123.UID
        table.insert(p_u_125, v_u_132)
        p_u_124:autoDeselect(false)
        p_u_124.childIconsDict[v_u_132] = true
        if not p_u_124.isEnabled then
            p_u_124:setEnabled(true)
        end
        p_u_123.joinedParent:Fire(p_u_124)
        v127:add(function()
            -- upvalues: (copy) p_u_123, (copy) p_u_125, (copy) v_u_132, (copy) p_u_124
            if p_u_123.joinedFrame then
                for v133, v134 in pairs(p_u_125) do
                    if v134 ~= v_u_132 then
                        continue
                    end
                    table.remove(p_u_125, v133)
                end
                local v135 = require(p_u_123.iconModule).getIconByUID(p_u_123.parentIconUID)
                if v135 then
                    p_u_123:setAlignment(p_u_123.originalAlignment)
                    p_u_123.parentIconUID = false
                    p_u_123.joinedFrame = false
                    p_u_123:removeModification("JoinModification")
                    local v136 = true
                    local v137 = v135.childIconsDict
                    v137[v_u_132] = nil
                    for _, _ in pairs(v137) do
                        v136 = false
                    end
                    if v136 and not v135.isAnOverflow then
                        v135:setEnabled(false)
                    end
                    local v138 = p_u_124.alignment
                    p_u_123:setAlignment(v138 == "Center" and "Left" or v138, true)
                end
            else
                return
            end
        end)
    else
        p_u_123:leave()
    end
end
return v_u_1
