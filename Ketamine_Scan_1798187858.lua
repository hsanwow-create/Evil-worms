local v_u_1 = game:GetService("GuiService")
local v_u_2 = game:GetService("LogService")
local v_u_3 = game:GetService("MarketplaceService")
local v_u_4 = game:GetService("Players")
local v_u_5 = game:GetService("ReplicatedStorage")
local v_u_6 = game:GetService("RunService")
local v_u_7 = game:GetService("SoundService")
local v_u_8 = game:GetService("Stats")
local v_u_9 = game:GetService("UserInputService")
local v_u_10 = v_u_5:WaitForChild("Services")
local v11 = v_u_5:WaitForChild("WormSwarm")
local v_u_12 = require(v11:WaitForChild("BenchHooks"))
local v_u_13 = require(v11:WaitForChild("SpikeLog"))
local v_u_14 = require(v11:WaitForChild("Config"))
local v_u_15 = require(script.Parent:WaitForChild("BenchStats"))
local v_u_16 = require(script.Parent:WaitForChild("RenderProbe"))
local v_u_17 = require(script.Parent:WaitForChild("BenchProfile"))
local v_u_18 = require(v_u_10:WaitForChild("RoundService"):WaitForChild("RoundPackets"))
local v_u_19 = v_u_4.LocalPlayer
local v_u_20 = os.clock()
local v_u_21 = {}
local v_u_22 = {
    "RenderCPUFrameTime",
    "RenderGPUFrameTime",
    "FrameTime",
    "HeartbeatTimeMs",
    "PhysicsStepTimeMs",
    "SceneDrawcallCount",
    "SceneTriangleCount",
    "ShadowsDrawcallCount",
    "ShadowsTriangleCount",
    "UI2DDrawcallCount",
    "UI2DTriangleCount",
    "InstanceCount",
    "PrimitivesCount",
    "MovingPrimitivesCount",
    "ContactsCount",
    "DataReceiveKbps",
    "DataSendKbps"
}
local v_u_23 = {
    "Attachment",
    "ParticleEmitter",
    "Beam",
    "Trail",
    "Sound",
    "PointLight",
    "SpotLight",
    "SurfaceLight",
    "MeshPart",
    "Part",
    "UnionOperation",
    "Model",
    "Bone",
    "Decal",
    "Texture",
    "Highlight",
    "BillboardGui",
    "SurfaceGui",
    "Tool",
    "Animator"
}
local v_u_24 = {
    "Weapons",
    "Shop",
    "Skins",
    "Settings",
    "Daily",
    "Missions",
    "Mail"
}
local v_u_25 = nil
local v_u_26 = nil
local v_u_27 = nil
local v_u_28 = nil
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = {}
local v_u_32 = os.clock()
local v_u_33 = true
local v_u_34 = {}
local v_u_35 = {}
function v_u_21.Listen(p36) -- name: Listen
    -- upvalues: (copy) v_u_35
    local v37 = v_u_35
    table.insert(v37, p36)
end
function v_u_21.Call(...) -- name: Call
    -- upvalues: (ref) v_u_26, (copy) v_u_5
    if v_u_26 == nil then
        local v38 = v_u_5:FindFirstChild("BenchRemotes")
        if v38 then
            v38 = v38:FindFirstChild("Call")
        end
        v_u_26 = v38
        if v_u_26 == nil then
            return nil
        end
    end
    local v39 = v_u_26
    local v40 = v39.InvokeServer
    local v41, v42 = pcall(v40, v39, ...)
    if v41 then
        return v42
    else
        return nil
    end
end
function v_u_21.IsRecording() -- name: IsRecording
    -- upvalues: (ref) v_u_29
    local v43
    if v_u_29 == nil then
        v43 = false
    else
        v43 = v_u_29.mode ~= "round"
    end
    return v43
end
function v_u_21.Elapsed() -- name: Elapsed
    -- upvalues: (ref) v_u_29
    return not v_u_29 and 0 or os.clock() - v_u_29.t0
end
local function v_u_50(p44, p45) -- name: event
    -- upvalues: (ref) v_u_29
    local v46 = v_u_29
    if v46 == nil then
        return
    elseif #v46.events >= 3000 then
        v46.eventsDropped = v46.eventsDropped + 1
    else
        local v47 = v46.events
        local v48 = {}
        local v49 = (os.clock() - v46.t0) * 100
        __set_list(v48, 1, {math.round(v49) / 100, p44, p45})
        table.insert(v47, v48)
    end
end
local function v_u_56(p51) -- name: classLine
    local v52 = {}
    for v53, v54 in p51 do
        local v55 = v53 .. "=" .. v54
        table.insert(v52, v55)
    end
    table.sort(v52)
    return table.concat(v52, " ")
end
local function v_u_57() -- name: container
    return workspace:FindFirstChild("WormSwarm_Local")
end
local function v_u_61() -- name: graphicsLevel
    local v58, v_u_59 = pcall(function()
        return UserSettings():GetService("UserGameSettings")
    end)
    if not v58 then
        v_u_59 = nil
    end
    if v_u_59 then
        local v60
        v60, v_u_59 = pcall(function()
            -- upvalues: (copy) v_u_59
            return v_u_59.SavedQualityLevel
        end)
        if not v60 then
            v_u_59 = nil
        end
    end
    return not v_u_59 and -1 or v_u_59.Value
end
local function v_u_65() -- name: names
    -- upvalues: (copy) v_u_4
    local v62 = {}
    for _, v63 in v_u_4:GetPlayers() do
        v62[v63.Name] = "<player>"
        v62[v63.DisplayName] = "<player>"
        local v64 = v63.UserId
        v62[tostring(v64)] = "<id>"
    end
    return v62
end
local function v_u_89(p66) -- name: deviceInfo
    -- upvalues: (copy) v_u_19, (copy) v_u_9, (copy) v_u_1, (copy) v_u_6, (copy) v_u_14
    local v67 = workspace.CurrentCamera
    local v68, v_u_69 = pcall(function()
        return UserSettings():GetService("UserGameSettings")
    end)
    if not v68 then
        v_u_69 = nil
    end
    local function v70()
        -- upvalues: (ref) v_u_19
        return v_u_19.LocaleId
    end
    local v71, v72 = pcall(v70)
    if not v71 then
        v72 = nil
    end
    local v73 = {}
    local v74
    if p66 then
        v74 = nil
    else
        v74 = v_u_19.UserId
    end
    v73.userId = v74
    local v75
    if p66 then
        v75 = nil
    else
        v75 = v_u_19.Name
    end
    v73.name = v75
    v73.touch = v_u_9.TouchEnabled
    v73.keyboard = v_u_9.KeyboardEnabled
    v73.mouse = v_u_9.MouseEnabled
    v73.gamepad = v_u_9.GamepadEnabled
    v73.vr = v_u_9.VREnabled
    v73.tenFoot = v_u_1:IsTenFootInterface()
    local function v76()
        -- upvalues: (ref) v_u_9
        return v_u_9.PreferredInput
    end
    local v77, v78 = pcall(v76)
    if not v77 then
        v78 = nil
    end
    v73.preferredInput = v78
    v73.viewport = v67 and { v67.ViewportSize.X, v67.ViewportSize.Y } or nil
    local v79
    if v67 then
        v79 = v67.FieldOfView
    else
        v79 = nil
    end
    v73.fov = v79
    local v80
    if v_u_69 then
        local v81
        v81, v80 = pcall(function()
            -- upvalues: (copy) v_u_69
            return v_u_69.SavedQualityLevel
        end)
        if not v81 then
            v80 = nil
        end
    else
        v80 = nil
    end
    v73.savedQuality = v80
    local v82, v83 = pcall(function()
        return settings().Rendering.GraphicsMode
    end)
    if not v82 then
        v83 = nil
    end
    v73.graphicsMode = v83
    local v84, v85 = pcall(function()
        return settings().Rendering.QualityLevel
    end)
    if not v84 then
        v85 = nil
    end
    v73.renderQuality = v85
    local v86, v87 = pcall(function()
        return version()
    end)
    if not v86 then
        v87 = nil
    end
    v73.engine = v87
    v73.studio = v_u_6:IsStudio()
    if p66 and type(v72) == "string" then
        v72 = string.match(v72, "^%a+")
    end
    v73.locale = v72
    local v88 = workspace:FindFirstChild("WormSwarm_Local")
    if v88 then
        v88 = workspace:FindFirstChild("WormSwarm_Local"):GetAttribute("Quality")
    end
    v73.swarmQuality = v88
    v73.detailSetting = v_u_19:GetAttribute("Setting_Detail")
    v73.maxWorms = v_u_14.WormCount
    return v73
end
local function v_u_98() -- name: snapshot
    -- upvalues: (copy) v_u_19, (copy) v_u_15, (copy) v_u_7, (copy) v_u_57
    local v90 = v_u_19:FindFirstChildOfClass("PlayerGui")
    local v91 = 0
    if v90 then
        for _, v92 in v90:GetChildren() do
            if not (v92:IsA("ScreenGui") and v92.Enabled) then
                continue
            end
            v91 = v91 + 1
        end
    end
    local v93, v94 = v_u_15.MemoryTags()
    local v95 = {}
    for v96, v97 in v93 do
        v95[v97] = v94[v96]
    end
    return {
        ["workspace"] = v_u_15.Census(workspace),
        ["playerGui"] = v90 and #v90:GetDescendants() or 0,
        ["screenGuisEnabled"] = v91,
        ["soundService"] = #v_u_7:GetDescendants(),
        ["memoryMb"] = v_u_15.TotalMemoryMb(),
        ["luaHeapMb"] = gcinfo() / 1024,
        ["memoryTags"] = v95,
        ["swarmAttributes"] = v_u_15.Attributes(v_u_57())
    }
