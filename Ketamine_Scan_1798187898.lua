local v1 = game:GetService("ReplicatedStorage")
local v2 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
local v_u_3 = require(script.Parent.Parent.WeaponKit)
local v_u_4 = require(script.Parent.Parent.HydraRig)
local v5 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_6 = require(v5:WaitForChild("CombatController"))
local v_u_7 = require(v5:WaitForChild("HydraFx"))
local v_u_8 = v_u_4.SIZE
local v_u_9 = v_u_3.NewAnimator()
local v_u_10 = nil
local v11 = v2.Build
local v12 = {
    ["Id"] = "Hydra",
    ["Automatic"] = true,
    ["Hold"] = Vector3.new(2.9, -3.3, -3.2),
    ["Roll"] = -4,
    ["Scale"] = 1.35,
    ["RightShoulder"] = Vector3.new(2.7, -4.3, 1.2),
    ["LeftShoulder"] = Vector3.new(-0.5, -6.1, -1),
    ["Aim"] = nil,
    ["AimFov"] = 52,
    ["Weight"] = 1.15,
    ["Kick"] = nil,
    ["Climb"] = 1.6,
    ["Push"] = 0.09,
    ["FlashSize"] = 0.9,
    ["FlashEffect"] = "MuzzleHydra",
    ["Mag"] = nil,
    ["Sounds"] = nil,
    ["OnFire"] = nil,
    ["OnEquip"] = nil,
    ["OnUnequip"] = nil,
    ["Aim"] = CFrame.new(0, -1.9575 * v_u_8, -2.35),
    ["Kick"] = {
        ["Pitch"] = 0.85,
        ["YawMin"] = -0.4,
        ["YawMax"] = 0.4,
        ["Back"] = 0.06
    }
}
local v13 = {
    ["Part"] = "Magazine",
    ["Joint"] = "MagazineJoint",
    ["Out"] = nil
}
local v14 = 0.95 * v_u_8
v13.Out = Vector3.new(0, v14, 0)
v12.Mag = v13
v12.Sounds = {
    ["Out"] = "Hydra.DrumOut",
    ["In"] = "Hydra.DrumIn"
}
function v12.OnFire(p_u_15) -- name: OnFire
    -- upvalues: (copy) v_u_9, (copy) v_u_3, (copy) v_u_8
    v_u_9:Play("trigger", 0.08, function(p16)
        -- upvalues: (ref) v_u_3, (copy) p_u_15, (ref) v_u_8
        local v17 = v_u_3.SetJoint
        local v18 = p_u_15
        local v19 = CFrame.new
        local v20 = 0.03 * v_u_8 * v_u_3.CopyScale(p_u_15)
        local v21 = p16 * 3.141592653589793
        v17(v18, "Trigger", "Weld", v19(0, 0, v20 * math.sin(v21)))
    end)
end
function v12.OnEquip(p_u_22) -- name: OnEquip
    -- upvalues: (ref) v_u_10, (copy) v_u_7, (copy) v_u_6
    local v23 = p_u_22.GetPart("Handle")
    if v23 then
        v23 = v23.Parent
    end
    v_u_10 = v23
    local v26 = {
        ["Copy"] = v_u_10,
        ["Shown"] = function() -- name: Shown
            -- upvalues: (copy) p_u_22
            local v24 = p_u_22.GetEffectPart("Handle")
            if v24 then
                v24 = v24.Parent
            end
            return v24
        end,
        ["Reloading"] = function() -- name: Reloading
            -- upvalues: (ref) v_u_6
            local _, v25 = v_u_6.GetAmmo("Hydra")
            return v25
        end
    }
    v_u_7.SetHeld(v26)
end
function v12.OnUnequip() -- name: OnUnequip
    -- upvalues: (copy) v_u_9, (ref) v_u_10, (copy) v_u_4, (copy) v_u_7
    v_u_9:Stop()
    if v_u_10 then
        v_u_4.FollowDrum(v_u_10, true)
    end
    v_u_10 = nil
    v_u_7.SetHeld(nil)
end
return v11(v12)
