local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v3 = require(script.Parent.Parent.DeployGadget)
local v4 = require(script.Parent.Parent.CommonClips)
local v5 = v2.easing
local _ = math.rad
local v6 = CFrame.new(0.8, -7, 0.8) * CFrame.Angles(-1.0471975511965976, -0.3490658503988659, -0.5235987755982988)
local v7 = {}
local v8 = {}
local v9 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.6, -3.2, 0.6) * CFrame.Angles(-0.4363323129985824, 0.17453292519943295, 0.20943951023931956)
    }
}
local v10 = {
    ["Time"] = 0.28,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.12, 0)
    },
    ["Easing"] = v5.cubicOut
}
__set_list(v8, 1, {v9, v10, {
    ["Time"] = 0.4,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v5.sineInOut
}})
v7.Keyframes = v8
local v11 = {}
local v12 = {}
local v13 = {
    ["Time"] = 0.16,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.6, 0.2) * CFrame.Angles(0.10471975511965978, 0, 0)
    },
    ["Easing"] = v5.quadOut
}
local v14 = {
    ["Time"] = 0.34,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.1, -2.4, -1.6) * CFrame.Angles(-0.17453292519943295, 0.06981317007977318, 0)
    },
    ["Easing"] = v5.quadIn
}
local v15 = {
    ["Time"] = 0.42,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.1, -2.2, -1.55) * CFrame.Angles(-0.13962634015954636, 0.06981317007977318, 0)
    },
    ["Easing"] = v5.quadOut
}
local v16 = {
    ["Time"] = 0.62,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v6
    },
    ["Easing"] = v5.quadIn
}
__set_list(v12, 1, {v13, v14, v15, v16})
v11.Keyframes = v12
local v17 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v18 = {}
local v19 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = v6
    }
}
local v20 = {
    ["Time"] = 1,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = v6
    }
}
__set_list(v18, 1, {v19, v20})
v17.Keyframes = v18
local v21 = v3.Make
local v22 = {
    ["Name"] = "RallyBanner",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 0.6,
    ["RightShoulder"] = Vector3.new(2.4, -4, 1.4),
    ["LeftShoulder"] = Vector3.new(-1.9, -4.4, 1.3),
    ["LeftHandRest"] = Vector3.new(-2.2, -5.2, -0.6),
    ["HandInset"] = 0.1,
    ["Clips"] = nil,
    ["EquipTime"] = 0.4,
    ["UseAt"] = 0.34,
    ["UseTime"] = 0.62,
    ["Hint"] = "Plant the banner: allies close to it fire faster and heal",
    ["Sounds"] = nil,
    ["HoldOffset"] = CFrame.new(1.35, -2.2, -3) * CFrame.Angles(-0.13962634015954636, -0.20943951023931956, -0.10471975511965978),
    ["Clips"] = {
        ["Idle"] = v4.Idle,
        ["Equip"] = v7,
        ["Use"] = v11,
        ["Empty"] = v17
    },
    ["Sounds"] = {
        ["Equip"] = "Pylon.Equip"
    }
}
return v21(v22)