end
local function v_u_108() -- name: snapshotLight
    -- upvalues: (copy) v_u_15, (copy) v_u_8, (copy) v_u_57
    local v99, v100 = v_u_15.MemoryTags()
    local v101 = {}
    for v102, v103 in v99 do
        v101[v103] = v100[v102]
    end
    local v104 = {
        ["light"] = true,
        ["memoryMb"] = nil,
        ["luaHeapMb"] = nil,
        ["instanceCount"] = nil,
        ["memoryTags"] = nil,
        ["swarmAttributes"] = nil,
        ["memoryMb"] = v_u_15.TotalMemoryMb(),
        ["luaHeapMb"] = gcinfo() / 1024
    }
    local function v105()
        -- upvalues: (ref) v_u_8
        return v_u_8.InstanceCount
    end
    local v106, v107 = pcall(v105)
    if not v106 then
        v107 = nil
    end
    v104.instanceCount = v107
    v104.memoryTags = v101
    v104.swarmAttributes = v_u_15.Attributes(v_u_57())
    return v104
end
local function v_u_113(p109) -- name: cols
    local v110 = {
        "t",
        "fps",
        "frameAvg",
        "frameMax",
        "framesOver33",
        "framesOver50",
        "drawAvg",
        "drawMax",
        "visible",
        "drawn",
        "culled",
        "pendingShow",
        "quality",
        "snapKBps",
        "snapPackets",
        "remoteInKB",
        "packetsIn",
        "pingMs",
        "memMb",
        "luaHeapMb"
    }
    for _, v111 in p109 do
        table.insert(v110, v111)
    end
    for _, v112 in {
        "adds",
        "removes",
        "camX",
        "camY",
        "camZ",
        "life",
        "focused",
        "menu",
        "inputAgo",
        "graphics",
        "selfMs",
        "parkedGroups",
        "groupMoves",
        "probe",
        "fov",
        "drawnLt60",
        "drawn60to90",
        "drawn90to130",
        "drawnGe130",
        "changeFrames",
        "bossMs",
        "bossMaxMs",
        "buildMs"
    } do
        table.insert(v110, v112)
    end
    return v110, {
        ["t"] = "first",
        ["frameMax"] = "max",
        ["drawMax"] = "max",
        ["framesOver33"] = "sum",
        ["framesOver50"] = "sum",
        ["adds"] = "sum",
        ["removes"] = "sum",
        ["quality"] = "max",
        ["life"] = "last",
        ["focused"] = "min",
        ["camX"] = "last",
        ["camY"] = "last",
        ["camZ"] = "last",
        ["menu"] = "last",
        ["inputAgo"] = "max",
        ["graphics"] = "last",
        ["parkedGroups"] = "last",
        ["groupMoves"] = "sum",
        ["probe"] = "max",
        ["fov"] = "last",
        ["changeFrames"] = "sum",
        ["bossMaxMs"] = "max"
    }
