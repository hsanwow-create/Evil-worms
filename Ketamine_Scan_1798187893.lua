local v1 = game:GetService("ReplicatedStorage")
local v2 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
local v3 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_4 = require(v3:WaitForChild("ArsenalFx2"))
local v_u_5 = require(script.Parent.Parent.WeaponKit)
local v_u_6 = Random.new()
local v_u_7 = 0
local v_u_8 = 0
local v_u_9 = v_u_5.NewAnimator()
return v2.Build({
    ["Id"] = "ChainCarbine",
    ["Automatic"] = true,
    ["Hold"] = Vector3.new(1.25, -1.6, -3),
    ["Roll"] = -4,
    ["Scale"] = 1.7,
    ["RightShoulder"] = Vector3.new(2.3, -3.6, 1.5),
    ["LeftShoulder"] = Vector3.new(-0.5, -5.8, -0.8),
    ["Aim"] = nil,
    ["AimFov"] = 50,
    ["Weight"] = 0.95,
    ["Kick"] = nil,
    ["Climb"] = 2,
    ["Push"] = 0.08,
    ["FlashSize"] = 0.9,
    ["FlashEffect"] = "MuzzleChain",
    ["Sounds"] = nil,
    ["Mag"] = nil,
    ["OnFire"] = nil,
    ["OnEquip"] = nil,
    ["OnUnequip"] = nil,
    ["Aim"] = CFrame.new(0, -1.275, -1.5),
    ["Kick"] = {
        ["Pitch"] = 1.1,
        ["YawMin"] = -0.45,
        ["YawMax"] = 0.45,
        ["Back"] = 0.06
    },
    ["Sounds"] = {
        ["Out"] = "ChainCarbine.CellOut",
        ["In"] = "ChainCarbine.CellIn",
        ["Charge"] = "ChainCarbine.Slap"
    },
    ["Mag"] = {
        ["Part"] = "Cell",
        ["Joint"] = "MagazineJoint",
        ["Out"] = Vector3.new(0, 0.3, 0)
    },
    ["OnFire"] = function(p_u_10) -- name: OnFire
        -- upvalues: (ref) v_u_7, (ref) v_u_8, (copy) v_u_9, (copy) v_u_5, (copy) v_u_6, (copy) v_u_4
        v_u_7 = v_u_7 + 1
        local v_u_11 = v_u_7
        local v12 = p_u_10.GetPart("Spark")
        if v12 then
            v12.Transparency = 0
        end
        local v13 = p_u_10.GetPart("Cell")
        if v13 then
            v13 = v13:FindFirstChild("MagazineJoint")
        end
        if v13 and v13:GetAttribute("RestC0") == v13.C0 then
            v_u_8 = 0
        end
        local v_u_14 = v_u_8
        v_u_8 = (v_u_8 - 12) % 360
        v_u_9:Play("pan", 0.04, function(p15)
            -- upvalues: (ref) v_u_5, (copy) p_u_10, (copy) v_u_14
            local v16 = v_u_5.SetJointLocal
            local v17 = p_u_10
            local v18 = CFrame.Angles
            local v19 = v_u_14 - 12 * p15
            v16(v17, "Cell", "MagazineJoint", v18(0, math.rad(v19), 0))
        end)
        task.delay(0.05, function()
            -- upvalues: (copy) v_u_11, (ref) v_u_7, (copy) p_u_10
            local v20 = v_u_11 == v_u_7 and p_u_10.GetPart("Spark")
            if v20 then
                v20.Transparency = 0.85
            end
        end)
        local v21 = p_u_10.GetEffectPart("Handle")
        local v22
        if v21 then
            v22 = v21:FindFirstChild("Muzzle")
        else
            v22 = v21
        end
        if v21 then
            v21 = v21:FindFirstChild(v_u_6:NextNumber() < 0.5 and "HornTop" or "HornBottom")
        end
        if v22 and (v21 and (v22:IsA("Attachment") and (v21:IsA("Attachment") and v_u_6:NextNumber() < 0.6))) then
            v_u_4.Arc("ChainArc", v22.WorldPosition, v21.WorldPosition, 0.35)
        end
    end,
    ["OnEquip"] = function(p23) -- name: OnEquip
        local v24 = p23.GetPart("Spark")
        if v24 then
            v24.Transparency = 0.85
        end
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (ref) v_u_7, (copy) v_u_9, (ref) v_u_8
        v_u_7 = v_u_7 + 1
        v_u_9:Stop()
        v_u_8 = 0
    end
})
