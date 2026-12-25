local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("RunService")
local v_u_3 = require(v1:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatPackets"))
local v_u_4 = require(v1:WaitForChild("WormSwarm"):WaitForChild("BenchHooks"))
local v_u_5 = {}
local v_u_6 = buffer.create(4096)
local v_u_7 = 0
local function v_u_13(p8) -- name: room
    -- upvalues: (ref) v_u_7, (ref) v_u_6
    if v_u_7 + p8 > buffer.len(v_u_6) then
        local v9 = buffer.create
        local v10 = buffer.len(v_u_6) * 2
        local v11 = v_u_7 + p8
        local v12 = v9((math.max(v10, v11)))
        buffer.copy(v12, 0, v_u_6, 0, v_u_7)
        v_u_6 = v12
    end
end
function v_u_5.Flush() -- name: Flush
    -- upvalues: (ref) v_u_7, (ref) v_u_6, (copy) v_u_3
    if v_u_7 ~= 0 then
        local v14 = buffer.create(v_u_7)
        buffer.copy(v14, 0, v_u_6, 0, v_u_7)
        v_u_7 = 0
        v_u_3.WormEvents:Fire(v14)
    end
end
function v_u_5.Health(p15, p16) -- name: Health
    -- upvalues: (copy) v_u_4, (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_4.C then
        v_u_4.Count("wormHits")
    end
    if v_u_7 + 3 + 1 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(4)
    local v17 = v_u_6
    local v18 = v_u_7
    buffer.writeu8(v17, v18, 1)
    local v19 = v_u_6
    local v20 = v_u_7 + 1
    buffer.writeu16(v19, v20, p15)
    v_u_7 = v_u_7 + 3
    local v21 = v_u_6
    local v22 = v_u_7
    local v23 = p16 + 0.5
    local v24 = math.floor(v23)
    local v25 = math.clamp(v24, 0, 255)
    buffer.writeu8(v21, v22, v25)
    v_u_7 = v_u_7 + 1
end
function v_u_5.Died(p26, p27) -- name: Died
    -- upvalues: (copy) v_u_4, (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_4.C then
        v_u_4.Count("wormDeaths")
    end
    if v_u_7 + 3 + 12 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(15)
    local v28 = v_u_6
    local v29 = v_u_7
    buffer.writeu8(v28, v29, 2)
    local v30 = v_u_6
    local v31 = v_u_7 + 1
    buffer.writeu16(v30, v31, p26)
    v_u_7 = v_u_7 + 3
    local v32 = v_u_6
    local v33 = v_u_7
    local v34 = p27.X
    buffer.writef32(v32, v33, v34)
    local v35 = v_u_6
    local v36 = v_u_7 + 4
    local v37 = p27.Y
    buffer.writef32(v35, v36, v37)
    local v38 = v_u_6
    local v39 = v_u_7 + 8
    local v40 = p27.Z
    buffer.writef32(v38, v39, v40)
    v_u_7 = v_u_7 + 12
end
function v_u_5.Respawned(p41) -- name: Respawned
    -- upvalues: (copy) v_u_4, (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_4.C then
        v_u_4.Count("wormRespawns")
    end
    if v_u_7 + 3 + 0 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(3)
    local v42 = v_u_6
    local v43 = v_u_7
    buffer.writeu8(v42, v43, 3)
    local v44 = v_u_6
    local v45 = v_u_7 + 1
    buffer.writeu16(v44, v45, p41)
    v_u_7 = v_u_7 + 3
end
function v_u_5.Appeared(p46) -- name: Appeared
    -- upvalues: (copy) v_u_4, (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_4.C then
        v_u_4.Count("wormAppears")
    end
    if v_u_7 + 3 + 0 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(3)
    local v47 = v_u_6
    local v48 = v_u_7
    buffer.writeu8(v47, v48, 4)
    local v49 = v_u_6
    local v50 = v_u_7 + 1
    buffer.writeu16(v49, v50, p46)
    v_u_7 = v_u_7 + 3
end
function v_u_5.Frozen(p51) -- name: Frozen
    -- upvalues: (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_7 + 3 + 0 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(3)
    local v52 = v_u_6
    local v53 = v_u_7
    buffer.writeu8(v52, v53, 5)
    local v54 = v_u_6
    local v55 = v_u_7 + 1
    buffer.writeu16(v54, v55, p51)
    v_u_7 = v_u_7 + 3
end
function v_u_5.Thawed(p56) -- name: Thawed
    -- upvalues: (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_7 + 3 + 0 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(3)
    local v57 = v_u_6
    local v58 = v_u_7
    buffer.writeu8(v57, v58, 6)
    local v59 = v_u_6
    local v60 = v_u_7 + 1
    buffer.writeu16(v59, v60, p56)
    v_u_7 = v_u_7 + 3
end
function v_u_5.Ignited(p61) -- name: Ignited
    -- upvalues: (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_7 + 3 + 0 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(3)
    local v62 = v_u_6
    local v63 = v_u_7
    buffer.writeu8(v62, v63, 7)
    local v64 = v_u_6
    local v65 = v_u_7 + 1
    buffer.writeu16(v64, v65, p61)
    v_u_7 = v_u_7 + 3
end
function v_u_5.Doused(p66) -- name: Doused
    -- upvalues: (ref) v_u_7, (copy) v_u_5, (copy) v_u_13, (ref) v_u_6
    if v_u_7 + 3 + 0 > 60000 then
        v_u_5.Flush()
    end
    v_u_13(3)
    local v67 = v_u_6
    local v68 = v_u_7
    buffer.writeu8(v67, v68, 8)
    local v69 = v_u_6
    local v70 = v_u_7 + 1
    buffer.writeu16(v69, v70, p66)
    v_u_7 = v_u_7 + 3
end
function v_u_5.SendTo(p_u_71, p72) -- name: SendTo
    -- upvalues: (copy) v_u_3
    local v_u_73 = buffer.create(4096)
    local v_u_74 = 0
    local function v_u_81(p75) -- name: reserve
        -- upvalues: (ref) v_u_74, (ref) v_u_73, (ref) v_u_3, (copy) p_u_71
        if v_u_74 + p75 > 60000 and v_u_74 ~= 0 then
            local v76 = buffer.create(v_u_74)
            buffer.copy(v76, 0, v_u_73, 0, v_u_74)
            v_u_74 = 0
            v_u_3.WormEvents:FireClient(p_u_71, v76)
        end
        if v_u_74 + p75 > buffer.len(v_u_73) then
            local v77 = buffer.create
            local v78 = buffer.len(v_u_73) * 2
            local v79 = v_u_74 + p75
            local v80 = v77((math.max(v78, v79)))
            buffer.copy(v80, 0, v_u_73, 0, v_u_74)
            v_u_73 = v80
        end
    end
    p72(function(p82, p83)
        -- upvalues: (copy) v_u_81, (ref) v_u_73, (ref) v_u_74
        v_u_81(15)
        local v84 = v_u_73
        local v85 = v_u_74
        buffer.writeu8(v84, v85, 2)
        local v86 = v_u_73
        local v87 = v_u_74 + 1
        buffer.writeu16(v86, v87, p82)
        local v88 = v_u_73
        local v89 = v_u_74 + 3
        local v90 = p83.X
        buffer.writef32(v88, v89, v90)
        local v91 = v_u_73
        local v92 = v_u_74 + 7
        local v93 = p83.Y
        buffer.writef32(v91, v92, v93)
        local v94 = v_u_73
        local v95 = v_u_74 + 11
        local v96 = p83.Z
        buffer.writef32(v94, v95, v96)
        v_u_74 = v_u_74 + 15
    end, function(p97, p98)
        -- upvalues: (copy) v_u_81, (ref) v_u_73, (ref) v_u_74
        v_u_81(4)
        local v99 = v_u_73
        local v100 = v_u_74
        buffer.writeu8(v99, v100, 1)
        local v101 = v_u_73
        local v102 = v_u_74 + 1
        buffer.writeu16(v101, v102, p97)
        local v103 = v_u_73
        local v104 = v_u_74 + 3
        local v105 = p98 + 0.5
        local v106 = math.floor(v105)
        local v107 = math.clamp(v106, 0, 255)
        buffer.writeu8(v103, v104, v107)
        v_u_74 = v_u_74 + 4
    end)
    if v_u_74 ~= 0 then
        local v108 = buffer.create(v_u_74)
        buffer.copy(v108, 0, v_u_73, 0, v_u_74)
        v_u_74 = 0
        v_u_3.WormEvents:FireClient(p_u_71, v108)
    end
end
local v_u_109 = {
    ["Health"] = {},
    ["Died"] = {},
    ["Respawned"] = {},
    ["Appeared"] = {},
    ["Frozen"] = {},
    ["Thawed"] = {},
    ["Ignited"] = {},
    ["Doused"] = {}
}
function v_u_5.Both(p110, p111, p112) -- name: Both
    -- upvalues: (copy) v_u_109
    p110.OnClientEvent:Connect(p112)
    local v113 = v_u_109[p111]
    table.insert(v113, p112)
end
function v_u_5.On(p114, p115) -- name: On
    -- upvalues: (copy) v_u_109
    local v116 = v_u_109[p114]
    table.insert(v116, p115)
end
local v_u_117 = require(v1:WaitForChild("WormSwarm"):WaitForChild("SpikeLog"))
local function v_u_122(p118, ...) -- name: call
    for _, v119 in p118 do
        local v120, v121 = pcall(v119, ...)
        if v120 then
            continue
        end
        warn("WormEvents handler:", v121)
    end
end
if v2:IsClient() then
    v_u_3.WormEvents.OnClientEvent:Connect(function(p123)
        -- upvalues: (copy) v_u_117, (copy) v_u_122, (copy) v_u_109
        local v124 = buffer.len(p123)
        local v125 = 0
        while v125 + 3 <= v124 do
            local v126 = buffer.readu8(p123, v125)
            local v127 = v125 + 1
            local v128 = buffer.readu16(p123, v127)
            v125 = v125 + 3
            if v126 == 1 then
                v_u_117.Count("evHealth")
                v_u_122(v_u_109.Health, v128, (buffer.readu8(p123, v125)))
                v125 = v125 + 1
            elseif v126 == 2 then
                local v129 = buffer.readf32(p123, v125)
                local v130 = v125 + 4
                local v131 = buffer.readf32(p123, v130)
                local v132 = v125 + 8
                local v133 = buffer.readf32(p123, v132)
                local v134 = Vector3.new(v129, v131, v133)
                v125 = v125 + 12
                v_u_117.Count("evDied")
                v_u_122(v_u_109.Died, v128, v134)
            elseif v126 == 3 then
                v_u_117.Count("evRespawned")
                v_u_122(v_u_109.Respawned, v128)
            elseif v126 == 4 then
                v_u_117.Count("evAppeared")
                v_u_122(v_u_109.Appeared, v128)
            elseif v126 == 5 then
                v_u_122(v_u_109.Frozen, v128)
            elseif v126 == 6 then
                v_u_122(v_u_109.Thawed, v128)
            elseif v126 == 7 then
                v_u_122(v_u_109.Ignited, v128)
            else
                if v126 ~= 8 then
                    break
                end
                v_u_122(v_u_109.Doused, v128)
            end
        end
    end)
end
return v_u_5