end
local v_u_114 = nil
local function v_u_221(p115) -- name: sample
    -- upvalues: (copy) v_u_14, (copy) v_u_12, (copy) v_u_19, (copy) v_u_15, (copy) v_u_8, (copy) v_u_24, (copy) v_u_31, (ref) v_u_32, (copy) v_u_61, (copy) v_u_23, (ref) v_u_28, (ref) v_u_114
    local v116 = p115.acc
    local v117 = #p115.series.cols
    local v118 = table.create(v117, 0)
    local v119 = 0
    local v120 = v116.frames
    local v121 = math.max(v120, 1)
    p115.lastAvg = v116.dtSum / v121
    local v122 = v116.frames
    local v123 = v116.time
    local v124 = v122 / math.max(v123, 0.001)
    local v125 = os.clock() - p115.t0
    local v126 = math.round(v125)
    v119 = v119 + 1
    v118[v119] = (type(v126) ~= "number" or v126 ~= v126) and -1 or v126
    v119 = v119 + 1
    v118[v119] = (type(v124) ~= "number" or v124 ~= v124) and -1 or v124
    local v127 = v116.dtSum / v121
    v119 = v119 + 1
    v118[v119] = (type(v127) ~= "number" or v127 ~= v127) and -1 or v127
    local v128 = v116.dtMax
    v119 = v119 + 1
    v118[v119] = (type(v128) ~= "number" or v128 ~= v128) and -1 or v128
    local v129 = v116.over33
    v119 = v119 + 1
    v118[v119] = (type(v129) ~= "number" or v129 ~= v129) and -1 or v129
    local v130 = v116.over50
    v119 = v119 + 1
    v118[v119] = (type(v130) ~= "number" or v130 ~= v130) and -1 or v130
    local v131 = v116.drawFrames <= 0 and 0 or v116.drawSum / v116.drawFrames
    v119 = v119 + 1
    v118[v119] = (type(v131) ~= "number" or v131 ~= v131) and -1 or v131
    local v132 = v116.drawMax
    v119 = v119 + 1
    v118[v119] = (type(v132) ~= "number" or v132 ~= v132) and -1 or v132
    local v133 = workspace:FindFirstChild("WormSwarm_Local")
    local v134
    if v133 then
        v134 = v133:GetAttribute("VisibleWorms")
    else
        v134 = v133
    end
    v119 = v119 + 1
    v118[v119] = (type(v134) ~= "number" or v134 ~= v134) and -1 or v134
    local v135
    if v133 then
        v135 = v133:GetAttribute("DrawnWorms")
    else
        v135 = v133
    end
    v119 = v119 + 1
    v118[v119] = (type(v135) ~= "number" or v135 ~= v135) and -1 or v135
    local v136
    if v133 then
        v136 = v133:GetAttribute("CulledWorms")
    else
        v136 = v133
    end
    v119 = v119 + 1
    v118[v119] = (type(v136) ~= "number" or v136 ~= v136) and -1 or v136
    local v137
    if v133 then
        v137 = v133:GetAttribute("PendingShow")
    else
        v137 = v133
    end
    v119 = v119 + 1
    v118[v119] = (type(v137) ~= "number" or v137 ~= v137) and -1 or v137
    local v138 = workspace:FindFirstChild("WormSwarm_Local")
    if v138 then
        v138 = v138:GetAttribute("Quality")
    end
    for v141, v140 in v_u_14.Quality do
        if v140.Name ~= v138 then
            continue
        end
    end
    local v141 = 0
    v119 = v119 + 1
    v118[v119] = (type(v141) ~= "number" or v141 ~= v141) and -1 or v141
    local v142
    if v133 then
        v142 = v133:GetAttribute("NetKBps")
    else
        v142 = v133
    end
    v119 = v119 + 1
    v118[v119] = (type(v142) ~= "number" or v142 ~= v142) and -1 or v142
    local v143
    if v133 then
        v143 = v133:GetAttribute("PacketsPerSec")
    else
        v143 = v133
    end
    v119 = v119 + 1
    v118[v119] = (type(v143) ~= "number" or v143 ~= v143) and -1 or v143
    local v144 = 0
    local v145 = 0
    local v146 = v_u_12.Net
    if v146 then
        for v147, v148 in v146 do
            local v149 = p115.netTotals[v147]
            if v149 == nil then
                v149 = {
                    0,
                    0,
                    0,
                    0
                }
                p115.netTotals[v147] = v149
            end
            v149[1] = v149[1] + v148[1]
            v149[2] = v149[2] + v148[2]
            if v148[2] > v149[3] then
                v149[3] = v148[2]
            end
            if v148[1] > v149[4] then
                v149[4] = v148[1]
            end
            if v147 == "(remote in)" then
                v144 = v144 + v148[2]
            elseif string.sub(v147, 1, 3) == "in " then
                v145 = v145 + v148[1]
            end
            v148[1] = 0
            v148[2] = 0
        end
    end
    local v150 = v144 / 1024
    v119 = v119 + 1
    v118[v119] = (type(v150) ~= "number" or v150 ~= v150) and -1 or v150
    v119 = v119 + 1
    v118[v119] = (type(v145) ~= "number" or v145 ~= v145) and -1 or v145
    local function v151()
        -- upvalues: (ref) v_u_19
        return v_u_19:GetNetworkPing()
    end
    local v152, v153 = pcall(v151)
    if not v152 then
        v153 = nil
    end
    local v154 = (v153 or 0) * 2000
    v119 = v119 + 1
    v118[v119] = (type(v154) ~= "number" or v154 ~= v154) and -1 or v154
    local v155 = v_u_15.TotalMemoryMb()
    v119 = v119 + 1
    v118[v119] = (type(v155) ~= "number" or v155 ~= v155) and -1 or v155
    local v156 = gcinfo() / 1024
    v119 = v119 + 1
    v118[v119] = (type(v156) ~= "number" or v156 ~= v156) and -1 or v156
    for _, v157 in p115.statNames do
        local v158 = v_u_8[v157]
        v119 = v119 + 1
        v118[v119] = (type(v158) ~= "number" or v158 ~= v158) and -1 or v158
    end
    local v159 = v116.adds
    v119 = v119 + 1
    v118[v119] = (type(v159) ~= "number" or v159 ~= v159) and -1 or v159
    local v160 = v116.removes
    v119 = v119 + 1
    v118[v119] = (type(v160) ~= "number" or v160 ~= v160) and -1 or v160
    local v161 = workspace.CurrentCamera
    local v162 = not v161 and Vector3.new(0, 0, 0) or v161.CFrame.Position
    local v163 = v162.X
    local v164 = math.round(v163)
    v119 = v119 + 1
    v118[v119] = (type(v164) ~= "number" or v164 ~= v164) and -1 or v164
    local v165 = v162.Y
    local v166 = math.round(v165)
    v119 = v119 + 1
    v118[v119] = (type(v166) ~= "number" or v166 ~= v166) and -1 or v166
    local v167 = v162.Z
    local v168 = math.round(v167)
    v119 = v119 + 1
    v118[v119] = (type(v168) ~= "number" or v168 ~= v168) and -1 or v168
    local v169
    if v_u_19:GetAttribute("Ghost") == true then
        v169 = 2
    else
        local v170 = v_u_19.Character
        if v170 == nil then
            v169 = 0
        else
            local v171 = v170:FindFirstChildOfClass("Humanoid")
            v169 = v171 and v171.Health <= 0 and 3 or (v170:GetAttribute("Ghost") and 2 or 1)
        end
    end
    v119 = v119 + 1
    v118[v119] = (type(v169) ~= "number" or v169 ~= v169) and -1 or v169
    local v172 = p115.focused and 1 or 0
    v119 = v119 + 1
    v118[v119] = (type(v172) ~= "number" or v172 ~= v172) and -1 or v172
    for v175, v174 in v_u_24 do
        if not v_u_31[v174] then
            continue
        end
    end
    local v175 = 0
    local v176 = os.clock() - v_u_32
    local v177 = math.round(v176)
    local v178 = math.min(v177, 600)
    local v179 = v_u_61()
    v119 = v119 + 1
    v118[v119] = (type(v175) ~= "number" or v175 ~= v175) and -1 or v175
    v119 = v119 + 1
    v118[v119] = (type(v178) ~= "number" or v178 ~= v178) and -1 or v178
    v119 = v119 + 1
    v118[v119] = (type(v179) ~= "number" or v179 ~= v179) and -1 or v179
    local v180 = v116.self * 1000
    v119 = v119 + 1
    v118[v119] = (type(v180) ~= "number" or v180 ~= v180) and -1 or v180
    local v181 = (v133 and (v133:GetAttribute("GroupUnparks") or 0) or 0) + (v133 and (v133:GetAttribute("GroupParks") or 0) or 0)
    if v133 then
        v133 = v133:GetAttribute("ParkedGroups")
    end
    v119 = v119 + 1
    v118[v119] = (type(v133) ~= "number" or v133 ~= v133) and -1 or v133
    local v182 = v181 - (p115.lastGroupMoves or v181)
    v119 = v119 + 1
    v118[v119] = (type(v182) ~= "number" or v182 ~= v182) and -1 or v182
    p115.lastGroupMoves = v181
    local v183 = v116.probe or 0
    v119 = v119 + 1
    v118[v119] = (type(v183) ~= "number" or v183 ~= v183) and -1 or v183
    local v184
    if v161 then
        local v185 = v161.FieldOfView
        v184 = math.round(v185)
    else
        v184 = nil
    end
    v119 = v119 + 1
    v118[v119] = (type(v184) ~= "number" or v184 ~= v184) and -1 or v184
    local v186 = v116.drawFrames
    local v187 = math.max(v186, 1)
    local v188 = v116.band
    for v189 = 1, 4 do
        local v190 = v188[v189] / v187 * 10
        local v191 = math.round(v190) / 10
        v119 = v119 + 1
        v118[v119] = (type(v191) ~= "number" or v191 ~= v191) and -1 or v191
    end
    v188[1] = 0
    v188[2] = 0
    v188[3] = 0
    v188[4] = 0
    local v192 = v116.changeFrames
    v119 = v119 + 1
    v118[v119] = (type(v192) ~= "number" or v192 ~= v192) and -1 or v192
    local v193 = v_u_12.Time
    local v194
    if v193 then
        v194 = v193.boss
    else
        v194 = v193
    end
    local v195
    if v193 then
        v195 = v193.build
    else
        v195 = v193
    end
    local v196 = not v194 and 0 or v194[1] / v121
    v119 = v119 + 1
    v118[v119] = (type(v196) ~= "number" or v196 ~= v196) and -1 or v196
    local v197 = not v194 and 0 or v194[2]
    v119 = v119 + 1
    v118[v119] = (type(v197) ~= "number" or v197 ~= v197) and -1 or v197
    local v198 = not v195 and 0 or v195[1] / v121
    v119 = v119 + 1
    v118[v119] = (type(v198) ~= "number" or v198 ~= v198) and -1 or v198
    if v193 then
        table.clear(v193)
    end
    p115.selfTotal = p115.selfTotal + v116.self
    local v199 = p115.selfMax
    local v200 = v116.self
    p115.selfMax = math.max(v199, v200)
    v_u_15.Push(p115.series, v118)
    local v201 = p115.qualityTime
    v201.swarm[tostring(v141)] = (v201.swarm[tostring(v141)] or 0) + p115.rowSeconds
    v201.graphics[tostring(v179)] = (v201.graphics[tostring(v179)] or 0) + p115.rowSeconds
    p115.slow = p115.slow + 1
    if p115.slow >= 5 then
        p115.slow = 0
        local v202 = {}
        local v203 = os.clock() - p115.t0
        __set_list(v202, 1, {(math.round(v203))})
        for _, v204 in v_u_23 do
            local v205 = p115.byClass[v204] or 0
            table.insert(v202, v205)
        end
        local v206 = {
            0,
            0,
            0,
            0,
            0
        }
        for v207 in p115.sets.ParticleEmitter do
            if not v207.Enabled then
                continue
            end
            v206[1] = v206[1] + 1
        end
        for v208 in p115.sets.Beam do
            if not v208.Enabled then
                continue
            end
            v206[2] = v206[2] + 1
        end
        for v209 in p115.sets.Trail do
            if not v209.Enabled then
                continue
            end
            v206[3] = v206[3] + 1
        end
        for v210 in p115.sets.Light do
            if not v210.Enabled then
                continue
            end
            v206[4] = v206[4] + 1
        end
        local v211 = 0
        for v212 in p115.sets.Sound do
            v211 = v211 + 1
            if not v212.IsPlaying then
                continue
            end
            v206[5] = v206[5] + 1
        end
        for _, v213 in v206 do
            table.insert(v202, v213)
        end
        table.insert(v202, v211)
        v_u_15.Push(p115.fx, v202)
        local v214, v215 = v_u_15.MemoryTags()
        if p115.mem == nil then
            local v216 = { "t" }
            for _, v217 in v214 do
                table.insert(v216, v217)
            end
            p115.mem = v_u_15.Series(v216, {
                ["t"] = "first"
            }, 720, 5 * p115.rowSeconds)
        end
        local v218 = os.clock() - p115.t0
        local v219 = math.round(v218)
        table.insert(v215, 1, v219)
        v_u_15.Push(p115.mem, v215)
    end
    if p115.mode == "round" then
        local v220 = v_u_28
        if v220 and p115.pulse then
            v220:FireServer(p115.token, math.round(v124), math.round(v155), v175)
        end
        if os.clock() - p115.lastSend >= p115.every and not p115.sending then
            p115.lastSend = os.clock()
            task.spawn(v_u_114, p115, false)
        end
    end
    v116.frames = 0
    v116.time = 0
    v116.dtSum = 0
    v116.dtMax = 0
    v116.over33 = 0
    v116.over50 = 0
    v116.drawFrames = 0
    v116.drawSum = 0
    v116.drawMax = 0
    v116.adds = 0
    v116.removes = 0
    v116.self = 0
    v116.probe = nil
    v116.changeFrames = 0
end
local v_u_222 = {
    ["ParticleEmitter"] = "ParticleEmitter",
    ["Beam"] = "Beam",
    ["Trail"] = "Trail",
    ["Sound"] = "Sound",
    ["PointLight"] = "Light",
    ["SpotLight"] = "Light",
    ["SurfaceLight"] = "Light"
}
local function v_u_230(p223, p224) -- name: onAdded
    -- upvalues: (ref) v_u_29, (copy) v_u_222
    local v225 = v_u_29
    if v225 ~= nil then
        local v226 = os.clock()
        v225.byClass[p224] = (v225.byClass[p224] or 0) + 1
        local v227 = v225.acc
        v227.adds = v227.adds + 1
        local v228 = v_u_222[p224]
        if v228 then
            v225.sets[v228][p223] = true
        end
        local v229 = v225.acc
        v229.self = v229.self + (os.clock() - v226)
    end
end
local function v_u_238(p231, p232) -- name: onRemoving
    -- upvalues: (ref) v_u_29, (copy) v_u_222
    local v233 = v_u_29
    if v233 ~= nil then
        local v234 = os.clock()
        v233.byClass[p232] = (v233.byClass[p232] or 0) - 1
        local v235 = v233.acc
        v235.removes = v235.removes + 1
        local v236 = v_u_222[p232]
        if v236 then
            v233.sets[v236][p231] = nil
        end
        local v237 = v233.acc
        v237.self = v237.self + (os.clock() - v234)
    end
