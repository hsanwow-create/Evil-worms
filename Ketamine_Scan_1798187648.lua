local script = game:GetService("ReplicatedStorage").Packages.Packet
local v_u_1 = require(script.Signal)
local v_u_2 = require(script.Task)
local v3 = require(script.Types)
local v_u_4 = nil
local v_u_5 = nil
local v_u_6 = nil
local v_u_7 = nil
local v_u_8 = nil
local v_u_9 = game:GetService("RunService")
local v_u_10 = require(game:GetService("ReplicatedStorage"):WaitForChild("WormSwarm"):WaitForChild("ClientPerf"))
local v_u_11 = require(game:GetService("ReplicatedStorage"):WaitForChild("WormSwarm"):WaitForChild("BenchHooks"))
local v12 = game:GetService("Players")
local v_u_13 = v3.Reads
local v_u_14 = v3.Writes
local v_u_15 = v3.Import
local v_u_16 = v3.Export
local v_u_17 = v3.Truncate
local v_u_18 = v3.Ended
local v_u_19 = v_u_13.NumberU8
local v_u_20 = v_u_14.NumberU8
local v_u_21 = v_u_13.NumberU16
local v_u_22 = v_u_14.NumberU16
local v_u_23 = {}
local v_u_24 = {}
local v_u_25 = nil
local v_u_26 = nil
local v_u_27 = nil
local v_u_28 = nil
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = {
    ["Buffer"] = nil,
    ["BufferLength"] = 128,
    ["BufferOffset"] = 0,
    ["Instances"] = nil,
    ["InstancesOffset"] = 0,
    ["Buffer"] = buffer.create(128),
    ["Instances"] = {}
}
local function v38(_, p32, ...) -- name: Constructor
    -- upvalues: (copy) v_u_24, (copy) v_u_23, (copy) v_u_9, (ref) v_u_29, (copy) v_u_1, (ref) v_u_28, (ref) v_u_30, (ref) v_u_4
    local v33 = v_u_24[p32]
    if v33 then
        return v33
    end
    local v34 = v_u_23
    local v35 = setmetatable({}, v34)
    v35.Name = p32
    v35.NetIn = "in " .. p32
    if v_u_9:IsServer() then
        v35.Id = v_u_29
        v35.OnServerEvent = v_u_1()
        v_u_28:SetAttribute(p32, v_u_29)
        v_u_24[v_u_29] = v35
        v_u_29 = v_u_29 + 1
    else
        v35.Id = v_u_28:GetAttribute(p32)
        v35.OnClientEvent = v_u_1()
        v35.OnClientEvent.PerfName = p32
        if v35.Id then
            v_u_24[v35.Id] = v35
            if v_u_30 then
                v_u_30(v35.Id)
            end
        end
    end
    local v36, v37 = v_u_4(table.pack(...))
    v35.Reads = v36
    v35.Writes = v37
    v_u_24[v35.Name] = v35
    return v35
end
v_u_23.__index = v_u_23
v_u_23.Type = "Packet"
function v_u_23.Response(p39, ...) -- name: Response
    -- upvalues: (ref) v_u_4
    p39.ResponseTimeout = p39.ResponseTimeout or 10
    local v40, v41 = v_u_4(table.pack(...))
    p39.ResponseReads = v40
    p39.ResponseWrites = v41
    return p39
end
function v_u_23.Fire(p42, ...) -- name: Fire
    -- upvalues: (copy) v_u_9, (ref) v_u_27, (copy) v_u_15, (ref) v_u_31, (copy) v_u_20, (copy) v_u_2, (ref) v_u_8, (ref) v_u_7, (copy) v_u_16, (copy) v_u_11
    if not p42.ResponseReads then
        local v43 = not v_u_11.Net and 0 or v_u_31.BufferOffset
        v_u_15(v_u_31)
        v_u_20(p42.Id)
        v_u_7(p42.Writes, { ... })
        v_u_31 = v_u_16()
        if v_u_11.Net then
            v_u_11.NetAdd(p42.Name, v_u_31.BufferOffset - v43)
        end
        return
    end
    if v_u_9:IsServer() then
        error("You must use FireClient(player)", 2)
    end
    local v44 = nil
    for _ = 1, 128 do
        v44 = v_u_27[v_u_27.Index]
        if not v44 then
            break
        end
        v_u_27.Index = (v_u_27.Index + 1) % 128
    end
    if v44 then
        error("Cannot have more than 128 yielded threads", 2)
    end
    v_u_15(v_u_31)
    v_u_20(p42.Id)
    v_u_20(v_u_27.Index)
    v_u_27[v_u_27.Index] = {
        ["Yielded"] = coroutine.running(),
        ["Timeout"] = v_u_2:Delay(p42.ResponseTimeout, v_u_8, v_u_27, v_u_27.Index, p42.ResponseTimeoutValue)
    }
    v_u_27.Index = (v_u_27.Index + 1) % 128
    v_u_7(p42.Writes, { ... })
    v_u_31 = v_u_16()
    return coroutine.yield()
