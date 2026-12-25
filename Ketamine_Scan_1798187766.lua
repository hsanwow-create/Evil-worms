local v1 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
local v2 = v1.Build
local v3 = {
    ["Id"] = "MachinePistol",
    ["Automatic"] = true,
    ["Pistol"] = true,
    ["Hold"] = Vector3.new(0.8, -1.69, -3.3),
    ["Roll"] = -1,
    ["Scale"] = 1.85,
    ["RightShoulder"] = Vector3.new(1.7, -3.6, 2.6),
    ["LeftShoulder"] = Vector3.new(-1.4, -4, 2),
    ["HandInset"] = 0.3,
    ["Aim"] = nil,
    ["AimFov"] = 55,
    ["Weight"] = 0.7,
    ["Kick"] = nil,
    ["Climb"] = 4,
    ["Push"] = 0.07,
    ["FlashSize"] = 0.7,
    ["Mag"] = nil,
    ["Bolt"] = nil,
    ["ChargeOnEmpty"] = true,
    ["Sounds"] = nil,
    ["ReloadMarks"] = nil,
    ["Aim"] = CFrame.new(0, -1.39, -2.6),
    ["Kick"] = {
        ["Pitch"] = 1.3,
        ["YawMin"] = -0.6,
        ["YawMax"] = 0.6,
        ["Back"] = 0.05
    },
    ["Mag"] = {
        ["Part"] = "Magazine",
        ["Joint"] = "MagazineJoint",
        ["Out"] = Vector3.new(0, -0.772, 0.2088)
    },
    ["Bolt"] = {
        ["Part"] = "Slide",
        ["Joint"] = "SlideJoint",
        ["Travel"] = Vector3.new(0, 0, 0.3),
        ["CycleOnFire"] = true,
        ["Hammer"] = nil,
        ["Hammer"] = {
            ["Part"] = "Hammer",
            ["Joint"] = "HammerJoint",
            ["Pivot"] = Vector3.new(0, 0.389, 0.188),
            ["Angle"] = 30
        }
    },
    ["Sounds"] = {
        ["Charge"] = "MachinePistol.SlideRelease"
    },
    ["ReloadMarks"] = {
        ["Present"] = 0.1,
        ["Grab"] = 0.17,
        ["Unhook"] = 0.22,
        ["Out"] = 0.3,
        ["Drop"] = 0.36,
        ["Pouch"] = 0.46,
        ["Up"] = 0.56,
        ["Hook"] = 0.62,
        ["Seat"] = 0.68,
        ["Tug"] = 0.72,
        ["Under"] = 0.76,
        ["Pull"] = 0.84,
        ["LetGo"] = 0.87,
        ["Back"] = 0.82
    }
}
return v2(v3)
