local v_u_1 = game:GetService("ServerScriptService")
local function v_u_13(p2, p3) -- name: setHealth
    if p2:GetAttribute("Ghost") then
        return ("%s is a ghost (waiting to respawn): no health to set."):format(p2.Name)
    end
    local v4 = p2.Character
    if v4 then
        v4 = v4:FindFirstChildOfClass("Humanoid")
    end
    if not v4 or v4.Health <= 0 then
        return ("%s has no living character."):format(p2.Name)
    end
    local v5 = v4.Health
    local v6 = v4.MaxHealth
    if p3 < 0 then
        v4.Health = v4.MaxHealth
    else
        local v7 = v4:GetAttribute("CmdBaseMaxHealth")
        if v7 == nil then
            v4:SetAttribute("CmdBaseMaxHealth", v6)
            v7 = v6
        end
        v4.MaxHealth = math.max(v7, p3)
        v4.Health = p3
    end
    local v8
    if v4.MaxHealth == v6 then
        v8 = ""
    else
        local v9 = v4.MaxHealth > (v4:GetAttribute("CmdBaseMaxHealth") or v6)
        v8 = (" (max %d -> %d%s)"):format(v6, v4.MaxHealth, v9 and ", this life only" or ", back to normal")
    end
    local v10 = p2.Name
    local v11 = math.round(v5)
    local v12 = v4.Health
    return ("%s: health %d -> %d%s."):format(v10, v11, math.round(v12), v8)
end
return function(p14, p15, p16, p17)
    -- upvalues: (copy) v_u_13, (copy) v_u_1
    local v18 = p17 or p14.Executor
    if p15 == "health" then
        return v_u_13(v18, p16)
    end
    local v19 = v_u_1:WaitForChild("Services")
    local v20, v21, v22
    if p15 == "points" then
        local v23 = require(v19:WaitForChild("BuildService"))
        local v24 = v23.GivePoints(v18, 0)
        v20, v21 = v23.GivePoints(v18, p16 - v24)
        v22 = "build points"
    else
        local v25 = require(v19:WaitForChild("PlayerDataService"))
        if not v25.IsLoaded(v18) then
            return v18.Name .. "\'s data hasn\'t loaded yet. Try again in a moment."
        end
        if p15 == "heads" then
            v20 = v25.Heads(v18)
            v25.SetHeads(v18, p16)
            v21 = v25.Heads(v18)
            v22 = "worm heads"
        else
            v20 = v25.Tickets(v18)
            v25.SetTickets(v18, p16)
            v21 = v25.Tickets(v18)
            v22 = "tickets"
        end
    end
    return ("%s: %d -> %d %s."):format(v18.Name, v20, v21, v22)
end