end
local function v_u_257(p239) -- name: preRender
    -- upvalues: (ref) v_u_29, (copy) v_u_15, (copy) v_u_16, (copy) v_u_19, (copy) v_u_24, (copy) v_u_31, (ref) v_u_32, (copy) v_u_221
    local v240 = v_u_29
    if v240 ~= nil then
        local v241 = os.clock()
        local v242 = p239 * 1000
        local v243 = v240.acc
        v243.frames = v243.frames + 1
        v243.time = v243.time + p239
        v243.dtSum = v243.dtSum + v242
        if v243.dtMax < v242 then
            v243.dtMax = v242
        end
        if v242 > 33.4 then
            v243.over33 = v243.over33 + 1
        end
        if v242 > 50 then
            v243.over50 = v243.over50 + 1
        end
        v_u_15.Add(v240.hist.frame, v242)
        if v_u_16.Active() then
            local v244 = v_u_16.Step
            local v245 = v240.focused
            if v245 then
                v245 = false
                local v246
                if v_u_19:GetAttribute("Ghost") == true then
                    v246 = 2
                else
                    local v247 = v_u_19.Character
                    if v247 == nil then
                        v246 = 0
                    else
                        local v248 = v247:FindFirstChildOfClass("Humanoid")
                        v246 = v248 and v248.Health <= 0 and 3 or (v247:GetAttribute("Ghost") and 2 or 1)
                    end
                end
                if v246 == 0 then
                    v245 = false
                    for v251, v250 in v_u_24 do
                        if not v_u_31[v250] then
                            continue
                        end
                    end
                    local v251 = 0
                    if v251 == 0 then
                        if os.clock() - v_u_32 >= 3 then
                            if workspace:GetAttribute("MapLoading") == nil then
                                v245 = true
                            else
                                v245 = false
                            end
                        else
                            v245 = false
                        end
                    end
                end
            end
            v244(v245)
        end
        local v252 = v_u_16.Current()
        if v243.probe == nil then
            v243.probe = v252
        elseif v243.probe ~= v252 then
            v243.probe = -2
        end
        v243.self = v243.self + (os.clock() - v241)
        if v243.time >= v240.rowSeconds then
            local v253 = os.clock()
            local v254 = v_u_221
            local v255, v256 = pcall(v254, v240)
            if not (v255 or v240.sampleError) then
                v240.sampleError = tostring(v256)
                warn("[Bench] client sample failed: " .. tostring(v256))
            end
            v243.time = 0
            v240.sampleTotal = v240.sampleTotal + (os.clock() - v253)
            v240.samples = v240.samples + 1
        end
    end
end
local function v_u_266(p258, p259, p260, p261, p262) -- name: drawHook
    -- upvalues: (ref) v_u_29, (copy) v_u_15
    local v263 = v_u_29
    if v263 ~= nil then
        local v264 = v263.acc
        local v265 = v264.band
        v265[1] = v265[1] + (p259 or 0)
        v265[2] = v265[2] + (p260 or 0)
        v265[3] = v265[3] + (p261 or 0)
        v265[4] = v265[4] + (p262 or 0)
        v264.drawFrames = v264.drawFrames + 1
        v264.drawSum = v264.drawSum + p258
        if v264.drawMax < p258 then
            v264.drawMax = p258
        end
        v_u_15.Add(v263.hist.draw, p258)
        v263.lastDraw = p258
    end
end
local function v_u_275(p267) -- name: tallyHook
    -- upvalues: (ref) v_u_29
    local v268 = v_u_29
    if v268 ~= nil then
        local v269 = os.clock()
        local v270 = v268.acc
        v270.changeFrames = v270.changeFrames + 1
        local v271 = v268.frameCounts
        for v272, v273 in p267 do
            local v274 = v271[v272]
            if v274 == nil then
                v274 = { 0, 0, 0 }
                v271[v272] = v274
            end
            v274[1] = v274[1] + v273
            v274[2] = v274[2] + 1
            if v274[3] >= v273 then
                continue
            end
            v274[3] = v273
        end
        v270.self = v270.self + (os.clock() - v269)
    end
end
local function v_u_291(p276, p277, p278) -- name: spikeHook
    -- upvalues: (ref) v_u_29, (copy) v_u_17, (copy) v_u_56, (copy) v_u_19
    local v279 = v_u_29
    if v279 == nil then
        return
    else
        local v280 = v279.lastAvg
        if v280 <= 0 then
            v280 = v279.acc.frames < 5 and (1 / 0) or v279.acc.dtSum / v279.acc.frames
        end
        if p276 < 2 * v280 then
            v279.slowFrames = v279.slowFrames + 1
            return
        else
            v279.spikeCount = v279.spikeCount + 1
            local v281 = (os.clock() - v279.t0) * 100
            local v282 = math.round(v281) / 100
            if v279.profile then
                v_u_17.OnSpike(v279.profile, v282, p276)
            end
            if v279.spikesKept < 300 then
                v279.spikesKept = v279.spikesKept + 1
                local v283 = workspace:FindFirstChild("WormSwarm_Local")
                local v284 = v279.spikes
                local v285 = {
                    ["t"] = v282,
                    ["ms"] = p276,
                    ["this"] = v_u_56(p277),
                    ["before"] = v_u_56(p278),
                    ["drawMs"] = v279.lastDraw
                }
                local v286
                if v283 then
                    v286 = v283:GetAttribute("VisibleWorms")
                else
                    v286 = v283
                end
                v285.visible = v286
                if v283 then
                    v283 = v283:GetAttribute("DrawnWorms")
                end
                v285.drawn = v283
                local v287 = v_u_19.Character
                if v287 then
                    v287 = v287:FindFirstChildOfClass("Tool")
                end
                v285.tool = not v287 and "" or v287.Name
                local v288
                if v_u_19:GetAttribute("Ghost") == true then
                    v288 = 2
                else
                    local v289 = v_u_19.Character
                    if v289 == nil then
                        v288 = 0
                    else
                        local v290 = v289:FindFirstChildOfClass("Humanoid")
                        v288 = v290 and v290.Health <= 0 and 3 or (v289:GetAttribute("Ghost") and 2 or 1)
                    end
                end
                v285.life = v288
                v285.gcKB = gcinfo()
                table.insert(v284, v285)
            end
        end
    end
end
local function v_u_308(p292, p293, p294) -- name: uiHook
    -- upvalues: (copy) v_u_31, (copy) v_u_50, (copy) v_u_19, (copy) v_u_10
    if p292 == "menu" then
        v_u_31[p293] = p294 == true and true or nil
        v_u_50("menu", { p293, p294 == true })
    elseif p292 == "view" then
        local v295 = nil
        local v296 = nil
        if p293 == "weapon" then
            local v297 = v_u_19:GetAttribute("OwnedWeapons")
            if typeof(v297) == "string" then
                v295 = table.find(string.split(v297, ","), p294) ~= nil
            else
                v295 = false
            end
            local function v298()
                -- upvalues: (ref) v_u_10
                return require(v_u_10:FindFirstChild("ShopService").WeaponCatalog)
            end
            local v299, v300 = pcall(v298)
            if not v299 then
                v300 = nil
            end
            if v300 then
                v300 = v300.ById[p294]
            end
            if v300 then
                local v301 = v300.Price
                if type(v301) == "number" and not v295 then
                    local v302 = v_u_19
                    v296 = (tonumber(v302:GetAttribute("WormHeads")) or 0) >= v300.Price
                end
            end
        elseif p293 == "wrap" then
            local function v303()
                -- upvalues: (ref) v_u_10
                return require(v_u_10:FindFirstChild("WrapService").WrapCatalog)
            end
            local v304, v305 = pcall(v303)
            if not v304 then
                v305 = nil
            end
            if v305 then
                v305 = v305.ById[p294]
            end
            if v305 and v305.How == "Worms" then
                local v306 = v305.Price
                if type(v306) == "number" then
                    local v307 = v_u_19
                    if (tonumber(v307:GetAttribute("WormHeads")) or 0) >= v305.Price then
                        v296 = true
                    else
                        v296 = false
                    end
                end
            end
        end
        v_u_50("view", {
            p293,
            p294,
            v295,
            v296
        })
    end
