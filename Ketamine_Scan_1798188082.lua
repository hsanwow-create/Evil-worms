local v_u_1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("AdminService"):WaitForChild("ArgTypes"))
local v_u_2 = {
    ["heads"] = {
        ["Type"] = "headsAmount",
        ["Name"] = "amount",
        ["Description"] = "how many worm heads (0-1000000)"
    },
    ["tickets"] = {
        ["Type"] = "ticketsAmount",
        ["Name"] = "amount",
        ["Description"] = "how many tickets (0-100000)"
    },
    ["points"] = {
        ["Type"] = "headsAmount",
        ["Name"] = "amount",
        ["Description"] = "how many build points (gone when the round ends)"
    },
    ["weapon"] = {
        ["Type"] = "ownWeapon",
        ["Name"] = "weapon",
        ["Description"] = "which weapon, gadget or building, or all"
    },
    ["wrap"] = {
        ["Type"] = "wrapName",
        ["Name"] = "wrap",
        ["Description"] = "which wrap, or all"
    },
    ["vip"] = v_u_1.Player()
}
return {
    ["Name"] = "take",
    ["Aliases"] = nil,
    ["Description"] = "Take something back from a player in this server: take heads 500, take weapon AK Bob, take vip Bob.",
    ["Group"] = "Players",
    ["Args"] = nil,
    ["Aliases"] = {},
    ["Args"] = {
        {
            ["Type"] = "giveKind",
            ["Name"] = "what",
            ["Description"] = "heads, tickets, points, weapon, wrap or vip"
        },
        function(p3)
            -- upvalues: (copy) v_u_1, (copy) v_u_2
            local v4 = v_u_1.Value(p3, 1)
            if v4 then
                v4 = v_u_2[v4]
            end
            return v4
        end,
        function(p5)
            -- upvalues: (copy) v_u_1
            local v6 = v_u_1.Value(p5, 1)
            if v6 and v6 ~= "vip" then
                return v_u_1.Player()
            else
                return nil
            end
        end
    }
}
