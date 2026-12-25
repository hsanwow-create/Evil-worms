local v1 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
return v1.Build({
    ["Id"] = "MarkedRifle",
    ["Hold"] = Vector3.new(1.3, -1.6, -3.1),
    ["Roll"] = -3,
    ["Scale"] = 1.55,
    ["RightShoulder"] = Vector3.new(2.4, -3.6, 1.4),
    ["LeftShoulder"] = Vector3.new(-0.6, -6, -1.4),
    ["Aim"] = nil,
    ["AimFov"] = 20,
    ["Scope"] = nil,
    ["Weight"] = 1.35,
    ["Kick"] = nil,
    ["Climb"] = 4.5,
    ["Shake"] = 0.25,
    ["Push"] = 0.24,
    ["FlashSize"] = 1.2,
    ["Mag"] = nil,
    ["Bolt"] = nil,
    ["ChargeOnEmpty"] = true,
    ["Aim"] = CFrame.new(0, -1.56, -1.4),
    ["Scope"] = {
        ["Style"] = "Sniper"
    },
    ["Kick"] = {
        ["Pitch"] = 3.6,
        ["YawMin"] = -0.5,
        ["YawMax"] = 0.7,
        ["Back"] = 0.22
    },
    ["Mag"] = {
        ["Part"] = "Magazine",
        ["Joint"] = "MagazineJoint",
        ["Out"] = Vector3.new(0, -0.62, -0.06),
        ["Rock"] = 10,
        ["Pivot"] = Vector3.new(0, 0.28, -1.05)
    },
    ["Bolt"] = {
        ["Part"] = "OpRod",
        ["Joint"] = "ChargeJoint",
        ["Travel"] = Vector3.new(0, 0, 0.399),
        ["CycleOnFire"] = true
    }
})
