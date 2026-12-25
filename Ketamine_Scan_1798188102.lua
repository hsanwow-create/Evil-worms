local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("ServerScriptService")
local v_u_3 = {
    ["heads"] = "worm heads",
    ["tickets"] = "tickets",
    ["points"] = "build points"
}
local function v_u_9(p4) -- name: weaponIds
    -- upvalues: (copy) v_u_1
    if p4 ~= "all" then
        return { p4 }
    end
    local v5 = require(v_u_1:WaitForChild("Services"):WaitForChild("ShopService"):WaitForChild("WeaponCatalog"))
    local v6 = {}
    for _, v7 in v5.Weapons do
        if v5.Starter[v7.Slot] == v7.Id then
            continue
        end
        local v8 = v7.Id
        table.insert(v6, v8)
    end
    return v6
end
local function v_u_15(p10, p11) -- name: wrapIds
    -- upvalues: (copy) v_u_1
    local v12 = {}
    for _, v13 in require(v_u_1:WaitForChild("Services"):WaitForChild("WrapService"):WaitForChild("WrapCatalog")).Wraps do
        if v13.How == "Free" or not p11 and v13.How == "Vip" or p10 ~= "all" and v13.Id ~= p10 then
            continue
        end
        local v14 = v13.Id
        table.insert(v12, v14)
    end
    return v12
end
return function(p16, p17, p18, p19)
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_9, (copy) v_u_15
    local v20 = v_u_2:WaitForChild("Services")
    local v21 = require(v20:WaitForChild("PlayerDataService"))
    local v22 = p16.Name == "take"
    if p17 == "vip" then
        p19 = p18
    end
    local v23 = p19 or p16.Executor
    if p17 == "points" or v21.IsLoaded(v23) then
        local v24 = v_u_3[p17]
        if v24 then
            if v22 then
                p18 = -p18
            end
            local v25, v26
            if p17 == "heads" then
                v25 = v21.Heads(v23)
                v21.SetHeads(v23, v25 + p18)
                v26 = v21.Heads(v23)
            elseif p17 == "tickets" then
                v25 = v21.Tickets(v23)
                v21.SetTickets(v23, v25 + p18)
                v26 = v21.Tickets(v23)
            else
                local v27 = require(v20:WaitForChild("BuildService"))
                local v28 = v27.GivePoints(v23, 0)
                local v29 = v27.GivePoints
                local v30 = -v28
                v25, v26 = v29(v23, (math.max(p18, v30)))
            end
            return ("%s: %d -> %d %s."):format(v23.Name, v25, v26, v24)
        elseif p17 == "vip" then
            v21.SetVip(v23, "Given", not v22)
            local v31 = v23:GetAttribute("Vip") == true
            if v22 and v31 then
                return v23.Name .. " bought the VIP pass, so they stay VIP."
            else
                return v23.Name .. (v31 and " is VIP now (saved)." or " isn\'t VIP any more.")
            end
        else
            if v22 and p17 == "weapon" then
                local v32 = require(v_u_1:WaitForChild("Services"):WaitForChild("ShopService"):WaitForChild("WeaponCatalog"))
                local v33 = v32.ById[p18]
                if v33 and v32.Starter[v33.Slot] == p18 then
                    return ("Everyone keeps the %s: it is the gun they start with."):format(p18)
                end
            end
            local v34
            if p17 == "weapon" then
                v34 = v_u_9(p18)
            else
                v34 = v_u_15(p18, v22)
            end
            if #v34 == 0 then
                return "The VIP wrap comes with VIP: use `give vip`."
            else
                for _, v35 in v34 do
                    if p17 == "weapon" then
                        v21.SetWeaponOwned(v23, v35, not v22)
                    else
                        v21.SetWrapOwned(v23, v35, not v22)
                    end
                end
                local v36
                if p18 == "all" then
                    v36 = ("all %d %ss"):format(#v34, p17)
                else
                    v36 = ("the %s %s"):format(p18, p17)
                end
                if v22 then
                    return ("Took %s from %s (saved)."):format(v36, v23.Name) .. (p17 == "weapon" and " A gun they are holding stays until their next life." or "")
                else
                    return ("%s owns %s now (saved).%s"):format(v23.Name, v36, p17 == "weapon" and " They equip it in the weapons menu." or "")
                end
            end
        end
    else
        return v23.Name .. "\'s data hasn\'t loaded yet. Try again in a moment."
    end
end
