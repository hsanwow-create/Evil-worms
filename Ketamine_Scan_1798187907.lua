local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("Players")
local v_u_3 = game:GetService("RunService")
local v4 = require(script.Parent.Parent.GunTemplate)
require(script.Parent.Parent.ToolTypes)
local v_u_5 = require(script.Parent.Parent.WeaponKit)
local v6 = require(v1:WaitForChild("Packages"):WaitForChild("Ripple"):WaitForChild("Ripple"))
local v_u_7 = require(v1:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v8 = v1:WaitForChild("Services"):WaitForChild("CombatService")
local v_u_9 = require(v8:WaitForChild("CombatController"))
local v_u_10 = require(v8:WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_11 = require(v8:WaitForChild("VFX"))
local v_u_12 = v6.easing
local v_u_13 = math.rad
local v_u_14 = CFrame.new(0, -0.168, -0.439) * CFrame.Angles(1.5707963267948966, 0, 0)
local v_u_15 = Color3.fromRGB(196, 200, 206)
local v_u_16 = Color3.fromRGB(255, 96, 60)
local v_u_17 = v_u_5.NewAnimator()
local v_u_18 = nil
local v_u_19 = nil
local v_u_20 = false
local v_u_21 = nil
local function v_u_27(p22, p23) -- name: setHeat
    -- upvalues: (copy) v_u_15, (copy) v_u_16
    local v24 = p22.GetPart("HeatSink")
    if v24 then
        v24.Color = v_u_15:Lerp(v_u_16, math.clamp(p23, 0, 1) ^ 1.5)
    end
    local v25 = p22.GetPart("HeatGauge")
    if v25 then
        v25.Transparency = 0.85 - math.clamp(p23, 0, 1) * 0.85
    end
    local v26 = p22.Tool:FindFirstChild("HeatSink")
    if v26 then
        v26.Color = v_u_15:Lerp(v_u_16, math.clamp(p23, 0, 1) ^ 1.5)
    end
end
local v28 = {}
local v29 = {}
local v30 = {
    ["Time"] = 0.15,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.15, -0.25, 0.1) * CFrame.Angles(-0.13962634015954636, -0.20943951023931956, 0.17453292519943295)
    },
    ["Easing"] = v_u_12.quadOut
}
local v31 = {
    ["Time"] = 1.9,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {
        ["Root"] = CFrame.new(0.15, -0.3, 0.1) * CFrame.Angles(-0.15707963267948966, -0.20943951023931956, 0.19198621771937624)
    },
    ["Easing"] = v_u_12.sineInOut
}
__set_list(v29, 1, {v30, v31, {
    ["Time"] = 2.2,
    ["Pose"] = nil,
    ["Easing"] = nil,
    ["Pose"] = {},
    ["Easing"] = v_u_12.cubicOut
}})
v28.Keyframes = v29
local v49 = v4.Build({
    ["Id"] = "LaserPistol",
    ["Automatic"] = true,
    ["Hold"] = Vector3.new(1.15, -0.95, -3.3),
    ["Roll"] = -3,
    ["Scale"] = 1.85,
    ["RightShoulder"] = Vector3.new(2.3, -3.6, 1.8),
    ["LeftShoulder"] = Vector3.new(-0.4, -6, -0.8),
    ["HandInset"] = 0.12,
    ["Aim"] = nil,
    ["AimFov"] = 55,
    ["Weight"] = 0.8,
    ["Kick"] = nil,
    ["Climb"] = 2.2,
    ["Push"] = 0.05,
    ["FlashSize"] = 0.6,
    ["FlashEffect"] = "MuzzleLaser",
    ["OnFire"] = nil,
    ["OnEquip"] = nil,
    ["OnUnequip"] = nil,
    ["Aim"] = CFrame.new(0.25, -0.4, -2.6),
    ["Kick"] = {
        ["Pitch"] = 0.9,
        ["YawMin"] = -0.3,
        ["YawMax"] = 0.3,
        ["Back"] = 0.03
    },
    ["OnFire"] = function(p32) -- name: OnFire
        local v_u_33 = p32.GetPart("Lens")
        if v_u_33 then
            v_u_33.Color = Color3.fromRGB(255, 200, 190)
            task.delay(0.04, function()
                -- upvalues: (copy) v_u_33
                v_u_33.Color = Color3.fromRGB(255, 58, 64)
            end)
        end
    end,
    ["OnEquip"] = function(p_u_34) -- name: OnEquip
        -- upvalues: (copy) v_u_9, (ref) v_u_20, (copy) v_u_5, (ref) v_u_19, (copy) v_u_11, (copy) v_u_14, (ref) v_u_18, (copy) v_u_3, (copy) v_u_10, (copy) v_u_2, (copy) v_u_27, (ref) v_u_21, (copy) v_u_7, (copy) v_u_17, (copy) v_u_12, (copy) v_u_13
        v_u_9.HeatRelease("LaserPistol")
        v_u_20 = false
        local v35 = v_u_5.CopyScale(p_u_34)
        v_u_5.SetJoint(p_u_34, "Vents", "VentJoint", v_u_5.About(Vector3.new(0, -0.167, -0.278) * v35, CFrame.Angles(0, 0, 0)))
        local v36 = p_u_34.GetEffectPart("Handle")
        if v_u_19 then
            v_u_19:SetEnabled(false)
            v_u_19 = nil
        end
        if v36 and v_u_11.Has("LaserVent") then
            local v37 = v_u_5.EffectScale(p_u_34)
            v_u_19 = v_u_11.AttachOnce("LaserVent", v36, v_u_14 + v_u_14.Position * (v37 - 1), v37)
        end
        if v_u_18 then
            v_u_18:Disconnect()
        end
        v_u_18 = v_u_3.RenderStepped:Connect(function()
            -- upvalues: (ref) v_u_9, (ref) v_u_10, (ref) v_u_2, (ref) v_u_27, (copy) p_u_34, (ref) v_u_20, (ref) v_u_19, (ref) v_u_21, (ref) v_u_7, (ref) v_u_17, (ref) v_u_12, (ref) v_u_5, (ref) v_u_13
            local v38 = v_u_9.GetAmmo("LaserPistol")
            local v39 = v_u_10.MagSize(v_u_2.LocalPlayer, "LaserPistol")
            v_u_27(p_u_34, 1 - v38 / math.max(v39, 1))
            local v40 = v_u_9.HeatHot("LaserPistol")
            if v40 ~= v_u_20 then
                v_u_20 = v40
                if v_u_19 then
                    v_u_19:SetEnabled(v40)
                end
                if v40 then
                    v_u_21 = v_u_7.Play(v_u_7.Has("LaserPistol.Vent") and "LaserPistol.Vent" or "Railgun.SlugOut")
                    v_u_17:Play("flap", 0.1, function(p41)
                        -- upvalues: (ref) p_u_34, (ref) v_u_12, (ref) v_u_5, (ref) v_u_13
                        local v42 = p_u_34
                        local v43 = v_u_12.quadOut(p41)
                        local v44 = v_u_5.CopyScale(v42)
                        v_u_5.SetJoint(v42, "Vents", "VentJoint", v_u_5.About(Vector3.new(0, -0.167, -0.278) * v44, CFrame.Angles(v_u_13(v43 * 50), 0, 0)))
                    end)
                    return
                end
                v_u_7.Play(v_u_7.Has("LaserPistol.VentShut") and "LaserPistol.VentShut" or "Railgun.SlugIn")
                v_u_17:Play("flap", 0.08, function(p45)
                    -- upvalues: (ref) p_u_34, (ref) v_u_12, (ref) v_u_5, (ref) v_u_13
                    local v46 = p_u_34
                    local v47 = 1 - v_u_12.quadIn(p45)
                    local v48 = v_u_5.CopyScale(v46)
                    v_u_5.SetJoint(v46, "Vents", "VentJoint", v_u_5.About(Vector3.new(0, -0.167, -0.278) * v48, CFrame.Angles(v_u_13(v47 * 50), 0, 0)))
                end)
            end
        end)
    end,
    ["OnUnequip"] = function() -- name: OnUnequip
        -- upvalues: (copy) v_u_9, (ref) v_u_18, (ref) v_u_19, (copy) v_u_17, (ref) v_u_20, (copy) v_u_7, (ref) v_u_21
        v_u_9.HeatRelease("LaserPistol")
        if v_u_18 then
            v_u_18:Disconnect()
            v_u_18 = nil
        end
        if v_u_19 then
            v_u_19:SetEnabled(false)
            v_u_19 = nil
        end
        v_u_17:Stop()
        v_u_20 = false
        v_u_7.Stop(v_u_21)
        v_u_21 = nil
    end
})
v49.Clips.Vent = v28
v49.OnReload = nil
function v49.OnRelease()
    -- upvalues: (copy) v_u_9
    v_u_9.HeatRelease("LaserPistol")
end
return v49
