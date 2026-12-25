local v1 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
return v1.Build({
    ["Id"] = "TwinRifle",
    ["Automatic"] = true,
    ["Hold"] = Vector3.new(1.3, -1.6, -3.1),
    ["Roll"] = -3,
    ["Scale"] = 1.55,
    ["RightShoulder"] = Vector3.new(2.4, -4, 1.2),
    ["LeftShoulder"] = Vector3.new(-0.4, -6, -1.4),
    ["Aim"] = nil,
    ["AimFov"] = 48,
    ["Weight"] = 1.35,
    ["Kick"] = nil,
    ["Climb"] = 4,
    ["Shake"] = 0.22,
    ["Push"] = 0.24,
    ["FlashSize"] = 0.85,
    ["Mag"] = nil,
    ["Bolt"] = nil,
    ["ChargeOnEmpty"] = true,
    ["Aim"] = CFrame.new(0, -0.9206500000000001, -1.6),
    ["Kick"] = {
        ["Pitch"] = 2.9,
        ["YawMin"] = -0.8,
        ["YawMax"] = 0.9,
        ["Back"] = 0.2
    },
    ["Mag"] = {
        ["Part"] = "MagazineL",
        ["Joint"] = "MagazineJoint",
        ["Out"] = Vector3.new(0, -0.7, 0)
    },
    ["Bolt"] = {
        ["Part"] = "BoltL",
        ["Joint"] = "ChargeJoint",
        ["Travel"] = Vector3.new(0, 0, 0.294),
        ["CycleOnFire"] = true
    }
})
