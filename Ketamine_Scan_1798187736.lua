local v_u_1 = require("./spawn")
return function() -- name: signal
    -- upvalues: (copy) v_u_1
    local v_u_2 = {}
    local v_u_3 = 0
    return function(p_u_4) -- name: subscribe
        -- upvalues: (copy) v_u_2, (ref) v_u_3
        local v5 = v_u_2
        table.insert(v5, p_u_4)
        v_u_3 = v_u_3 + 1
        return function()
            -- upvalues: (ref) v_u_2, (copy) p_u_4, (ref) v_u_3
            local v6 = table.find(v_u_2, p_u_4)
            if v6 then
                v_u_2[v6] = v_u_2[v_u_3]
                v_u_2[v_u_3] = nil
                v_u_3 = v_u_3 - 1
            end
        end
    end, function(...) -- name: fire
        -- upvalues: (ref) v_u_3, (ref) v_u_1, (copy) v_u_2
        for v7 = v_u_3, 1, -1 do
            v_u_1(v_u_2[v7], ...)
        end
    end
end
