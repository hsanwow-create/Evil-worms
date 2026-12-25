local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = {
    ["Changed"] = require(v1:WaitForChild("Packages"):WaitForChild("Signal")).new()
}
local v_u_3 = false
function v_u_2.IsOpen() -- name: IsOpen
    -- upvalues: (ref) v_u_3
    return v_u_3
end
function v_u_2.SetOpen(p4) -- name: SetOpen
    -- upvalues: (ref) v_u_3, (copy) v_u_2
    if typeof(p4) == "boolean" and p4 ~= v_u_3 then
        v_u_3 = p4
        v_u_2.Changed:Fire(v_u_3)
    end
end
function v_u_2.Toggle() -- name: Toggle
    -- upvalues: (copy) v_u_2, (ref) v_u_3
    v_u_2.SetOpen(not v_u_3)
    return v_u_3
end
return v_u_2
