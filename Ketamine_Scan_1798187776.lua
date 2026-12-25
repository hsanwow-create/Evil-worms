local v_u_1 = game:GetService("RunService")
local v2 = require(script.Parent.Parent.Config)
require(script.Parent.Parent.Types)
local v3 = require(script.Parent.Parent.Utils.Geometry)
local v_u_4 = require(script.Parent.Parent.Utils.LinearBVH)
local v_u_5 = require(script.Parent.Parent.Utils.Log)
local v_u_6 = require(script.Parent.State)
local v_u_7 = v_u_4.queryPoint
local v_u_8 = v3.isPointInShape
local v_u_9 = v_u_6.staticCFrames
local v_u_10 = v_u_6.staticHalfSizes
local v_u_11 = v_u_6.staticTypes
local v_u_12 = v_u_6.dynamicCFrames
local v_u_13 = v_u_6.dynamicHalfSizes
local v_u_14 = v_u_6.dynamicTypes
local v_u_15 = v_u_6.zoneIdToZoneObj
local v_u_16 = v_u_6.zoneAttachedObservers
local v_u_17 = v_u_6.autoSyncZones
local v_u_18 = v_u_6.observerPriorityMap
local v_u_19 = v_u_6.observerTrackingEntities
local v_u_20 = v_u_6.observerEnteredCallbacks
local v_u_21 = v_u_6.observerExitedCallbacks
local v_u_22 = v_u_6.observerTransitionedCallbacks
local v_u_23 = v_u_6.observerEnabled
local v_u_24 = v_u_6.observerSafety
local v_u_25 = v_u_6.observerPrecisionSq
local v_u_26 = v_u_6.observerUpdateRate
local v_u_27 = v_u_6.observerStaticCount
local v_u_28 = v_u_6.observerDynamicCount
local v_u_29 = v_u_6.entityToReference
local v_u_30 = v_u_6.entityData
local v_u_31 = v_u_6.entityToObservers
local v_u_32 = v_u_6.entityToGroups
local v_u_33 = v_u_6.groupToObservers
local v_u_34 = v_u_6.dirtyProfiles
local v_u_35 = v_u_6.dirtyTopology
local v_u_36 = v_u_6.staticTree
local v_u_37 = v_u_6.dynamicTree
local v_u_38 = nil
local v_u_39 = 0
local v_u_40 = nil
local v_u_41 = table.create(16)
local v_u_42 = table.create(16)
local v_u_43 = table.create(16)
local v_u_44 = nil
local v_u_45 = nil
local v_u_46 = v2.Scheduler.frameBudget
local v_u_47 = v2.Scheduler.autoSyncRate
local v_u_48 = 0
local v_u_49 = nil
local v_u_50 = v_u_6.bucketList
local v_u_51 = v_u_6.buckets
local v_u_52 = 1
local v_u_53 = {}
local v_u_54 = v2.Strategy.POS
local v_u_55 = v2.Strategy.PRIM
local v_u_56 = v2.Strategy.WORLD
local v_u_57 = v2.Strategy.CFRAME
local v_u_58 = v2.Strategy.TRANSFORM
local v_u_59 = v2.Strategy.PIVOT
local function v_u_82(p60) -- name: processProfileChange
    -- upvalues: (copy) v_u_32, (copy) v_u_31, (copy) v_u_33, (copy) v_u_25, (copy) v_u_26, (copy) v_u_30, (copy) v_u_51, (copy) v_u_50
    local v61 = v_u_32[p60]
    if v61 then
        local v62 = v_u_31[p60]
        if v62 then
            table.clear(v62)
        else
            v62 = {}
        end
        local v63 = (1 / 0)
        local v64 = 0
        for v65, _ in v61 do
            local v66 = v_u_33[v65]
            if not v66 then
                continue
            end
            for v67, _ in v66 do
                v62[v67] = true
                local v68 = v_u_25[v67]
                local v69 = v_u_26[v67]
                if v68 >= v63 then
                    v68 = v63
                end
                if v64 < v69 then
                    v64 = v69
                    v63 = v68
                else
                    v63 = v68
                end
            end
        end
        local v70 = v_u_30[p60]
        local v71 = v70.updateRate
        if v71 ~= v64 then
            if v71 and (v71 > 0 and v_u_51[v71]) then
                local v72 = v_u_51[v71]
                local v73 = v70.bucketIndex
                local v74 = #v72
                local v75 = v72[v74]
                if v73 ~= v74 then
                    v72[v73] = v75
                    if v_u_30[v75] then
                        v_u_30[v75].bucketIndex = v73
                    end
                end
                v72[v74] = nil
                if #v72 == 0 then
                    v_u_51[v71] = nil
                    local v76 = table.find(v_u_50, v71)
                    if v76 then
                        table.remove(v_u_50, v76)
                    end
                end
            end
            if v64 > 0 then
                if not v_u_51[v64] then
                    v_u_51[v64] = {}
                    local v77 = v_u_50
                    table.insert(v77, v64)
                    table.sort(v_u_50, function(p78, p79)
                        return p79 < p78
                    end)
                end
                local v80 = v_u_51[v64]
                local v81 = #v80 + 1
                v80[v81] = p60
                v70.bucketIndex = v81
            else
                v70.bucketIndex = 0
            end
            v70.updateRate = v64
        end
        if v64 > 0 then
            v70.precisionSq = v63
            v_u_31[p60] = v62
        else
            v_u_31[p60] = nil
        end
    else
        return
    end