end
local function v_u_436(p309, p310, p311, p312, p313) -- name: start
    -- upvalues: (ref) v_u_29, (copy) v_u_15, (copy) v_u_22, (copy) v_u_113, (ref) v_u_30, (copy) v_u_108, (copy) v_u_98, (copy) v_u_23, (copy) v_u_89, (ref) v_u_33, (copy) v_u_222, (copy) v_u_7, (copy) v_u_16, (copy) v_u_50, (copy) v_u_12, (copy) v_u_266, (copy) v_u_291, (copy) v_u_275, (copy) v_u_230, (copy) v_u_238, (copy) v_u_17, (copy) v_u_19, (copy) v_u_308, (copy) v_u_13, (copy) v_u_6, (copy) v_u_257, (copy) v_u_9, (copy) v_u_18, (copy) v_u_2, (copy) v_u_3
    if not v_u_29 then
        local v_u_314 = p313 == true
        local v315 = v_u_15.ReadableStats(v_u_22)
        local v316, v317 = v_u_113(v315)
        local v318 = os.clock()
        v_u_314 = v_u_314
        if v_u_314 then
            local v319 = v_u_30 ~= nil
        end
        local v320
        if v319 then
            v320 = v_u_108()
        else
            v320 = v_u_98()
        end
        local v321 = { "t" }
        for _, v322 in v_u_23 do
            table.insert(v321, v322)
        end
        for _, v323 in {
            "emittersOn",
            "beamsOn",
            "trailsOn",
            "lightsOn",
            "soundsPlaying",
            "soundsTracked"
        } do
            table.insert(v321, v323)
        end
        local v_u_324 = {
            ["mode"] = v_u_314 and "round" or "manual",
            ["token"] = p309,
            ["id"] = p311,
            ["joinedLate"] = (p312 or 0) > 2,
            ["joinOffset"] = p312 or 0,
            ["device"] = v_u_89(v_u_314),
            ["startSnap"] = v320,
            ["fullCensus"] = not v319,
            ["statNames"] = v315
        }
        local v325 = v_u_15.Series
        local v326 = 1800
        local v327
        if v_u_314 then
            local v328
            if p310 then
                v328 = p310.rowSeconds
            else
                v328 = p310
            end
            local v329 = tonumber(v328) or 1
            v327 = math.clamp(v329, 1, 10)
        else
            v327 = 1
        end
        v_u_324.series = v325(v316, v317, v326, v327)
        local v330 = v_u_15.Series
        local v331 = {
            ["t"] = "first"
        }
        local v332 = 720
        local v333
        if v_u_314 then
            local v334
            if p310 then
                v334 = p310.rowSeconds
            else
                v334 = p310
            end
            local v335 = tonumber(v334) or 1
            v333 = math.clamp(v335, 1, 10)
        else
            v333 = 1
        end
        v_u_324.fx = v330(v321, v331, v332, v333 * 5)
        local v336
        if v_u_314 then
            local v337
            if p310 then
                v337 = p310.rowSeconds
            else
                v337 = p310
            end
            local v338 = tonumber(v337) or 1
            v336 = math.clamp(v338, 1, 10)
        else
            v336 = 1
        end
        v_u_324.rowSeconds = v336
        local v339 = not v_u_314
        if not v339 then
            local v340
            if p310 then
                v340 = p310.pulse == false
            else
                v340 = p310
            end
            v339 = not v340
        end
        v_u_324.pulse = v339
        v_u_324.mem = nil
        v_u_324.hist = {
            ["frame"] = v_u_15.Hist(0.5, 500),
            ["draw"] = v_u_15.Hist(0.1, 60)
        }
        v_u_324.acc = {
            ["frames"] = 0,
            ["time"] = 0,
            ["dtSum"] = 0,
            ["dtMax"] = 0,
            ["over33"] = 0,
            ["over50"] = 0,
            ["drawFrames"] = 0,
            ["drawSum"] = 0,
            ["drawMax"] = 0,
            ["adds"] = 0,
            ["removes"] = 0,
            ["self"] = 0,
            ["band"] = nil,
            ["changeFrames"] = 0,
            ["band"] = {
                0,
                0,
                0,
                0
            }
        }
        v_u_324.frameCounts = {}
        local v341
        if v319 then
            v341 = v_u_30.byClass
        else
            v341 = table.clone(v320.workspace.byClass)
        end
        v_u_324.byClass = v341
        v_u_324.sets = not v319 and {
            ["ParticleEmitter"] = {},
            ["Beam"] = {},
            ["Trail"] = {},
            ["Light"] = {},
            ["Sound"] = {}
        } or v_u_30.sets
        v_u_324.events = {}
        v_u_324.eventsDropped = 0
        v_u_324.spikes = {}
        v_u_324.spikeCount = 0
        v_u_324.spikesKept = 0
        v_u_324.netTotals = {}
        v_u_324.conns = {}
        v_u_324.selfTotal = 0
        v_u_324.selfMax = 0
        v_u_324.sampleTotal = 0
        v_u_324.samples = 0
        v_u_324.slow = 0
        v_u_324.focused = v_u_33
        v_u_324.lastDraw = 0
        v_u_324.lastAvg = 0
        v_u_324.slowFrames = 0
        v_u_324.every = p310 and (p310.every or 30) or 30
        v_u_324.lastSend = os.clock()
        v_u_324.seq = 0
        v_u_324.sending = false
        v_u_324.errors = v_u_15.ErrorLog()
        v_u_324.qualityTime = {
            ["swarm"] = {},
            ["graphics"] = {}
        }
        v_u_324.qualityChanges = 0
        v_u_324.pieceBytes = 0
        v_u_324.pieceMs = 0
        v_u_30 = nil
        if not v319 then
            for _, v342 in workspace:GetDescendants() do
                local v343 = v_u_222[v342.ClassName]
                if not v343 then
                    continue
                end
                v_u_324.sets[v343][v342] = true
            end
            for _, v344 in v_u_7:GetDescendants() do
                if not v344:IsA("Sound") then
                    continue
                end
                v_u_324.sets.Sound[v344] = true
            end
        end
        v_u_324.startScanMs = (os.clock() - v318) * 1000
        v_u_29 = v_u_324
        v_u_324.t0 = os.clock() - (p312 or 0)
        local v345 = v_u_16.Configure
        local v346
        if v_u_314 and p310 then
            local v347 = p310.probe
            if type(v347) == "string" then
                v346 = p310.probe
            else
                v346 = nil
            end
        else
            v346 = nil
        end
        v345(v346, v_u_324.rowSeconds, v_u_50)
        v_u_12.C = v_u_12.C or {}
        v_u_12.Net = {}
        v_u_12.Time = {}
        v_u_12.Frame = v_u_266
        v_u_12.SpikeMs = p310 and (p310.spikeMs or 50) or 50
        v_u_12.Spike = v_u_291
        v_u_12.Tally = v_u_275
        v_u_12.Added = v_u_230
        v_u_12.Removed = v_u_238
        local v348 = v_u_17.Start
        if v_u_314 then
            local v349
            if p310 == nil then
                v349 = false
            else
                v349 = p310.profile == true
            end
        end
        v_u_324.profile = v348(v349, function()
            -- upvalues: (ref) v_u_19
            local v350
            if v_u_19:GetAttribute("Ghost") == true then
                v350 = 2
            else
                local v351 = v_u_19.Character
                if v351 == nil then
                    v350 = 0
                else
                    local v352 = v351:FindFirstChildOfClass("Humanoid")
                    v350 = v352 and v352.Health <= 0 and 3 or (v351:GetAttribute("Ghost") and 2 or 1)
                end
            end
            return v350 ~= 1
        end)
        if v_u_314 and v_u_324.pulse then
            function v_u_12.Ui(p353, p354, p355)
                -- upvalues: (ref) v_u_308
                local v356 = v_u_308
                pcall(v356, p353, p354, p355)
            end
        end
        v_u_13.SetActive("bench", true)
        local v_u_357 = v_u_324.conns
        local v358 = v_u_6.PreRender
        local v359 = v_u_257
        table.insert(v_u_357, v358:Connect(v359))
        local v360 = v_u_7.DescendantAdded
        local function v362(p361)
            -- upvalues: (ref) v_u_29
            if v_u_29 and p361:IsA("Sound") then
                v_u_29.sets.Sound[p361] = true
            end
        end
        table.insert(v_u_357, v360:Connect(v362))
        local v363 = v_u_7.DescendantRemoving
        local function v365(p364)
            -- upvalues: (ref) v_u_29
            if v_u_29 then
                v_u_29.sets.Sound[p364] = nil
            end
        end
        table.insert(v_u_357, v363:Connect(v365))
        local v_u_366 = workspace:FindFirstChild("WormSwarm_Local")
        if v_u_366 then
            local v367 = v_u_366:GetAttributeChangedSignal("Quality")
            local function v369()
                -- upvalues: (copy) v_u_324, (ref) v_u_50, (copy) v_u_366
                local v368 = v_u_324
                v368.qualityChanges = v368.qualityChanges + 1
                v_u_50("quality", v_u_366:GetAttribute("Quality"))
            end
            table.insert(v_u_357, v367:Connect(v369))
            local v370 = v_u_366:GetAttributeChangedSignal("QualityPinned")
            local function v371()
                -- upvalues: (ref) v_u_50, (copy) v_u_366
                v_u_50("qualityPinned", v_u_366:GetAttribute("QualityPinned"))
            end
            table.insert(v_u_357, v370:Connect(v371))
        end
        local v372 = v_u_9.WindowFocusReleased
        local function v373()
            -- upvalues: (copy) v_u_324, (ref) v_u_50
            v_u_324.focused = false
            v_u_50("focus", false)
        end
        table.insert(v_u_357, v372:Connect(v373))
        local v374 = v_u_9.WindowFocused
        local function v375()
            -- upvalues: (copy) v_u_324, (ref) v_u_50
            v_u_324.focused = true
            v_u_50("focus", true)
        end
        table.insert(v_u_357, v374:Connect(v375))
        local v376 = v_u_18.Announce.OnClientEvent
        local function v387(p377, p378, p379, p380)
            -- upvalues: (ref) v_u_18, (ref) v_u_50
            local v381 = p377
            for v382, v383 in v_u_18.Kind do
                if v383 ~= p377 then
                    continue
                end
                v381 = v382
            end
            local v384 = p380
            for v385, v386 in v_u_18.Theme do
                if v386 ~= p380 then
                    continue
                end
                v384 = v385
            end
            v_u_50("announce", {
                v381,
                p378,
                p379,
                v384
            })
        end
        table.insert(v_u_357, v376:Connect(v387))
        local function v404(p388) -- name: onCharacter
            -- upvalues: (ref) v_u_50, (ref) v_u_314, (copy) v_u_357, (ref) v_u_29, (copy) v_u_324
            local v389 = v_u_50
            local v390 = "spawn"
            local v391
            if v_u_314 then
                v391 = nil
            else
                v391 = p388.Name
            end
            v389(v390, v391)
            local v392 = v_u_357
            local v393 = p388.ChildAdded
            local function v395(p394)
                -- upvalues: (ref) v_u_50
                if p394:IsA("Tool") then
                    v_u_50("equip", p394.Name)
                end
            end
            table.insert(v392, v393:Connect(v395))
            local v396 = v_u_357
            local v397 = p388.ChildRemoved
            local function v399(p398)
                -- upvalues: (ref) v_u_50
                if p398:IsA("Tool") then
                    v_u_50("unequip", p398.Name)
                end
            end
            table.insert(v396, v397:Connect(v399))
            local v400 = p388:FindFirstChildOfClass("Humanoid") or p388:WaitForChild("Humanoid", 5)
            if v400 and v_u_29 == v_u_324 then
                local v401 = v_u_357
                local v402 = v400.Died
                local function v403()
                    -- upvalues: (ref) v_u_50
                    v_u_50("died")
                end
                table.insert(v401, v402:Connect(v403))
            end
        end
        if v_u_19.Character then
            task.spawn(v404, v_u_19.Character)
        end
        local v405 = v_u_19.CharacterAdded
        table.insert(v_u_357, v405:Connect(v404))
        local v406 = v_u_19.CharacterRemoving
        local function v407()
            -- upvalues: (ref) v_u_50
            v_u_50("despawn")
        end
        table.insert(v_u_357, v406:Connect(v407))
        local v408 = v_u_19:GetAttributeChangedSignal("Ghost")
        local function v409()
            -- upvalues: (ref) v_u_50, (ref) v_u_19
            v_u_50("ghost", v_u_19:GetAttribute("Ghost") == true)
        end
        table.insert(v_u_357, v408:Connect(v409))
        local v410, v_u_411 = pcall(function()
            return UserSettings():GetService("UserGameSettings")
        end)
        if not v410 then
            v_u_411 = nil
        end
        if v_u_411 then
            local v412 = v_u_411:GetPropertyChangedSignal("SavedQualityLevel")
            local function v415()
                -- upvalues: (ref) v_u_50, (copy) v_u_411
                local v413 = v_u_50
                local v414 = v_u_411.SavedQualityLevel
                v413("graphicsQuality", (tostring(v414)))
            end
            table.insert(v_u_357, v412:Connect(v415))
        end
        if v_u_314 then
            local v416 = v_u_2.MessageOut
            local function v425(p417, p418)
                -- upvalues: (ref) v_u_15, (copy) v_u_324
                if p418 == Enum.MessageType.MessageError then
                    local v419 = v_u_15.AddError
                    local v420 = v_u_324.errors
                    local v421 = os.clock() - v_u_324.t0
                    v419(v420, p417, false, (math.round(v421)))
                elseif p418 == Enum.MessageType.MessageWarning then
                    local v422 = v_u_15.AddError
                    local v423 = v_u_324.errors
                    local v424 = os.clock() - v_u_324.t0
                    v422(v423, p417, true, (math.round(v424)))
                end
            end
            table.insert(v_u_357, v416:Connect(v425))
            local v426 = v_u_3.PromptProductPurchaseFinished
            local function v430(p427, p428, p429)
                -- upvalues: (ref) v_u_19, (ref) v_u_50
                if p427 == v_u_19.UserId then
                    v_u_50("prompt", { "product", p428, p429 })
                end
            end
            table.insert(v_u_357, v426:Connect(v430))
            local v431 = v_u_3.PromptGamePassPurchaseFinished
            local function v435(p432, p433, p434)
                -- upvalues: (ref) v_u_19, (ref) v_u_50
                if p432 == v_u_19 then
                    v_u_50("prompt", { "pass", p433, p434 })
                end
            end
            table.insert(v_u_357, v431:Connect(v435))
        end
        v_u_50("start", {
            ["map"] = workspace:GetAttribute("MapLoaded"),
            ["late"] = v_u_324.joinedLate,
            ["mode"] = v_u_324.mode,
            ["census"] = v_u_324.fullCensus
        })
    end
