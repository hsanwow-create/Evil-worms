local v1 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
return v1.Build({
    ["Id"] = "IncendiaryDMR",
    ["Hold"] = Vector3.new(1.3, -1.6, -3.1),
    ["Roll"] = -3,
    ["Scale"] = 1.55,
    ["RightShoulder"] = Vector3.new(2.4, -3.6, 1.4),
    ["LeftShoulder"] = Vector3.new(-0.6, -6, -1.7),
    ["Aim"] = nil,
    ["AimFov"] = 22,
    ["Scope"] = nil,
    ["Weight"] = 1.3,
    ["Kick"] = nil,
    ["Climb"] = 4.5,
    ["Shake"] = 0.25,
    ["Push"] = 0.24,
    ["FlashSize"] = 1.2,
    ["Mag"] = nil,
    ["Bolt"] = nil,
    ["ChargeOnEmpty"] = true,
    ["Aim"] = CFrame.new(0.11779999621212482, -1.1266499826312066, -1.5),
    ["Scope"] = {
        ["Style"] = "Sniper"
    },
    ["Kick"] = {
        ["Pitch"] = 3.8,
        ["YawMin"] = -0.6,
        ["YawMax"] = 0.7,
        ["Back"] = 0.22
    },
    ["Mag"] = {
        ["Part"] = "Magazine",
        ["Joint"] = "MagazineJoint",
        ["Out"] = Vector3.new(0, -0.6, -0.04),
        ["Rock"] = 9,
        ["Pivot"] = Vector3.new(0, 0.1, -0.95)
    },
    ["Bolt"] = {
        ["Part"] = "ChargingHandle",
        ["Joint"] = "ChargeJoint",
        ["Travel"] = Vector3.new(0, 0, 0.315),
        ["CycleOnFire"] = true
    }
})