end
local function v_u_89(p83) -- name: processTopologyChange
    -- upvalues: (copy) v_u_30, (copy) v_u_31, (copy) v_u_27, (copy) v_u_28
    local v84 = v_u_30[p83]
    if v84 then
        local v85 = false
        local v86 = false
        local v87 = v_u_31[p83]
        if v87 then
            for v88, _ in v87 do
                v85 = (v_u_27[v88] or 0) > 0 and true or v85
                v86 = (v_u_28[v88] or 0) > 0 and true or v86
                if not (v85 and v86) then
                    continue
                end
            end
        end
        v84.needsStatic = v85
        v84.needsDynamic = v86
    end
end
local function v_u_95(p90) -- name: processZoneHit
    -- upvalues: (copy) v_u_16, (ref) v_u_44, (copy) v_u_23, (copy) v_u_41, (copy) v_u_18, (ref) v_u_39, (copy) v_u_43, (copy) v_u_42, (ref) v_u_40, (ref) v_u_45
    local v91 = v_u_16[p90]
    if v91 then
        for _, v92 in v91 do
            if not v_u_44[v92] or v_u_23[v92] == false then
                continue
            end
            local v93 = v_u_41[v92]
            local v94 = v_u_18[v92] or 0
            if v93 then
                if v93 < v94 then
                    v_u_42[v92] = p90
                    v_u_41[v92] = v94
                    if v_u_40 >= v94 then
                        continue
                    end
                    v_u_40 = v94
                else
                    if v94 ~= v93 or v_u_45[v92] ~= p90 then
                        continue
                    end
                    v_u_42[v92] = p90
                end
            else
                v_u_39 = v_u_39 + 1
                v_u_43[v_u_39] = v92
                v_u_42[v92] = p90
                v_u_41[v92] = v94
                if v_u_40 >= v94 then
                    continue
                end
                v_u_40 = v94
            end
        end
    end
end
local function v_u_97(p96) -- name: queryCallbackStatic
    -- upvalues: (copy) v_u_8, (ref) v_u_38, (copy) v_u_9, (copy) v_u_10, (copy) v_u_11, (copy) v_u_95
    if v_u_8(v_u_38, v_u_9[p96], v_u_10[p96], v_u_11[p96]) then
        v_u_95(p96)
    end
end
local function v_u_99(p98) -- name: queryCallbackDynamic
    -- upvalues: (copy) v_u_8, (ref) v_u_38, (copy) v_u_12, (copy) v_u_13, (copy) v_u_14, (copy) v_u_95
    if v_u_8(v_u_38, v_u_12[p98], v_u_13[p98], v_u_14[p98]) then
        v_u_95(p98)
    end
end
local function v_u_107(p100, p101, p102, p103, p104) -- name: fireCallback
    if p104 then
        for _, v105 in p100 do
            task.spawn(v105, p101, p102, p103)
        end
    else
        for _, v106 in p100 do
            v106(p101, p102, p103)
        end
    end