end
function v_u_21.Mark(p437) -- name: Mark
    -- upvalues: (ref) v_u_29, (copy) v_u_50, (copy) v_u_19
    if v_u_29 ~= nil and v_u_29.mode ~= "round" then
        local v438 = v_u_50
        local v439 = "mark"
        local v440 = {
            ["note"] = p437,
            ["drawMs"] = v_u_29.lastDraw
        }
        local v441 = v_u_19.Character
        if v441 then
            v441 = v441:FindFirstChildOfClass("Tool")
        end
        v440.tool = not v441 and "" or v441.Name
        v438(v439, v440)
    end
end
local function v_u_449(p442) -- name: frameCountsExport
    local v443 = {}
    for v444, v445 in p442.frameCounts do
        local v446 = {
            v444,
            v445[1],
            v445[2],
            v445[3]
        }
        table.insert(v443, v446)
    end
    table.sort(v443, function(p447, p448)
        return p447[2] > p448[2]
    end)
    return {
        ["cols"] = {
            "key",
            "total",
            "frames",
            "maxInFrame"
        },
        ["rows"] = v443,
        ["framesSeen"] = p442.hist.frame.n
    }
end
local function v_u_475(p450) -- name: payload
    -- upvalues: (copy) v_u_98, (copy) v_u_15, (copy) v_u_19, (copy) v_u_449
    local v451 = os.clock() - p450.t0
    local v452 = {}
    for v453, v454 in p450.netTotals do
        local v455 = {
            v453,
            v454[1],
            v454[2],
            v454[3],
            v454[4]
        }
        table.insert(v452, v455)
    end
    table.sort(v452, function(p456, p457)
        local v458
        if p456[3] > p457[3] then
            v458 = true
        elseif p456[3] == p457[3] then
            v458 = p456[2] > p457[2]
        else
            v458 = false
        end
        return v458
    end)
    local v459 = p450.hist.frame.n
    local v460 = math.max(v459, 1)
    local v461 = os.clock()
    local v462 = v_u_98()
    local v463 = (os.clock() - v461) * 1000
    local v464 = v_u_15.Summary(p450.hist.frame, {
        16.7,
        20,
        33.4,
        50,
        100
    })
    local v465 = v_u_15.Encode
    local v466 = {
        ["name"] = v_u_19.Name,
        ["userId"] = v_u_19.UserId
    }
    local v467 = {
        ["duration"] = v451,
        ["fpsAvg"] = v464.avg <= 0 and 0 or 1000 / v464.avg,
        ["frameMs"] = {
            ["avg"] = v464.avg,
            ["p50"] = v464.p50,
            ["p99"] = v464.p99,
            ["max"] = v464.max
        },
        ["drawMsAvg"] = v_u_15.Summary(p450.hist.draw).avg,
        ["spikes"] = p450.spikeCount,
        ["memoryMbStart"] = p450.startSnap.memoryMb,
        ["memoryMbEnd"] = v462.memoryMb
    }
    local v468
    if p450.startSnap.workspace then
        v468 = p450.startSnap.workspace.total
    else
        v468 = p450.startSnap.instanceCount
    end
    v467.instancesStart = v468
    v467.instancesEnd = v462.workspace.total
    v467.lateJoin = p450.joinedLate
    v466.summary = v467
    v466.device = p450.device
    v466.frame = {
        ["frame"] = v464,
        ["draw"] = v_u_15.Summary(p450.hist.draw, { 2, 4, 8 })
    }
    v466.cols = p450.series.cols
    v466.step = p450.series.step
    v466.rows = p450.series.rows
    v466.fx = v_u_15.Export(p450.fx)
    local v469
    if p450.mem then
        v469 = v_u_15.Export(p450.mem)
    else
        v469 = nil
    end
    v466.memoryTags = v469
    v466.net = {
        ["cols"] = nil,
        ["rows"] = nil,
        ["note"] = "\'in X\' = packets this client read (count only), \'(remote in)\' = Packet RemoteEvent bytes in, other names = bytes this client sent",
        ["cols"] = {
            "packet",
            "count",
            "bytes",
            "maxBytesPerSec",
            "maxCountPerSec"
        },
        ["rows"] = v452
    }
    local v470 = {
        ["start"] = p450.startSnap,
        ["finish"] = v462
    }
    local v471
    if p450.startSnap.workspace then
        v471 = v_u_15.Diff(p450.startSnap.workspace.byClass, v462.workspace.byClass)
    else
        v471 = nil
    end
    v470.classDiff = v471
    v470.memoryTagDiff = v_u_15.Diff(p450.startSnap.memoryTags, v462.memoryTags)
    v466.map = v470
    v466.spikes = p450.spikes
    v466.spikeCount = p450.spikeCount
    v466.slowFramesNotSpikes = p450.slowFrames
    v466.frameCounts = v_u_449(p450)
    v466.events = p450.events
    v466.eventsDropped = p450.eventsDropped
    local v472 = {
        ["selfMsPerSec"] = p450.selfTotal * 1000 / math.max(v451, 1),
        ["selfMaxMsInASecond"] = p450.selfMax * 1000,
        ["selfUsPerFrame"] = p450.selfTotal * 1000000 / v460
    }
    local v473 = p450.sampleTotal * 1000
    local v474 = p450.samples
    v472.sampleMsAvg = v473 / math.max(v474, 1)
    v472.startScanMs = p450.startScanMs
    v472.endScanMs = v463
    v466.overhead = v472
    v466.sampleError = p450.sampleError
    return v465(v466)