end
function v_u_23.FireClient(p45, p46, ...) -- name: FireClient
    -- upvalues: (ref) v_u_26, (copy) v_u_15, (ref) v_u_25, (copy) v_u_20, (copy) v_u_2, (ref) v_u_8, (ref) v_u_7, (copy) v_u_16, (copy) v_u_11
    if p46.Parent == nil then
        return
    end
    if not p45.ResponseReads then
        local v47 = v_u_11.Net
        local v48 = v_u_25[p46]
        local v49 = not (v47 and v48) and 0 or v48.BufferOffset
        v_u_15(v48 or {
            ["Buffer"] = nil,
            ["BufferLength"] = 128,
            ["BufferOffset"] = 0,
            ["Instances"] = nil,
            ["InstancesOffset"] = 0,
            ["Buffer"] = buffer.create(128),
            ["Instances"] = {}
        })
        v_u_20(p45.Id)
        v_u_7(p45.Writes, { ... })
        local v50 = v_u_16()
        v_u_25[p46] = v50
        if v47 then
            v_u_11.NetAdd(p45.Name, v50.BufferOffset - v49)
        end
        return
    end
    local v51 = v_u_26[p46]
    if v51 == nil then
        v51 = {
            ["Index"] = 0
        }
        v_u_26[p46] = v51
    end
    local v52 = nil
    for _ = 1, 128 do
        v52 = v51[v51.Index]
        if not v52 then
            break
        end
        v51.Index = (v51.Index + 1) % 128
    end
    if not v52 then
        v_u_15(v_u_25[p46] or {
            ["Buffer"] = nil,
            ["BufferLength"] = 128,
            ["BufferOffset"] = 0,
            ["Instances"] = nil,
            ["InstancesOffset"] = 0,
            ["Buffer"] = buffer.create(128),
            ["Instances"] = {}
        })
        v_u_20(p45.Id)
        v_u_20(v51.Index)
        v51[v51.Index] = {
            ["Yielded"] = coroutine.running(),
            ["Timeout"] = v_u_2:Delay(p45.ResponseTimeout, v_u_8, v51, v51.Index, p45.ResponseTimeoutValue)
        }
        v51.Index = (v51.Index + 1) % 128
        v_u_7(p45.Writes, { ... })
        v_u_25[p46] = v_u_16()
        return coroutine.yield()
    end
    error("Cannot have more than 128 yielded threads", 2)
end
function v_u_23.Serialize(p53, ...) -- name: Serialize
    -- upvalues: (copy) v_u_15, (ref) v_u_7, (copy) v_u_17
    v_u_15({
        ["Buffer"] = nil,
        ["BufferLength"] = 128,
        ["BufferOffset"] = 0,
        ["Instances"] = nil,
        ["InstancesOffset"] = 0,
        ["Buffer"] = buffer.create(128),
        ["Instances"] = {}
    })
    v_u_7(p53.Writes, { ... })
    return v_u_17()
end
function v_u_23.Deserialize(p54, p55, p56) -- name: Deserialize
    -- upvalues: (copy) v_u_15, (ref) v_u_6
    v_u_15({
        ["Buffer"] = nil,
        ["BufferLength"] = nil,
        ["BufferOffset"] = 0,
        ["Instances"] = nil,
        ["InstancesOffset"] = 0,
        ["Buffer"] = p55,
        ["BufferLength"] = buffer.len(p55),
        ["Instances"] = p56 or {}
    })
    return v_u_6(p54.Reads)