end
local v_u_171 = {
    ["update"] = function(p108) -- name: update
        -- upvalues: (copy) v_u_34, (copy) v_u_30, (copy) v_u_82, (copy) v_u_35, (copy) v_u_89, (ref) v_u_47, (ref) v_u_48, (copy) v_u_17, (copy) v_u_12, (copy) v_u_6, (copy) v_u_171, (ref) v_u_46, (copy) v_u_50, (ref) v_u_52, (copy) v_u_51, (copy) v_u_53, (copy) v_u_54, (copy) v_u_56, (copy) v_u_57, (copy) v_u_58, (copy) v_u_55, (copy) v_u_59, (ref) v_u_44, (copy) v_u_31, (ref) v_u_45, (ref) v_u_38, (ref) v_u_39, (ref) v_u_40, (copy) v_u_7, (copy) v_u_37, (copy) v_u_99, (copy) v_u_36, (copy) v_u_97, (copy) v_u_41, (copy) v_u_19, (copy) v_u_21, (copy) v_u_24, (copy) v_u_15, (copy) v_u_29, (copy) v_u_107, (copy) v_u_43, (copy) v_u_42, (copy) v_u_20, (copy) v_u_22
        -- block 86
        local v109 = os.clock()
        for v110, _ in v_u_34 do
            v_u_34[v110] = nil
            if not v_u_30[v110] then
                continue
            end
            v_u_82(v110)
        end
        for v111, _ in v_u_35 do
            v_u_35[v111] = nil
            if not v_u_30[v111] then
                continue
            end
            v_u_89(v111)
        end
        if v_u_47 > 0 then
            local v112 = 1 / v_u_47
            v_u_48 = v_u_48 + p108
            if v112 <= v_u_48 then
                v_u_48 = 0
                local v113 = false
                for v114, v115 in v_u_17 do
                    local v116 = v115.reference
                    if not v116 then
                        continue
                    end
                    local v117 = v116:IsA("Attachment") and v116.WorldCFrame or v116.CFrame
                    if v_u_12[v114] == v117 then
                        continue
                    end
                    v_u_12[v114] = v117
                    v113 = true
                end
                if v113 then
                    v_u_6.pendingDynamicRebuild = true
                end
            end
        end
        v_u_171.rebuildTrees()
        if v_u_46 < os.clock() - v109 then
            return
        end
        local v118 = #v_u_50
        if v118 == 0 then
            return
        end
        if v118 < v_u_52 then
            v_u_52 = 1
        end
        local v119 = v_u_6.dynamicVersion
        local v120 = v_u_6.staticVersion
        local v121 = v_u_6.logicVersion
        local v122, v123, v124
        -- NumForInit
local v122, v123, v124 = 1, v118, 1
-- end NumForInit
        -- NumForNext
v122 = v122 + v124;
if v122 <= v123
-- end NumForNext
        ::l27::
        local v125 = v_u_50[v_u_52]
        v_u_52 = v_u_52 % v118 + 1
        local v126 = v_u_51[v125]
        local v127 = #v126
        if v127 == 0 then
            continue
        end
        local v128 = v127 * v125 * p108
        local v129 = math.ceil(v128)
        local v130 = math.clamp(v129, 1, v127)
        local v131 = v_u_53[v125] or 1
        local v132 = v127 < v131 and 1 or v131
        local v133 = 0
        local v134 = 32
        while v133 < v130 do
            local v135 = v126[v132]
            local v136 = v_u_30[v135]
            local v137 = nil
            local v138 = v136.strategy
            if v138 == v_u_54 then
                v137 = v135.Position
            elseif v138 == v_u_56 then
                v137 = v135.WorldPosition
            elseif v138 == v_u_57 then
                v137 = v135.CFrame.Position
            elseif v138 == v_u_58 then
                v137 = v135.Transform.Position
            elseif v138 == v_u_55 then
                local v139 = v135.PrimaryPart
                v137 = v139 and v139.Position or v135:GetPivot().Position
            elseif v138 == v_u_59 then
                v137 = v135:GetPivot().Position
            end
            local v140 = v136.needsStatic
            local v141 = v136.needsDynamic
            local v142 = false
            local v143
            if v136.logicVersion == v121 and (not v141 or v136.dynamicVersion == v119) and (not v140 or v136.staticVersion == v120) then
                local v144 = v136.lastPosition
                local v145 = v137.X - v144.X
                local v146 = v137.Y - v144.Y
                local v147 = v137.Z - v144.Z
                v143 = v145 * v145 + v146 * v146 + v147 * v147 >= v136.precisionSq and true or v142
            else
                v143 = true
            end
            if v143 then
                v136.lastPosition = v137
                v136.dynamicVersion = v119
                v136.logicVersion = v121
                v136.staticVersion = v120
                v_u_44 = v_u_31[v135]
                v_u_45 = v136.activeObserverMemberships
                v_u_38 = v137
                v_u_39 = 0
                v_u_40 = (-1 / 0)
                if v141 then
                    v_u_7(v_u_37, v137, v_u_99)
                end
                if v140 then
                    v_u_7(v_u_36, v137, v_u_97)
                end
                local v148 = v136.activeObserverMemberships
                for v149, v150 in v148 do
                    local v151 = v_u_41[v149]
                    if v151 and v_u_40 <= v151 then
                        continue
                    end
                    v148[v149] = nil
                    if v_u_19[v149] then
                        v_u_19[v149][v135] = nil
                    end
                    local v152 = v_u_21[v149]
                    if not v152 then
                        continue
                    end
                    local v153 = v_u_24[v149]
                    local v154 = v_u_15[v150]
                    v_u_107(v152, v_u_29[v135] or v135, v154, v135, v153)
                end
                for v155 = 1, v_u_39 do
                    local v156 = v_u_43[v155]
                    local v157 = v_u_41[v156]
                    local v158 = v_u_42[v156]
                    v_u_41[v156] = nil
                    v_u_42[v156] = nil
                    v_u_43[v155] = nil
                    if not v_u_19[v156] or v157 < v_u_40 then
                        continue
                    end
                    local v159 = v148[v156]
                    if v159 == v158 then
                        continue
                    end
                    v148[v156] = v158
                    local v160 = v_u_24[v156]
                    if v159 then
                        local v161 = v_u_22[v156]
                        if not v161 then
                            continue
                        end
                        local v162 = v_u_15[v158]
                        v_u_107(v161, v_u_29[v135] or v135, v162, v135, v160)
                    else
                        v_u_19[v156][v135] = true
                        local v163 = v_u_20[v156]
                        if not v163 then
                            continue
                        end
                        local v164 = v_u_15[v158]
                        v_u_107(v163, v_u_29[v135] or v135, v164, v135, v160)
                    end
                end
            end
            local v165 = v132 + 1
            v132 = v127 < v165 and 1 or v165
            v133 = v133 + 1
            v134 = v134 - 1
            if v134 ~= 0 then
                continue
            end
            if v_u_46 < os.clock() - v109 then
                break
            end
            v134 = 32
        end
        v_u_53[v125] = v132
        if v_u_46 >= os.clock() - v109 then
            break
        end
        return
        -- block 28
        return
        -- block 85
        goto l27
    end,
    ["setEnabled"] = function(p166) -- name: setEnabled
        -- upvalues: (ref) v_u_49, (copy) v_u_1, (copy) v_u_171
        if p166 then
            if not v_u_49 then
                v_u_49 = v_u_1.PostSimulation:Connect(v_u_171.update)
                return
            end
        elseif v_u_49 then
            v_u_49:Disconnect()
            v_u_49 = nil
        end
    end,
    ["setAutoSyncRate"] = function(p167) -- name: setAutoSyncRate
        -- upvalues: (ref) v_u_47
        if p167 <= 0 then
            v_u_47 = 0
        else
            v_u_47 = p167
        end
    end,
    ["setFrameBudget"] = function(p168) -- name: setFrameBudget
        -- upvalues: (copy) v_u_5, (ref) v_u_46
        if p168 <= 0 then
            v_u_5.fatal("frameBudget must be greater than 0.", nil)
        end
        v_u_46 = p168
    end,
    ["rebuildTrees"] = function() -- name: rebuildTrees
        -- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_37, (copy) v_u_12, (copy) v_u_13, (copy) v_u_36, (copy) v_u_9, (copy) v_u_10
        if v_u_6.pendingDynamicRebuild then
            v_u_4.build(v_u_37, v_u_12, v_u_13)
            v_u_6.pendingDynamicRebuild = false
            local v169 = v_u_6
            v169.dynamicVersion = v169.dynamicVersion + 1
        end
        if v_u_6.pendingStaticRebuild then
            v_u_4.build(v_u_36, v_u_9, v_u_10)
            v_u_6.pendingStaticRebuild = false
            local v170 = v_u_6
            v170.staticVersion = v170.staticVersion + 1
        end
    end
}
v_u_171.setEnabled(v2.Scheduler.enabled)
return v_u_171
