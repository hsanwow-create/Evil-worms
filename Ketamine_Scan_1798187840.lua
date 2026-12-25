local v_u_1 = game:GetService("RunService")
require(script.Parent.ToolTypes)
local v_u_2 = require(script.Parent.WeaponKit)
local v3 = {}
local v_u_4 = v_u_1:IsStudio()
function v3.new(p_u_5, p_u_6) -- name: new
    -- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_1
    local v_u_7 = p_u_5.GetPart("Handle")
    local v8 = {}
    for _, v9 in p_u_6.Templates do
        local v10 = p_u_5.GetPart(v9)
        if v10 == nil then
            return nil
        end
        table.insert(v8, v10)
    end
    if v_u_7 == nil or #v8 == 0 then
        return nil
    end
    local v11 = v_u_2.CopyScale(p_u_5)
    local v_u_12 = p_u_6.Pitch * v11
    local v_u_13 = v_u_7.CFrame:PointToObjectSpace(v8[1].Position)
    local v14 = v_u_7.CFrame * CFrame.new(v_u_13)
    local v_u_15 = {}
    for v16, v17 in v8 do
        v_u_15[v16] = v14:ToObjectSpace(v17.CFrame)
        v17.Transparency = 1
    end
    local v_u_18 = v_u_13 - Vector3.new(1, 0, 0) * p_u_6.MouthOut * v11
    local v_u_19 = v_u_13 + Vector3.new(1, 0, 0) * p_u_6.Hidden * v11
    local v_u_20 = Instance.new("Part")
    v_u_20.Name = "BeltHead"
    v_u_20.Size = Vector3.new(0.05, 0.05, 0.05)
    v_u_20.Transparency = 1
    v_u_20.CanCollide = false
    v_u_20.CanQuery = false
    v_u_20.CanTouch = false
    v_u_20.CastShadow = false
    v_u_20.Massless = true
    v_u_20.CFrame = v_u_7.CFrame * CFrame.new(v_u_18)
    local v21 = Instance.new("Weld")
    v21.Part0 = v_u_7
    v21.Part1 = v_u_20
    v21.C0 = CFrame.new(v_u_18)
    v21.Parent = v_u_20
    v_u_20.Parent = v_u_7.Parent
    local v_u_22 = Instance.new("Folder")
    v_u_22.Name = "AmmoBelt"
    local v_u_23 = {}
    for _ = 1, p_u_6.Count do
        for _, v24 in v8 do
            local v25 = v24:Clone()
            for _, v26 in v25:GetChildren() do
                v26:Destroy()
            end
            v25.Anchored = true
            v25.CanCollide = false
            v25.CanQuery = false
            v25.CanTouch = false
            v25.CastShadow = false
            v25.Transparency = 0
            v25.Parent = v_u_22
            table.insert(v_u_23, v25)
        end
    end
    v_u_22.Parent = workspace.CurrentCamera
    local v27 = #v_u_23
    local v28 = CFrame.identity
    local v_u_29 = table.create(v27, v28)
    local v_u_30 = "Seated"
    local v_u_31 = os.clock()
    local v_u_32 = 0
    local v_u_33 = false
    local v_u_34 = 0
    local v_u_35 = 0
    local v_u_36 = 0
    local v_u_37 = nil
    local v_u_38 = true
    local v_u_39 = nil
    local v_u_40 = table.create(28, Vector3.new(0, 0, 0))
    local v_u_41 = table.create(28, 0)
    local v_u_42 = 0
    local v_u_43 = 2
    local v_u_44 = table.create(26, Vector3.new(0, 0, 0))
    local v_u_45 = table.create(26, Vector3.new(0, 0, 0))
    local v_u_46 = false
    local v_u_47 = nil
    local v_u_48 = 0.016666666666666666
    local v_u_49 = 0
    local function v_u_64(p50, p51, p52) -- name: pass
        -- upvalues: (copy) v_u_44
        local v53 = v_u_44
        local v54 = not p52 and (1 / 0) or p51 * p51
        for v55 = p50 == 1 and 2 or 1, 26 - p50 do
            local v56 = v55 + p50
            local v57 = v53[v55]
            local v58 = v53[v56]
            local v59 = v58 - v57
            local v60 = v59:Dot(v59)
            if v60 < 1e-12 or v54 <= v60 then
                continue
            end
            local v61 = math.sqrt(v60)
            local v62 = v59 * ((v61 - p51) / v61)
            if v55 <= 2 then
                if v56 >= 26 then
                    continue
                end
                v53[v56] = v58 - v62
            elseif v56 == 26 then
                v53[v55] = v57 + v62
            else
                local v63 = v62 * 0.5
                v53[v55] = v57 + v63
                v53[v56] = v58 - v63
            end
        end
    end
    local function v_u_108(p65, _, p66, p67, p68) -- name: buildPath
        -- upvalues: (ref) v_u_42, (ref) v_u_43, (copy) v_u_40, (copy) v_u_41, (copy) p_u_6, (ref) v_u_4, (ref) v_u_46, (copy) v_u_44, (copy) v_u_45, (ref) v_u_47, (ref) v_u_48, (ref) v_u_49, (copy) v_u_64
        v_u_42 = 0
        v_u_43 = 2
        v_u_42 = v_u_42 + 1
        v_u_40[v_u_42] = p66
        v_u_41[v_u_42] = v_u_42 == 1 and 0 or v_u_41[v_u_42 - 1] + (p66 - v_u_40[v_u_42 - 1]).Magnitude
        if p67 then
            v_u_42 = v_u_42 + 1
            v_u_40[v_u_42] = p67
            v_u_41[v_u_42] = v_u_42 == 1 and 0 or v_u_41[v_u_42 - 1] + (p67 - v_u_40[v_u_42 - 1]).Magnitude
        else
            p67 = p66
        end
        local v69 = p_u_6.Anchor
        local v70 = p_u_6.AnchorPull
        local v71 = p_u_6.OutPull
        local v72 = p_u_6.Slack or 1.15
        local v73 = p_u_6.Gravity or 30
        if v_u_4 then
            v69 = p65:GetAttribute("DevBeltAnchor") or v69
            v70 = p65:GetAttribute("DevBeltPull") or v70
            v71 = p65:GetAttribute("DevBeltOut") or v71
            v72 = p65:GetAttribute("DevBeltSlack") or v72
            v73 = p65:GetAttribute("DevBeltGravity") or v73
        end
        local v74 = p65.CFrame
        local v75 = v74:PointToObjectSpace(p67)
        local v76 = v74:VectorToObjectSpace(p68).Unit
        local v77 = (v69 - v75).Magnitude * v72 / 25
        if not v_u_46 then
            local v78 = v75 + v76 * v71
            local v79 = v69 + v70
            for v80 = 1, 26 do
                local v81 = (v80 - 1) / 25
                local v82 = 1 - v81
                local v83 = v75 * (v82 * v82 * v82) + v78 * (v82 * 3 * v82 * v81) + v79 * (v82 * 3 * v81 * v81) + v69 * (v81 * v81 * v81)
                local v84 = v_u_45
                v_u_44[v80] = v83
                v84[v80] = v83
            end
            v_u_46 = true
            v_u_47 = v74.Rotation
        end
        if v_u_47 then
            local v85 = v74.Rotation:Inverse() * v_u_47
            for v86 = 3, 25 do
                v_u_44[v86] = v_u_44[v86]:Lerp(v85 * v_u_44[v86], 0.35)
                v_u_45[v86] = v_u_45[v86]:Lerp(v85 * v_u_45[v86], 0.35)
            end
        end
        v_u_47 = v74.Rotation
        local v87 = v_u_48
        local v88 = math.min(v87, 0.03333333333333333)
        local v89 = -v73
        local v90 = v74:VectorToObjectSpace((Vector3.new(0, v89, 0))) * (v88 * v88)
        local v91 = 0.9 ^ (v88 * 60)
        local v92 = v_u_49
        local v93 = math.min(v92, 3)
        v_u_49 = 0
        for v94 = 3, 25 do
            local v95 = v_u_44[v94]
            local v96 = (v95 - v_u_45[v94]) * v91
            v_u_45[v94] = v95
            if v93 > 0 then
                local v97 = 1 - (v94 - 3) / 23
                local v98 = math.random() - 0.5
                local v99 = math.random() - 0.5
                local v100 = math.random() - 0.5
                v96 = v96 + Vector3.new(v98, v99, v100) * (v97 * 0.012 * v93)
            end
            v_u_44[v94] = v95 + v96 + v90
        end
        local v101 = v_u_44
        local v102 = v_u_44
        local v103 = v_u_44
        local v104 = v75 + v76 * v77
        v101[1] = v75
        v102[2] = v104
        v103[26] = v69
        local v105 = v77 * 1.9
        for _ = 1, 12 do
            v_u_64(1, v77, false)
            v_u_64(2, v105, true)
        end
        for v106 = 2, 26 do
            local v107 = v74 * v_u_44[v106]
            v_u_42 = v_u_42 + 1
            v_u_40[v_u_42] = v107
            v_u_41[v_u_42] = v_u_42 == 1 and 0 or v_u_41[v_u_42 - 1] + (v107 - v_u_40[v_u_42 - 1]).Magnitude
        end
    end
    local function v_u_119(p109) -- name: at
        -- upvalues: (ref) v_u_42, (copy) v_u_40, (ref) v_u_43, (copy) v_u_41
        if p109 <= 0 or v_u_42 < 2 then
            local v110 = (v_u_40[2] - v_u_40[1]).Unit
            return v_u_40[1] + v110 * p109, v110
        end
        for v111 = v_u_43, v_u_42 do
            if p109 > v_u_41[v111] then
                continue
            end
            v_u_43 = v111
            local v112 = v_u_40[v111 - 1]
            local v113 = v_u_40[v111]
            local v114 = v_u_41[v111] - v_u_41[v111 - 1]
            local v115 = v114 <= 1e-6 and Vector3.new(1, 0, 0) or (v113 - v112) / v114
            return v112 + v115 * (p109 - v_u_41[v111 - 1]), v115
        end
        local v116 = v_u_40[v_u_42 - 1]
        local v117 = v_u_40[v_u_42]
        local v118 = (v117 - v116).Unit
        return v117 + v118 * (p109 - v_u_41[v_u_42]), v118
    end
    local function v_u_127(p120, p121, p122) -- name: unitFrame
        local v123 = -p121
        local v124 = p122 - v123 * p122:Dot(v123)
        if v124.Magnitude < 0.0001 then
            v124 = p122
        end
        local v125 = -v124.Unit
        local v126 = v125:Cross(v123)
        return CFrame.fromMatrix(p120, v123, v126, v125)
    end
    local v_u_128 = #v8
    local function v170(p129) -- name: update
        -- upvalues: (copy) v_u_7, (ref) v_u_48, (ref) v_u_30, (copy) p_u_5, (ref) v_u_38, (copy) v_u_23, (ref) v_u_46, (copy) v_u_19, (ref) v_u_36, (ref) v_u_35, (copy) p_u_6, (ref) v_u_39, (ref) v_u_31, (copy) v_u_29, (copy) v_u_13, (copy) v_u_18, (copy) v_u_20, (copy) v_u_108, (ref) v_u_32, (ref) v_u_33, (ref) v_u_34, (copy) v_u_127, (copy) v_u_119, (copy) v_u_12, (copy) v_u_128, (copy) v_u_15
        local v130 = workspace.CurrentCamera
        if v_u_7.Parent == nil or v130 == nil then
            return
        else
            v_u_48 = p129
            if v_u_30 == "Hidden" or not (p_u_5.IsDrawn() and p_u_5.IsFirstPerson()) then
                if v_u_38 ~= false then
                    v_u_38 = false
                    for _, v131 in v_u_23 do
                        v131.LocalTransparencyModifier = 1
                    end
                end
                v_u_46 = false
                return
            else
                if v_u_38 ~= true then
                    v_u_38 = true
                    for _, v132 in v_u_23 do
                        v132.LocalTransparencyModifier = 0
                    end
                end
                local v133 = v_u_7.CFrame
                local v134 = v133.LookVector
                local v135 = v133:VectorToWorldSpace(Vector3.new(-1, -0, -0))
                local v136 = v133 * CFrame.new(v_u_19)
                local v137 = os.clock()
                if v_u_36 < v_u_35 then
                    local v138 = v_u_35
                    local v139 = v_u_36 + p_u_6.RoundsPerSecond * 1.25 * p129
                    v_u_36 = math.min(v138, v139)
                end
                if v_u_30 == "Dropping" and v_u_39 then
                    local v140 = v137 - v_u_31
                    if v140 >= 0.45 then
                        v_u_30 = "Hidden"
                        if v_u_38 ~= false then
                            v_u_38 = false
                            for _, v141 in v_u_23 do
                                v141.LocalTransparencyModifier = 1
                            end
                        end
                    else
                        local v142 = -30 * v140 * v140
                        local v143 = Vector3.new(0, v142, 0) + v135 * (1.2 * v140)
                        for v144, v145 in v_u_39 do
                            v_u_29[v144] = v145 + v143
                        end
                        workspace:BulkMoveTo(v_u_23, v_u_29, Enum.BulkMoveMode.FireCFrameChanged)
                        return
                    end
                else
                    local v146 = v133 * v_u_13
                    local v147 = v133 * v_u_18
                    if v_u_30 == "Carried" then
                        v_u_108(v130, v133, v_u_20.Position, nil, Vector3.new(0, -1, 0))
                    elseif v_u_30 == "Seating" then
                        local v148 = v_u_32
                        local v149 = (v137 - v_u_31) / math.max(v148, 0.001)
                        local v150 = math.clamp(v149, 0, 1)
                        local v151 = 1 - (1 - v150) * (1 - v150)
                        local v152 = v_u_20.Position
                        local v153
                        if v151 < 0.5 then
                            v153 = v152:Lerp(v147, v151 * 2)
                        else
                            v153 = v147:Lerp(v146, (v151 - 0.5) * 2)
                        end
                        if (v153 - v147).Magnitude > 0.001 and v151 >= 0.5 then
                            v_u_108(v130, v133, v153, v147, v135)
                        else
                            v_u_108(v130, v133, v153, nil, v135)
                        end
                        if v150 >= 1 then
                            v_u_30 = "Seated"
                        end
                    else
                        v_u_108(v130, v133, v146, v147, v135)
                    end
                    local v154 = v_u_36
                    local v155 = math.floor(v154)
                    local v156 = v_u_36 - v155
                    local v157
                    if v_u_33 then
                        v157 = p_u_6.Count
                    else
                        local v158 = p_u_6.Count
                        local v159 = v_u_34 - v155
                        v157 = math.min(v158, v159)
                    end
                    local v160 = (v_u_30 == "Carried" or v_u_30 == "Seating") and 0 or v156
                    local v161 = v_u_127(v136.Position, -v135, v134)
                    for v162 = 1, p_u_6.Count do
                        if v162 <= v157 then
                            local v163, v164 = v_u_119((v162 - 1 - v160) * v_u_12)
                            local v165 = v_u_127(v163, v164, v134)
                            local v166 = (v162 - 1) * v_u_128
                            for v167 = 1, v_u_128 do
                                v_u_29[v166 + v167] = v165 * v_u_15[v167]
                            end
                        else
                            local v168 = (v162 - 1) * v_u_128
                            for v169 = 1, v_u_128 do
                                v_u_29[v168 + v169] = v161 * v_u_15[v169]
                            end
                        end
                    end
                    workspace:BulkMoveTo(v_u_23, v_u_29, Enum.BulkMoveMode.FireCFrameChanged)
                    return
                end
            end
        end
    end
    v_u_1:BindToRenderStep("AmmoBelt", Enum.RenderPriority.Camera.Value + 2, v170)
    return {
        ["Sync"] = function(_, p171) -- name: Sync
            -- upvalues: (ref) v_u_37, (ref) v_u_34, (ref) v_u_35, (ref) v_u_36, (ref) v_u_49
            if v_u_37 == nil or v_u_37 < p171 then
                v_u_34 = p171
                v_u_35 = 0
                v_u_36 = 0
            elseif p171 < v_u_37 then
                v_u_35 = v_u_35 + (v_u_37 - p171)
                v_u_49 = v_u_49 + (v_u_37 - p171)
            end
            v_u_37 = p171
        end,
        ["SetFull"] = function(_, p172) -- name: SetFull
            -- upvalues: (ref) v_u_33
            v_u_33 = p172
        end,
        ["Seat"] = function(_) -- name: Seat
            -- upvalues: (ref) v_u_30
            v_u_30 = "Seated"
        end,
        ["Carry"] = function(_) -- name: Carry
            -- upvalues: (ref) v_u_30, (ref) v_u_31, (ref) v_u_46
            v_u_30 = "Carried"
            v_u_31 = os.clock()
            v_u_46 = false
        end,
        ["SeatFromHand"] = function(_, p173) -- name: SeatFromHand
            -- upvalues: (ref) v_u_30, (ref) v_u_31, (ref) v_u_32
            v_u_30 = "Seating"
            v_u_31 = os.clock()
            v_u_32 = p173
        end,
        ["Drop"] = function(_) -- name: Drop
            -- upvalues: (ref) v_u_30, (ref) v_u_38, (ref) v_u_39, (copy) v_u_29, (ref) v_u_46, (ref) v_u_31
            if v_u_30 == "Seated" and v_u_38 then
                v_u_39 = table.clone(v_u_29)
                v_u_46 = false
                v_u_30 = "Dropping"
                v_u_31 = os.clock()
            else
                v_u_30 = "Hidden"
            end
        end,
        ["Hide"] = function(_) -- name: Hide
            -- upvalues: (ref) v_u_30
            v_u_30 = "Hidden"
        end,
        ["Destroy"] = function(_) -- name: Destroy
            -- upvalues: (ref) v_u_1, (copy) v_u_22, (copy) v_u_20
            v_u_1:UnbindFromRenderStep("AmmoBelt")
            v_u_22:Destroy()
            v_u_20:Destroy()
        end
    }
end
return v3