end
local function v_u_491(p476, p477, p478, p479, p480) -- name: encodeSend
    -- upvalues: (copy) v_u_15, (copy) v_u_6
    local v481 = v_u_15.EncodeAsync
    local v482, v483 = pcall(v481, p478, 1)
    if not v482 then
        v483 = v_u_15.Encode({
            ["seq"] = p479,
            ["final"] = p480,
            ["kind"] = p478.kind,
            ["error"] = "piece failed: " .. tostring(v483)
        })
    end
    local v484 = v_u_15.Split(v483, 8000)
    if #v484 > 64 then
        local v485 = v_u_15.Encode
        local v486 = {
            ["seq"] = p479,
            ["final"] = p480,
            ["kind"] = p478.kind,
            ["t"] = p478.t
        }
        local v487 = string.format
        local v488 = #v483 / 1024
        v486.error = v487("piece too big: %d KB", (math.ceil(v488)))
        v483 = v485(v486)
        v484 = { v483 }
    end
    for v489, v490 in v484 do
        p477:FireServer(p476.token, p479, v489, #v484, v490)
        if v489 % 4 ~= 0 or v489 >= #v484 then
            continue
        end
        v_u_6.Heartbeat:Wait()
    end
    p476.pieceBytes = p476.pieceBytes + #v483
end
local function v_u_527(p492, p493) -- name: sendPieceCore
    -- upvalues: (ref) v_u_27, (copy) v_u_17, (copy) v_u_15, (copy) v_u_20, (copy) v_u_34, (copy) v_u_449, (copy) v_u_65, (copy) v_u_491
    local v494 = v_u_27
    if v494 ~= nil then
        local v495 = os.clock()
        p492.seq = p492.seq + 2
        local v496 = p492.seq - 1
        local v497 = p492.series.rows
        p492.series.rows = {}
        local v498 = p492.fx.rows
        p492.fx.rows = {}
        local v499
        if p492.mem then
            v499 = p492.mem.rows
        else
            v499 = nil
        end
        if p492.mem then
            p492.mem.rows = {}
        end
        local v500 = p492.events
        p492.events = {}
        local v501 = p492.spikes
        p492.spikes = {}
        local v502, v503 = v_u_17.Take(p492.profile)
        local v504 = os.clock() - p492.t0
        local v505 = p492.hist.frame.n
        local v506 = math.max(v505, 1)
        local v507 = {}
        for v508, v509 in p492.netTotals do
            local v510 = {
                v508,
                v509[1],
                v509[2],
                v509[3],
                v509[4]
            }
            table.insert(v507, v510)
        end
        table.sort(v507, function(p511, p512)
            local v513
            if p511[3] > p512[3] then
                v513 = true
            elseif p511[3] == p512[3] then
                v513 = p511[2] > p512[2]
            else
                v513 = false
            end
            return v513
        end)
        local v514 = v_u_15.Summary(p492.hist.frame, {
            16.7,
            20,
            33.4,
            50,
            100
        })
        local v515 = math.round(v504)
        local v516 = {
            ["seq"] = v496,
            ["final"] = p493,
            ["t"] = v515
        }
        local v517
        if v496 == 1 then
            v517 = p492.device
        else
            v517 = nil
        end
        v516.device = v517
        local v518
        if v496 == 1 then
            v518 = {
                ["snap"] = p492.startSnap,
                ["census"] = p492.fullCensus,
                ["scanMs"] = p492.startScanMs,
                ["joinedLate"] = p492.joinedLate,
                ["joinOffset"] = p492.joinOffset
            }
            local v519 = os.clock() - v_u_20
            v518.sinceJoinSec = math.round(v519)
        else
            v518 = nil
        end
        v516.start = v518
        v516.rows = v497
        v516.fx = {
            ["rows"] = v498
        }
        v516.memoryTags = p492.mem and {
            ["rows"] = v499
        } or nil
        v516.events = v500
        v516.spikes = v501
        v516.profiles = v502
        local v520 = {
            ["kind"] = "totals",
            ["seq"] = nil,
            ["final"] = nil,
            ["t"] = nil,
            ["cols"] = nil,
            ["fxCols"] = nil,
            ["fxStep"] = nil,
            ["memCols"] = nil,
            ["memStep"] = nil,
            ["load"] = nil,
            ["profile"] = nil,
            ["frameCounts"] = nil,
            ["frame"] = nil,
            ["net"] = nil,
            ["quality"] = nil,
            ["errors"] = nil,
            ["spikeCount"] = nil,
            ["slowFramesNotSpikes"] = nil,
            ["eventsDropped"] = nil,
            ["memoryMbNow"] = nil,
            ["overhead"] = nil,
            ["sampleError"] = nil,
            ["seq"] = v496 + 1,
            ["final"] = p493,
            ["t"] = v515,
            ["cols"] = p492.series.cols,
            ["fxCols"] = p492.fx.cols,
            ["fxStep"] = p492.fx.step
        }
        local v521
        if p492.mem then
            v521 = p492.mem.cols
        else
            v521 = nil
        end
        v520.memCols = v521
        local v522
        if p492.mem then
            v522 = p492.mem.step
        else
            v522 = nil
        end
        v520.memStep = v522
        v520.load = v_u_34
        v520.profile = v503
        v520.frameCounts = v_u_449(p492)
        v520.frame = {
            ["frame"] = v514,
            ["draw"] = v_u_15.Summary(p492.hist.draw, { 2, 4, 8 })
        }
        v520.net = {
            ["cols"] = {
                "packet",
                "count",
                "bytes",
                "maxBytesPerSec",
                "maxCountPerSec"
            },
            ["rows"] = v507
        }
        v520.quality = {
            ["swarmSeconds"] = p492.qualityTime.swarm,
            ["graphicsSeconds"] = p492.qualityTime.graphics,
            ["swarmChanges"] = p492.qualityChanges
        }
        v520.errors = v_u_15.ExportErrors(p492.errors, (v_u_65()))
        v520.spikeCount = p492.spikeCount
        v520.slowFramesNotSpikes = p492.slowFrames
        v520.eventsDropped = p492.eventsDropped
        v520.memoryMbNow = v_u_15.TotalMemoryMb()
        local v523 = {
            ["selfMsPerSec"] = p492.selfTotal * 1000 / math.max(v504, 1),
            ["selfMaxMsInASecond"] = p492.selfMax * 1000,
            ["selfUsPerFrame"] = p492.selfTotal * 1000000 / v506
        }
        local v524 = p492.sampleTotal * 1000
        local v525 = p492.samples
        v523.sampleMsAvg = v524 / math.max(v525, 1)
        local v526 = p492.pieceBytes / 102.4
        v523.pieceKBSent = math.round(v526) / 10
        v523.pieceMsTotal = p492.pieceMs
        v520.overhead = v523
        v520.sampleError = p492.sampleError
        v_u_491(p492, v494, v516, v496, p493)
        v_u_491(p492, v494, v520, v496 + 1, p493)
        p492.pieceMs = p492.pieceMs + (os.clock() - v495) * 1000
    end
end
v_u_114 = function(p528, p529)
    -- upvalues: (copy) v_u_527, (copy) v_u_15
    p528.sending = true
    local v530 = v_u_527
    local v531, v532 = pcall(v530, p528, p529)
    p528.sending = false
    if not v531 then
        local v533 = v_u_15.AddError
        local v534 = p528.errors
        local v535 = "bench piece failed: " .. tostring(v532)
        local v536 = os.clock() - p528.t0
        v533(v534, v535, false, (math.round(v536)))
    end
end
local function v_u_540(p537) -- name: halt
    -- upvalues: (ref) v_u_29, (copy) v_u_16, (copy) v_u_12, (copy) v_u_17, (copy) v_u_13
    if v_u_29 == p537 then
        v_u_29 = nil
    end
    v_u_16.Configure(nil)
    for _, v538 in p537.conns do
        v538:Disconnect()
    end
    local v539 = p537.conns
    table.clear(v539)
    v_u_12.Frame = nil
    v_u_12.Spike = nil
    v_u_12.Tally = nil
    v_u_12.Added = nil
    v_u_12.Removed = nil
    v_u_17.Stop(p537.profile)
    v_u_12.Ui = nil
    v_u_12.Time = nil
    v_u_13.SetActive("bench", false)
    v_u_12.Net = nil
    v_u_12.C = nil
end
local function v_u_543(p_u_541) -- name: closeRound
    -- upvalues: (copy) v_u_540, (ref) v_u_30, (ref) v_u_114
    v_u_540(p_u_541)
    v_u_30 = {
        ["byClass"] = p_u_541.byClass,
        ["sets"] = p_u_541.sets
    }
    task.spawn(function()
        -- upvalues: (copy) p_u_541, (ref) v_u_114
        local v542 = os.clock()
        while p_u_541.sending and os.clock() - v542 < 30 do
            task.wait()
        end
        v_u_114(p_u_541, true)
    end)
end
local function v_u_553(p544) -- name: stop
    -- upvalues: (ref) v_u_29, (copy) v_u_540, (copy) v_u_475, (copy) v_u_15, (copy) v_u_19, (copy) v_u_21
    local v545 = v_u_29
    if v545 ~= nil and (v545.mode ~= "round" and (not p544 or p544 == v545.token)) then
        v_u_540(v545)
        local v546 = v_u_475
        local v547, v548 = pcall(v546, v545)
        if not v547 then
            v548 = v_u_15.Encode({
                ["name"] = v_u_19.Name,
                ["userId"] = v_u_19.UserId,
                ["error"] = "client report failed: " .. tostring(v548)
            })
        end
        local v549 = v_u_15.Split(v548, 16000)
        local v550 = #v549 > 93 and { v_u_15.Encode({
                ["name"] = v_u_19.Name,
                ["userId"] = v_u_19.UserId,
                ["error"] = ("client report too big: %d characters"):format(#v548)
            }) } or v549
        for v551, v552 in v550 do
            if v_u_21.Call("upload", v545.token, v551, #v550, v552) == true then
                continue
            end
            warn("[Bench] upload part " .. v551 .. " refused")
            return
        end
    end
end
local function v_u_565() -- name: watchLoad
    -- upvalues: (copy) v_u_19, (copy) v_u_34, (copy) v_u_20, (copy) v_u_14
    task.spawn(function()
        -- upvalues: (ref) v_u_19, (ref) v_u_34, (ref) v_u_20, (ref) v_u_14
        local v554 = v_u_19:WaitForChild("PlayerGui")
        local v555 = os.clock()
        while os.clock() - v555 < 600 and (v_u_34.menuSec == nil or v_u_34.mapSec == nil) do
            if v_u_34.menuSec == nil then
                local v556 = v554:FindFirstChild("JoinMenu")
                local v557
                if v556 then
                    v557 = v556:FindFirstChild("Main")
                else
                    v557 = v556
                end
                if v556 and (v556.Enabled and (v557 and v557.Visible)) then
                    local v558 = v_u_34
                    local v559 = (os.clock() - v_u_20) * 10
                    v558.menuSec = math.round(v559) / 10
                end
            end
            if v_u_34.mapSec == nil and (workspace:GetAttribute("MapLoaded") ~= nil and workspace:FindFirstChild(v_u_14.MapFolderName)) then
                local v560 = v_u_34
                local v561 = (os.clock() - v_u_20) * 10
                v560.mapSec = math.round(v561) / 10
            end
            task.wait(0.25)
        end
    end)
    local v_u_562 = nil
    v_u_562 = v_u_19:GetAttributeChangedSignal("Deployed"):Connect(function()
        -- upvalues: (ref) v_u_19, (ref) v_u_34, (ref) v_u_20, (ref) v_u_562
        if v_u_19:GetAttribute("Deployed") == true and v_u_34.firstDeploySec == nil then
            local v563 = v_u_34
            local v564 = (os.clock() - v_u_20) * 10
            v563.firstDeploySec = math.round(v564) / 10
            if v_u_562 then
                v_u_562:Disconnect()
            end
        end
    end)
end
function v_u_21.Init() -- name: Init
    -- upvalues: (copy) v_u_565, (copy) v_u_6, (ref) v_u_29, (copy) v_u_15, (ref) v_u_30, (copy) v_u_34, (copy) v_u_35, (copy) v_u_16, (copy) v_u_17, (copy) v_u_449, (copy) v_u_21, (copy) v_u_4, (copy) v_u_9, (ref) v_u_32, (ref) v_u_33, (ref) v_u_25, (copy) v_u_5, (ref) v_u_26, (ref) v_u_27, (ref) v_u_28, (copy) v_u_543, (copy) v_u_436, (copy) v_u_553
    v_u_565()
    if v_u_6:IsStudio() then
        local v566 = Instance.new("BindableFunction")
        v566.Name = "BenchClientDebug"
        function v566.OnInvoke(p567)
            -- upvalues: (ref) v_u_29, (ref) v_u_15, (ref) v_u_30, (ref) v_u_34, (ref) v_u_35, (ref) v_u_16, (ref) v_u_17, (ref) v_u_449, (ref) v_u_21
            if p567 == "memRec" then
                local v568 = v_u_29
                if type(v568) == "table" then
                    return v_u_15.MemSize(v_u_29)
                end
            end
            if p567 == "mem" then
                local v569 = {
                    ["rec"] = v_u_29,
                    ["carry"] = v_u_30,
                    ["load"] = v_u_34,
                    ["listeners"] = v_u_35
                }
                return v_u_15.MemSize(v569)
            end
            if p567 == "rows" then
                local v570 = v_u_29
                if type(v570) == "table" then
                    local v571 = v_u_29.series.cols
                    local v572 = v_u_29.series.rows
                    local v573 = #v572 - 39
                    local v574 = {}
                    for v575 = math.max(1, v573), #v572 do
                        local v576 = {}
                        for v577, v578 in v571 do
                            v576[v578] = v572[v575][v577]
                        end
                        table.insert(v574, v576)
                    end
                    return v574
                end
            end
            if p567 == "probe" then
                return {
                    ["code"] = v_u_16.Current(),
                    ["active"] = v_u_16.Active()
                }
            end
            if p567 == "profile" then
                local v579 = v_u_29
                if type(v579) == "table" then
                    local v580 = v_u_29.profile
                    local v581 = {}
                    local v582
                    if v580 then
                        v582 = v580.results
                    else
                        v582 = v580
                    end
                    v581.results = v582
                    if v580 then
                        v580 = select(2, v_u_17.Take({
                            ["results"] = {},
                            ["on"] = v580.on,
                            ["why"] = v580.why,
                            ["lib"] = v580.lib,
                            ["loadMs"] = v580.loadMs,
                            ["captures"] = v580.captures,
                            ["skipped"] = v580.skipped,
                            ["captureMsMax"] = v580.captureMsMax,
                            ["snapshotKB"] = v580.snapshotKB,
                            ["readCpuMs"] = v580.readCpuMs,
                            ["stepMsMax"] = v580.stepMsMax
                        }))
                    end
                    v581.totals = v580
                    v581.frameCounts = v_u_449(v_u_29)
                    v581.spikeCount = v_u_29.spikeCount
                    return v581
                end
            end
            if p567 == "events" then
                local v583 = v_u_29
                if type(v583) == "table" then
                    local v584 = v_u_29.events
                    local v585 = #v584 - 29
                    local v586 = {}
                    for v587 = math.max(1, v585), #v584 do
                        local v588 = v584[v587]
                        table.insert(v586, v588)
                    end
                    return v586
                end
            end
            return v_u_21.State()
        end
        v566.Parent = v_u_4.LocalPlayer
    end
    v_u_9.InputBegan:Connect(function()
        -- upvalues: (ref) v_u_32
        v_u_32 = os.clock()
    end)
    v_u_9.WindowFocusReleased:Connect(function()
        -- upvalues: (ref) v_u_33
        v_u_33 = false
    end)
    v_u_9.WindowFocused:Connect(function()
        -- upvalues: (ref) v_u_33
        v_u_33 = true
    end)
    v_u_9.InputChanged:Connect(function(p589)
        -- upvalues: (ref) v_u_32
        if p589.UserInputType == Enum.UserInputType.MouseMovement or (p589.UserInputType == Enum.UserInputType.Gamepad1 or p589.UserInputType == Enum.UserInputType.Touch) then
            v_u_32 = os.clock()
        end
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_25, (ref) v_u_5, (ref) v_u_26, (ref) v_u_27, (ref) v_u_28, (ref) v_u_29, (ref) v_u_543, (ref) v_u_436, (ref) v_u_553, (ref) v_u_35, (ref) v_u_21
        v_u_25 = v_u_5:WaitForChild("BenchRemotes", 60)
        if v_u_25 ~= nil then
            v_u_26 = v_u_25:WaitForChild("Call")
            v_u_27 = v_u_25:WaitForChild("Piece", 10)
            v_u_28 = v_u_25:WaitForChild("Pulse", 10)
            v_u_25:WaitForChild("Event").OnClientEvent:Connect(function(p590, ...)
                -- upvalues: (ref) v_u_29, (ref) v_u_543, (ref) v_u_436, (ref) v_u_553, (ref) v_u_35
                if p590 == "record" then
                    local v591, v592, v593 = ...
                    local v594 = v_u_29
                    if v594 and v594.mode == "round" then
                        v_u_543(v594)
                    end
                    v_u_436(v591, v592, v593, 0)
                    for v610, v611 in v_u_35 do
                        task.spawn(v611, p590, ...)
                    end
                    return
                elseif p590 == "stop" then
                    task.spawn(v_u_553, (...))
                    for v610, v611 in v_u_35 do
                        task.spawn(v611, p590, ...)
                    end
                    return
                elseif p590 == "round" then
                    local v599, v600, v601 = ...
                    local v602 = v_u_29
                    if v602 and v602.mode == "round" then
                        if v602.token == v599 then
                            for v610, v611 in v_u_35 do
                                task.spawn(v611, p590, ...)
                            end
                            return
                        end
                        v_u_543(v602)
                        v_u_436(v599, v600, v601, 0, true)
                    else
                        if v602 then
                            for v610, v611 in v_u_35 do
                                task.spawn(v611, p590, ...)
                            end
                            return
                        end
                        v_u_436(v599, v600, v601, 0, true)
                    end
                    for v610, v611 in v_u_35 do
                        task.spawn(v611, p590, ...)
                    end
                else
                    if p590 == "roundEnd" then
                        local v609 = v_u_29
                        if v609 and (v609.mode == "round" and v609.token == ...) then
                            v_u_543(v609)
                        end
                    end
                    for v610, v611 in v_u_35 do
                        task.spawn(v611, p590, ...)
                    end
                end
            end)
            local v612 = v_u_21.Call("sync")
            if type(v612) == "table" and (v612.token and v_u_29 == nil) then
                if v612.mode == "round" then
                    local v613 = v612.token
                    local v614 = v612.id
                    local v615 = v612.elapsed
                    local v616 = v_u_29
                    if v616 and v616.mode == "round" then
                        if v616.token == v613 then
                            return
                        end
                        v_u_543(v616)
                    elseif v616 then
                        return
                    end
                    v_u_436(v613, v612, v614, v615, true)
                    return
                end
                v_u_436(v612.token, v612, v612.id, v612.elapsed)
            end
        end
    end)
end
function v_u_21.State() -- name: State
    -- upvalues: (ref) v_u_29, (copy) v_u_34, (copy) v_u_24, (copy) v_u_31, (ref) v_u_32, (copy) v_u_12
    local v617 = v_u_29
    local v618 = {}
    local v619
    if v617 then
        v619 = v617.mode
    else
        v619 = v617
    end
    v618.mode = v619
    local v620
    if v617 then
        v620 = v617.id
    else
        v620 = v617
    end
    v618.id = v620
    local v621
    if v617 then
        v621 = v617.seq
    else
        v621 = v617
    end
    v618.seq = v621
    v618.rows = v617 and #v617.series.rows or v617
    v618.events = v617 and #v617.events or v617
    local v622
    if v617 then
        local v623 = v617.pieceBytes / 1024
        v622 = math.round(v623)
    else
        v622 = v617
    end
    v618.pieceKB = v622
    v618.load = v_u_34
    for v626, v625 in v_u_24 do
        if not v_u_31[v625] then
            continue
        end
    end
    local v626 = 0
    v618.menu = v626
    local v627 = os.clock() - v_u_32
    v618.idle = math.round(v627)
    local v628
    if v617 then
        v628 = v617.errors.n
    else
        v628 = v617
    end
    v618.errors = v628
    v618.ui = v_u_12.Ui ~= nil
    if v617 then
        v617 = v617.pulse
    end
    v618.pulse = v617
    return v618
end
return v_u_21
