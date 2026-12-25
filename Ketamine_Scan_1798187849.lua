local v_u_1 = require(script.Parent.Task)
local v_u_2 = require(game:GetService("ReplicatedStorage"):WaitForChild("WormSwarm"):WaitForChild("ClientPerf"))
local v_u_3 = {}
local v_u_4 = {}
v_u_3.__index = v_u_3
v_u_3.Type = "Signal"
function v_u_3.Connect(p5, p_u_6) -- name: Connect
    -- upvalues: (copy) v_u_2, (copy) v_u_4
    local v_u_7 = p5.PerfName
    if v_u_7 then
        p_u_6 = v_u_2.On and function(...)
            -- upvalues: (ref) v_u_2, (copy) p_u_6, (copy) v_u_7
            local v8 = v_u_2.Start()
            p_u_6(...)
            v_u_2.Stop(v_u_7, v8)
        end or p_u_6
    end
    local v9 = v_u_4
    local v10 = setmetatable({}, v9)
    v10.Previous = p5.Previous
    v10.Next = p5
    v10.Once = false
    v10.Function = p_u_6
    p5.Previous.Next = v10
    p5.Previous = v10
    return v10
end
function v_u_3.Once(p11, p12) -- name: Once
    -- upvalues: (copy) v_u_4
    local v13 = v_u_4
    local v14 = setmetatable({}, v13)
    v14.Previous = p11.Previous
    v14.Next = p11
    v14.Once = true
    v14.Function = p12
    p11.Previous.Next = v14
    p11.Previous = v14
    return v14
end
function v_u_3.Wait(p15) -- name: Wait
    -- upvalues: (copy) v_u_4
    local v16 = v_u_4
    local v17 = setmetatable({}, v16)
    v17.Previous = p15.Previous
    v17.Next = p15
    v17.Once = true
    v17.Thread = coroutine.running()
    p15.Previous.Next = v17
    p15.Previous = v17
    return coroutine.yield()
end
function v_u_3.Fire(p18, ...) -- name: Fire
    -- upvalues: (copy) v_u_1
    local v19 = p18.Next
    while v19.Type == "Connection" do
        if v19.Function then
            v_u_1:Defer(v19.Function, ...)
        else
            task.defer(v19.Thread, ...)
        end
        if v19.Once then
            v19.Previous.Next = v19.Next
            v19.Next.Previous = v19.Previous
        end
        v19 = v19.Next
    end
end
v_u_4.__index = v_u_4
v_u_4.Type = "Connection"
function v_u_4.Disconnect(p20) -- name: Disconnect
    p20.Previous.Next = p20.Next
    p20.Next.Previous = p20.Previous
end
return function() -- name: Constructor
    -- upvalues: (copy) v_u_3
    local v21 = v_u_3
    local v22 = setmetatable({}, v21)
    v22.Previous = v22
    v22.Next = v22
    return v22
end
