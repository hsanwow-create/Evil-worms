local v1 = game:GetService("ReplicatedStorage")
local v2 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(script.Parent.Parent.WeaponKit)
local v_u_4 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple")).easing
local v_u_5 = v_u_3.NewAnimator()
return v2.Build({
    ["Id"] = "NailGun",
    ["Automatic"] = true,
    ["Hold"] = Vector3.new(1.2, -1.7, -3),
    ["Roll"] = -5,
    ["Scale"] = 1.9,
    ["RightShoulder"] = Vector3.new(2.3, -3.8, 1.6),
    ["LeftShoulder"] = Vector3.new(-0.6, -5.8, -0.6),
    ["HandInset"] = 0.15,
    ["Aim"] = nil,
    ["AimFov"] = 55,
    ["Weight"] = 1.1,
    ["Kick"] = nil,
    ["Climb"] = 4,
    ["Push"] = 0.1,
    ["FlashSize"] = 0.6,
    ["FlashEffect"] = "MuzzleNail",
    ["Sounds"] = nil,
    ["Mag"] = nil,
    ["OnFire"] = nil,
    ["OnUnequip"] = nil,
    ["Aim"] = CFrame.new(0, -1.3, -2.2),
    ["Kick"] = {
        ["Pitch"] = 1.8,
        ["YawMin"] = -0.6,
        ["YawMax"] = 0.6,
        ["Back"] = 0.08
    },
    ["Sounds"] = {
        ["Out"] = "NailGun.StripOut",
        ["In"] = "NailGun.StripIn"
    },
    ["Mag"] = {
        ["Part"] = "NailStrip",
        ["Joint"] = "MagazineJoint",
        ["Out"] = Vector3.new(0, -0.7326, 0.52199996)
    },
    ["OnFire"] = function(p_u_6) -- name: OnFire
        -- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4
        local v_u_7 = v_u_3.CopyScale(p_u_6)
        v_u_5:Play("nose", 0.06, function(p8)
            -- upvalues: (ref) v_u_3, (copy) p_u_6, (copy) v_u_7, (ref) v_u_4
            local v9
            if p8 < 0.3 then
                v9 = p8 / 0.3
            else
                v9 = 1 - (p8 - 0.3) / 0.7
            end
            v_u_3.SetJoint(p_u_6, "Nose", "NoseJoint", CFrame.new(0, 0, 0.06 * v_u_7 * v_u_4.quadOut(v9)))
        end)
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (copy) v_u_5
        v_u_5:Stop()
    end
})