end
v_u_4 = function(p57) -- name: ParametersToFunctions
    -- upvalues: (ref) v_u_5, (copy) v_u_13, (copy) v_u_14
    local v58 = #p57
    local v59 = table.create(v58)
    local v60 = #p57
    local v61 = table.create(v60)
    for v62, v63 in ipairs(p57) do
        if type(v63) == "table" then
            local v64, v65 = v_u_5(v63)
            v59[v62] = v64
            v61[v62] = v65
        else
            local v66 = v_u_13[v63]
            local v67 = v_u_14[v63]
            v59[v62] = v66
            v61[v62] = v67
        end
    end
    return v59, v61
end
v_u_5 = function(p68) -- name: TableToFunctions
    -- upvalues: (ref) v_u_5, (copy) v_u_13, (copy) v_u_14, (copy) v_u_21, (copy) v_u_22
    if #p68 == 1 then
        local v69 = p68[1]
        local v_u_70, v_u_71
        if type(v69) == "table" then
            v_u_70, v_u_71 = v_u_5(v69)
        else
            v_u_70 = v_u_13[v69]
            v_u_71 = v_u_14[v69]
        end
        return function()
            -- upvalues: (ref) v_u_21, (ref) v_u_70
            local v72 = v_u_21()
            local v73 = table.create(v72)
            for v74 = 1, v72 do
                v73[v74] = v_u_70()
            end
            return v73
        end, function(p75)
            -- upvalues: (ref) v_u_22, (ref) v_u_71
            v_u_22(#p75)
            for _, v76 in p75 do
                v_u_71(v76)
            end
        end
    end
    local v_u_77 = {}
    for v78, _ in p68 do
        table.insert(v_u_77, v78)
    end
    table.sort(v_u_77)
    local v79 = #v_u_77
    local v_u_80 = table.create(v79)
    local v81 = #v_u_77
    local v_u_82 = table.create(v81)
    for v83, v84 in v_u_77 do
        local v85 = p68[v84]
        if type(v85) == "table" then
            local v86, v87 = v_u_5(v85)
            v_u_80[v83] = v86
            v_u_82[v83] = v87
        else
            local v88 = v_u_13[v85]
            local v89 = v_u_14[v85]
            v_u_80[v83] = v88
            v_u_82[v83] = v89
        end
    end
    return function()
        -- upvalues: (copy) v_u_80, (copy) v_u_77
        local v90 = {}
        for v91, v92 in v_u_80 do
            v90[v_u_77[v91]] = v92()
        end
        return v90
    end, function(p93)
        -- upvalues: (copy) v_u_82, (copy) v_u_77
        for v94, v95 in v_u_82 do
            v95(p93[v_u_77[v94]])
        end
    end
end
v_u_6 = function(p96) -- name: ReadParameters
    local v97 = #p96
    local v98 = table.create(v97)
    for v99, v100 in p96 do
        v98[v99] = v100()
    end
    return table.unpack(v98)
end
v_u_7 = function(p101, p102) -- name: WriteParameters
    for v103, v104 in p101 do
        v104(p102[v103])
    end
end
v_u_8 = function(p105, p106, p107) -- name: Timeout
    local v108 = p105[p106]
    task.defer(v108.Yielded, p107)
    p105[p106] = nil
end
if v_u_9:IsServer() then
    v_u_25 = {}
    v_u_26 = {}
    v_u_29 = 0
    v_u_28 = Instance.new("RemoteEvent", script)
    local v_u_109 = {}
    local v_u_116 = task.spawn(function()
        -- upvalues: (ref) v_u_31, (ref) v_u_28, (ref) v_u_25
        while true do
            coroutine.yield()
            if v_u_31.BufferOffset > 0 then
                local v110 = buffer.create(v_u_31.BufferOffset)
                buffer.copy(v110, 0, v_u_31.Buffer, 0, v_u_31.BufferOffset)
                if v_u_31.InstancesOffset == 0 then
                    v_u_28:FireAllClients(v110)
                else
                    v_u_28:FireAllClients(v110, v_u_31.Instances)
                    v_u_31.InstancesOffset = 0
                    local v111 = v_u_31.Instances
                    table.clear(v111)
                end
                v_u_31.BufferOffset = 0
            end
            for v112, v113 in v_u_25 do
                local v114 = buffer.create(v113.BufferOffset)
                buffer.copy(v114, 0, v113.Buffer, 0, v113.BufferOffset)
                if v113.InstancesOffset == 0 then
                    v_u_28:FireClient(v112, v114)
                else
                    v_u_28:FireClient(v112, v114, v113.Instances)
                end
            end
            local v115 = v_u_25
            table.clear(v115)
        end
    end)
    local function v_u_121(p117, p118, p119, ...)
        -- upvalues: (copy) v_u_9, (copy) v_u_15, (ref) v_u_25, (copy) v_u_20, (ref) v_u_7, (copy) v_u_16
        if p117.OnServerInvoke == nil then
            if v_u_9:IsStudio() then
                warn("OnServerInvoke not found for packet:", p117.Name, "discarding event:", ...)
            end
            return
        else
            local v120 = { p117.OnServerInvoke(p118, ...) }
            if p118.Parent ~= nil then
                v_u_15(v_u_25[p118] or {
                    ["Buffer"] = nil,
                    ["BufferLength"] = 128,
                    ["BufferOffset"] = 0,
                    ["Instances"] = nil,
                    ["InstancesOffset"] = 0,
                    ["Buffer"] = buffer.create(128),
                    ["Instances"] = {}
                })
                v_u_20(p117.Id)
                v_u_20(p119 + 128)
                v_u_7(p117.ResponseWrites, v120)
                v_u_25[p118] = v_u_16()
            end
        end
    end
    local function v_u_138(p122, p123, p124)
        -- upvalues: (copy) v_u_109, (copy) v_u_9, (copy) v_u_11, (copy) v_u_15, (copy) v_u_18, (copy) v_u_24, (copy) v_u_19, (copy) v_u_2, (copy) v_u_121, (ref) v_u_6, (ref) v_u_26
        if typeof(p123) ~= "buffer" then
            return
        end
        if p122.Parent == nil then
            return
        end
        local v125 = os.clock()
        local v126 = v_u_109[p122]
        if v126 == nil then
            v126 = { 96000, v125 }
            v_u_109[p122] = v126
        end
        local v127 = v126[1] + (v125 - v126[2]) * 24000
        local v128 = math.min(96000, v127)
        v126[2] = v125
        local v129 = buffer.len(p123)
        local v130 = math.max(v129, 64)
        if v128 < v130 then
            v126[1] = v128
            if v_u_9:IsStudio() then
                warn(p122.Name, "is exceeding the data/rate limit; some events may be dropped")
            end
            return
        end
        v126[1] = v128 - v130
        local v131 = v_u_11.Net
        if v131 then
            v_u_11.NetAdd("(remote in)", buffer.len(p123))
        end
        v_u_15({
            ["Buffer"] = nil,
            ["BufferLength"] = nil,
            ["BufferOffset"] = 0,
            ["Instances"] = nil,
            ["InstancesOffset"] = 0,
            ["Buffer"] = p123,
            ["BufferLength"] = buffer.len(p123),
            ["Instances"] = p124 or {}
        })
        local v132 = 0
        while v_u_18() == false do
            v132 = v132 + 1
            v126[1] = v126[1] - 24
            if v132 > 256 or v126[1] < 0 then
                local v133 = v126[1]
                v126[1] = math.max(v133, 0)
                if v_u_9:IsStudio() then
                    warn(p122.Name, "sent too many packets in one call; the rest were dropped")
                    return
                end
                break
            end
            local v134 = v_u_24[v_u_19()]
            if v134.ResponseReads then
                local v135 = v_u_19()
                if v135 < 128 then
                    v_u_2:Defer(v_u_121, v134, p122, v135, v_u_6(v134.Reads))
                else
                    local v136 = v135 - 128
                    local v137 = v_u_26[p122][v136]
                    if v137 then
                        task.cancel(v137.Timeout)
                        task.defer(v137.Yielded, v_u_6(v134.ResponseReads))
                        v_u_26[p122][v136] = nil
                    elseif v_u_9:IsStudio() then
                        warn("Response thread not found for packet:", v134.Name, "discarding response:", v_u_6(v134.ResponseReads))
                    else
                        v_u_6(v134.ResponseReads)
                    end
                end
            else
                if v131 then
                    v_u_11.NetAdd(v134.NetIn, 0)
                end
                v134.OnServerEvent:Fire(p122, v_u_6(v134.Reads))
            end
        end
    end
    v_u_28.OnServerEvent:Connect(function(p139, ...)
        -- upvalues: (copy) v_u_138, (copy) v_u_9
        local v140 = v_u_138
        local _, v141 = pcall(v140, p139, ...)
        if v141 and v_u_9:IsStudio() then
            warn(p139.Name, v141)
        end
    end)
    v12.PlayerRemoving:Connect(function(p142)
        -- upvalues: (ref) v_u_25, (ref) v_u_26, (copy) v_u_109
        v_u_25[p142] = nil
        v_u_26[p142] = nil
        v_u_109[p142] = nil
    end)
    v_u_9.Heartbeat:Connect(function(_)
        -- upvalues: (copy) v_u_116
        task.defer(v_u_116)
    end)
else
    v_u_27 = {
        ["Index"] = 0
    }
    v_u_28 = script:WaitForChild("RemoteEvent")
    local v_u_143 = 0
    local v_u_146 = task.spawn(function()
        -- upvalues: (ref) v_u_31, (ref) v_u_28
        while true do
            repeat
                coroutine.yield()
            until v_u_31.BufferOffset > 0
            local v144 = buffer.create(v_u_31.BufferOffset)
            buffer.copy(v144, 0, v_u_31.Buffer, 0, v_u_31.BufferOffset)
            if v_u_31.InstancesOffset == 0 then
                v_u_28:FireServer(v144)
            else
                v_u_28:FireServer(v144, v_u_31.Instances)
                v_u_31.InstancesOffset = 0
                local v145 = v_u_31.Instances
                table.clear(v145)
            end
            v_u_31.BufferOffset = 0
        end
    end)
    local function v_u_150(p147, p148, ...)
        -- upvalues: (copy) v_u_15, (ref) v_u_31, (copy) v_u_20, (ref) v_u_7, (copy) v_u_16
        if p147.OnClientInvoke == nil then
            warn("OnClientInvoke not found for packet:", p147.Name, "discarding event:", ...)
        else
            local v149 = { p147.OnClientInvoke(...) }
            v_u_15(v_u_31)
            v_u_20(p147.Id)
            v_u_20(p148 + 128)
            v_u_7(p147.ResponseWrites, v149)
            v_u_31 = v_u_16()
        end
    end
    local v_u_151 = {}
    local v_u_152 = nil
    local v_u_153 = {}
    local v_u_154 = 0
    local function v_u_166() -- name: drain
        -- upvalues: (copy) v_u_151, (copy) v_u_10, (copy) v_u_11, (copy) v_u_15, (copy) v_u_18, (copy) v_u_16, (copy) v_u_19, (copy) v_u_24, (copy) v_u_153, (ref) v_u_152, (ref) v_u_154, (copy) v_u_166, (copy) v_u_2, (copy) v_u_150, (ref) v_u_6, (ref) v_u_27
        while true do
            if not v_u_151[1] then
                return
            end
            local v_u_155 = v_u_151[1]
            local v156 = v_u_10.Start()
            local v157 = v_u_11.Net
            v_u_15(v_u_155)
            local v158 = false
            while v_u_18() == false do
                local v159 = v_u_16().BufferOffset
                local v_u_160 = v_u_19()
                local v161 = v_u_24[v_u_160]
                if v161 == nil then
                    if not v_u_153[v_u_160] then
                        v_u_155.BufferOffset = v159
                        v158 = true
                        if v_u_152 ~= v_u_160 then
                            v_u_152 = v_u_160
                            v_u_154 = v_u_154 + 1
                            local v_u_162 = v_u_154
                            task.delay(10, function()
                                -- upvalues: (ref) v_u_154, (copy) v_u_162, (ref) v_u_152, (copy) v_u_160, (ref) v_u_151, (copy) v_u_155, (ref) v_u_153, (ref) v_u_166
                                if v_u_154 == v_u_162 and (v_u_152 == v_u_160 and v_u_151[1] == v_u_155) then
                                    v_u_153[v_u_160] = true
                                    warn("[Packet] packet id", v_u_160, "was never defined on this client; dropped the rest of a batch")
                                    v_u_152 = nil
                                    table.remove(v_u_151, 1)
                                    v_u_166()
                                end
                            end)
                        end
                    end
                    break
                end
                if v161.ResponseReads then
                    local v163 = v_u_19()
                    if v163 < 128 then
                        v_u_2:Defer(v_u_150, v161, v163, v_u_6(v161.Reads))
                    else
                        local v164 = v163 - 128
                        local v165 = v_u_27[v164]
                        if v165 then
                            task.cancel(v165.Timeout)
                            task.defer(v165.Yielded, v_u_6(v161.ResponseReads))
                            v_u_27[v164] = nil
                        else
                            warn("Response thread not found for packet:", v161.Name, "discarding response:", v_u_6(v161.ResponseReads))
                        end
                    end
                else
                    if v157 then
                        v_u_11.NetAdd(v161.NetIn, 0)
                    end
                    v161.OnClientEvent:Fire(v_u_6(v161.Reads))
                end
            end
            v_u_10.Stop("(packet decode)", v156)
            if v158 then
                return
            end
            table.remove(v_u_151, 1)
            v_u_152 = nil
        end
    end
    v_u_30 = function(p_u_167)
        -- upvalues: (copy) v_u_153, (ref) v_u_152, (copy) v_u_24, (ref) v_u_154, (copy) v_u_166
        v_u_153[p_u_167] = nil
        if v_u_152 == p_u_167 then
            task.defer(function()
                -- upvalues: (ref) v_u_152, (copy) p_u_167, (ref) v_u_24, (ref) v_u_154, (ref) v_u_166
                if v_u_152 == p_u_167 and v_u_24[p_u_167] then
                    v_u_152 = nil
                    v_u_154 = v_u_154 + 1
                    v_u_166()
                end
            end)
        end
    end
    v_u_28.OnClientEvent:Connect(function(p168, p169)
        -- upvalues: (copy) v_u_11, (copy) v_u_151, (ref) v_u_152, (copy) v_u_166
        if v_u_11.Net then
            v_u_11.NetAdd("(remote in)", buffer.len(p168))
        end
        local v170 = v_u_151
        local v171 = {
            ["Buffer"] = nil,
            ["BufferLength"] = nil,
            ["BufferOffset"] = 0,
            ["Instances"] = nil,
            ["InstancesOffset"] = 0,
            ["Buffer"] = p168,
            ["BufferLength"] = buffer.len(p168),
            ["Instances"] = p169 or {}
        }
        table.insert(v170, v171)
        if v_u_152 == nil then
            v_u_166()
        end
    end)
    local function v_u_177() -- name: requireAllPackets
        for _, v172 in game:GetService("ReplicatedStorage"):GetDescendants() do
            if not v172:IsA("ModuleScript") then
                continue
            end
            local v173 = v172.Name
            if string.sub(v173, -7) ~= "Packets" then
                continue
            end
            local v174 = require
            local v175, v176 = pcall(v174, v172)
            if v175 then
                continue
            end
            warn("[Packet] could not load", v172:GetFullName(), v176)
        end
    end
    task.defer(function()
        -- upvalues: (copy) v_u_177
        v_u_177()
        if not game:IsLoaded() then
            game.Loaded:Wait()
            v_u_177()
        end
    end)
    v_u_28.AttributeChanged:Connect(function(p178)
        -- upvalues: (copy) v_u_24, (ref) v_u_28, (ref) v_u_30
        local v179 = v_u_24[p178]
        if v179 then
            if v179.Id then
                v_u_24[v179.Id] = nil
            end
            v179.Id = v_u_28:GetAttribute(p178)
            if v179.Id then
                v_u_24[v179.Id] = v179
                if v_u_30 then
                    v_u_30(v179.Id)
                end
            end
        end
    end)
    v_u_9.Heartbeat:Connect(function(p180)
        -- upvalues: (ref) v_u_143, (copy) v_u_146
        v_u_143 = v_u_143 + p180
        if v_u_143 > 0.016666666666666666 then
            v_u_143 = v_u_143 % 0.016666666666666666
            task.defer(v_u_146)
        end
    end)
end
local v181 = v3.Types
return setmetatable(v181, {
    ["__call"] = v38
})
