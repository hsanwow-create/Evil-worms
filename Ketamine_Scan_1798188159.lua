local v1 = {
    {
        ["Id"] = "Jar",
        ["Name"] = "Bait Jar",
        ["Worms"] = 500,
        ["Bonus"] = 0,
        ["Robux"] = 49,
        ["ProductId"] = 3738343602,
        ["GiftProduct"] = 0,
        ["Image"] = "rbxassetid://106015104351612",
        ["Glow"] = nil,
        ["Glow"] = Color3.fromRGB(156, 232, 106)
    },
    {
        ["Id"] = "Bucket",
        ["Name"] = "Bait Bucket",
        ["Worms"] = 2000,
        ["Bonus"] = 30,
        ["Robux"] = 149,
        ["ProductId"] = 3738343695,
        ["GiftProduct"] = 0,
        ["Image"] = "rbxassetid://83384278617802",
        ["Glow"] = nil,
        ["Glow"] = Color3.fromRGB(94, 200, 255)
    },
    {
        ["Id"] = "Barrow",
        ["Name"] = "Wheelbarrow",
        ["Worms"] = 6500,
        ["Bonus"] = 40,
        ["Robux"] = 449,
        ["ProductId"] = 3738343867,
        ["GiftProduct"] = 0,
        ["Image"] = "rbxassetid://80911911206544",
        ["Glow"] = nil,
        ["Zoom"] = 1.45,
        ["Glow"] = Color3.fromRGB(192, 132, 255)
    },
    {
        ["Id"] = "Copter",
        ["Name"] = "Copter Wreck",
        ["Worms"] = 12500,
        ["Bonus"] = 50,
        ["Robux"] = 799,
        ["ProductId"] = 3738343988,
        ["GiftProduct"] = 0,
        ["Image"] = "rbxassetid://92907210947468",
        ["Glow"] = nil,
        ["Zoom"] = 1.7,
        ["Glow"] = Color3.fromRGB(255, 197, 66)
    }
}
local v2 = {}
local v3 = {}
for _, v4 in v1 do
    if v4.ProductId > 0 then
        v2[v4.ProductId] = v4
    end
    if v4.GiftProduct <= 0 then
        continue
    end
    v3[v4.GiftProduct] = v4
end
return {
    ["List"] = v1,
    ["ByProduct"] = v2,
    ["ByGift"] = v3
}
