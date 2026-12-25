local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
require(script.Parent.Parent.ToolTypes)
local v3 = require(script.Parent.Parent.Throwable)
local v4 = require(script.Parent.Parent.CommonClips)
local v_u_5 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v6 = require(v1:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v7 = v2.easing
local _ = math.rad
local v8 = CFrame.new(1, -7, 0.8) * CFrame.Angles(-1.0471975511965976, -0.3490658503988659, -0.5235987755982988)
local v9 = {
    ["Root"] = CFrame.new(0.8, 1.1, 1.2) * CFrame.Angles(0.6981317007977318, -0.17453292519943295, -0.2617993877991494),
    ["Tool"] = CFrame.Angles(0.8726646259971648, 0, 0)
}
local v_u_10 = 0
local v_u_11 = nil
local v12 = {}
local v13 = {}
local v14 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.5, -2.4, 0.6) * CFrame.Angles(-0.7853981633974483, 0.2617993877991494, 0.3490658503988659),
        ["LeftHand"] = CFrame.new(-0.4, -1.4, 0.6)
    }
}
local v15 = {
    ["Time"] = 0.22,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0, 0.05, 0),
        ["LeftHand"] = CFrame.new(-0.15, -0.2, 0.1)
    },
    ["Easing"] = v7.cubicOut
}
local v16 = {
    ["Time"] = 0.32,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["LeftHand"] = CFrame.new(-0.1, -0.12, 0.05)
    },
    ["Easing"] = v7.quadOut
}
__set_list(v13, 1, {v14, v15, v16, {
    ["Time"] = 0.5,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v7.sineInOut
}})
v12.Keyframes = v13
local v17 = {}
local v18 = {}
local v19 = {
    ["Time"] = 0.12,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.8, -0.4, 1.2) * CFrame.Angles(-0.3490658503988659, -0.2617993877991494, -0.17453292519943295),
        ["Tool"] = CFrame.Angles(-0.5235987755982988, 0, 0)
    },
    ["Easing"] = v7.sineInOut
}
__set_list(v18, 1, {v19, {
    ["Time"] = 0.28,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = v9,
    ["Easing"] = v7.quadOut
}, {
    ["Time"] = 600,
    ["Pose"] = nil,
    ["Pose"] = v9
}})
v17.Keyframes = v18
local v20 = {}
local v21 = {}
local v22 = {
    ["Time"] = 0.12,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-0.1, 0.5, -1.2) * CFrame.Angles(-0.4363323129985824, 0.17453292519943295, 0.13962634015954636),
        ["Tool"] = CFrame.Angles(-0.3490658503988659, 0, 0)
    },
    ["Easing"] = v7.quadIn
}
local v23 = {
    ["Time"] = 0.32,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(-1.2, -2.2, -0.4) * CFrame.Angles(-1.0471975511965976, 0.4363323129985824, 0.3490658503988659)
    },
    ["Easing"] = v7.quadOut
}
local v24 = {
    ["Time"] = 0.52,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = v8
    },
    ["Easing"] = v7.quadIn
}
__set_list(v21, 1, {{
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = v9
}, v22, v23, v24})
v20.Keyframes = v21
local v25 = {
    ["Looped"] = true,
    ["Keyframes"] = nil
}
local v26 = {}
local v27 = {
    ["Time"] = 0,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = v8
    }
}
local v28 = {
    ["Time"] = 1,
    ["Pose"] = nil,
    ["Pose"] = {
        ["Root"] = v8
    }
}
__set_list(v26, 1, {v27, v28})
v25.Keyframes = v26
local function v_u_35(p29, p30) -- name: setFlame
    local v31 = p29.GetPart("Handle")
    local v32 = {}
    if v31 then
        v31 = v31.Parent
    end
    __set_list(v32, 1, {v31, p29.Tool})
    for _, v33 in v32 do
        if not v33 then
            continue
        end
        for _, v34 in v33:GetDescendants() do
            if not v34:IsA("ParticleEmitter") then
                continue
            end
            v34.Enabled = p30
        end
    end
end
local v36 = v3.Make
local v40 = {
    ["Name"] = "Molotov",
    ["HoldOffset"] = nil,
    ["ViewmodelScale"] = 1.9,
    ["RightShoulder"] = Vector3.new(2.3, -4, 1.4),
    ["LeftShoulder"] = Vector3.new(-1.9, -4.6, 1.3),
    ["LeftHandRest"] = Vector3.new(-2.2, -5.2, -0.6),
    ["HandInset"] = 0.12,
    ["Clips"] = nil,
    ["EquipTime"] = 0.5,
    ["WindupTime"] = 0.28,
    ["ReleaseAt"] = 0.12,
    ["UseTime"] = 0.52,
    ["StartPart"] = "Bottle",
    ["PathRadius"] = nil,
    ["OnReady"] = nil,
    ["OnRelease"] = nil,
    ["OnPutAway"] = nil,
    ["HoldOffset"] = CFrame.new(1.05, -1.5, -2.4) * CFrame.Angles(0.08726646259971647, -0.2617993877991494, -0.17453292519943295),
    ["Clips"] = {
        ["Idle"] = v4.Idle,
        ["Equip"] = v12,
        ["Windup"] = v17,
        ["Throw"] = v20,
        ["Empty"] = v25
    },
    ["PathRadius"] = v6.Molotov.FireRadius,
    ["OnReady"] = function(p_u_37) -- name: OnReady
        -- upvalues: (ref) v_u_10, (copy) v_u_35, (ref) v_u_11, (copy) v_u_5
        v_u_10 = v_u_10 + 1
        local v_u_38 = v_u_10
        task.defer(function()
            -- upvalues: (copy) p_u_37, (copy) v_u_38, (ref) v_u_10, (ref) v_u_35
            local v39 = p_u_37.Tool
            if v_u_38 == v_u_10 and (v39 and v39.Name == "Molotov") then
                v_u_35(p_u_37, false)
            end
        end)
        task.delay(0.32, function()
            -- upvalues: (copy) v_u_38, (ref) v_u_10, (copy) p_u_37, (ref) v_u_11, (ref) v_u_5, (ref) v_u_35
            if v_u_38 == v_u_10 and (p_u_37.Tool and p_u_37.Tool.Name == "Molotov") then
                v_u_11 = v_u_5.Play(v_u_5.Has("Molotov.Light") and "Molotov.Light" or "Flame.Ignite")
                v_u_35(p_u_37, true)
            end
        end)
    end,
    ["OnRelease"] = function() -- name: OnRelease
        -- upvalues: (copy) v_u_5
        v_u_5.Play(v_u_5.Has("Gadget.Throw") and "Gadget.Throw" or "Machete.Swing")
    end,
    ["OnPutAway"] = function() -- name: OnPutAway
        -- upvalues: (ref) v_u_10, (copy) v_u_5, (ref) v_u_11
        v_u_10 = v_u_10 + 1
        v_u_5.Stop(v_u_11)
        v_u_11 = nil
    end
}
return v36(v40)
