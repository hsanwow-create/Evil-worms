local v_u_1 = game:GetService("AdService")
local v2 = game:GetService("Players")
local v_u_3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("TweenService")
local v6 = v_u_3:WaitForChild("Services")
local v7 = v6:WaitForChild("ShopService")
local v_u_8 = require(v7:WaitForChild("RewardAds"))
local v_u_9 = require(v7:WaitForChild("Tickets"))
local v_u_10 = require(v7:WaitForChild("RewardAdPackets"))
local v_u_11 = require(v6:WaitForChild("WrapService"):WaitForChild("WrapCatalog"))
local v_u_12 = require(script.Parent:WaitForChild("StrokeThickness"))
local v_u_13 = {}
local v_u_14 = v2.LocalPlayer
local v_u_15 = nil
local v_u_16 = nil
local v_u_17 = nil
local v_u_18 = nil
local v_u_19 = nil
local v_u_20 = nil
local v_u_21 = nil
local v_u_22 = nil
local v_u_23 = nil
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = {}
local v_u_27 = {}
local v_u_28 = "unknown"
local v_u_29 = 0
local v_u_30 = false
local v_u_31 = nil
local v_u_32 = 0
local v_u_33 = nil
local v_u_34 = Color3.fromRGB(200, 242, 90)
local v_u_35 = Color3.fromRGB(110, 138, 40)
local v_u_36 = Color3.fromRGB(22, 32, 10)
local v_u_37 = Color3.fromRGB(58, 46, 68)
local v_u_38 = Color3.fromRGB(34, 26, 40)
local v_u_39 = Color3.fromRGB(201, 191, 211)
local v_u_40 = Color3.fromRGB(214, 196, 255)
local v_u_41 = Color3.new(1, 1, 1)
local v_u_42 = Color3.fromRGB(255, 127, 168)
local v_u_43 = {}
local v_u_44 = Color3.fromRGB(110, 100, 120)
local v_u_45 = {
    ["Common"] = Color3.fromRGB(216, 211, 222),
    ["Uncommon"] = Color3.fromRGB(156, 232, 106),
    ["Rare"] = Color3.fromRGB(94, 200, 255),
    ["Epic"] = Color3.fromRGB(192, 132, 255),
    ["Legendary"] = Color3.fromRGB(255, 197, 66),
    ["Mythic"] = Color3.fromRGB(255, 111, 176)
}
local v_u_46 = {
    [Enum.AdAvailabilityResult.DeviceIneligible] = true,
    [Enum.AdAvailabilityResult.PlayerIneligible] = true,
    [Enum.AdAvailabilityResult.ExperienceIneligible] = true,
    [Enum.AdAvailabilityResult.PublisherIneligible] = true
}
function v_u_13.Enabled() -- name: Enabled
    -- upvalues: (copy) v_u_4, (copy) v_u_8, (ref) v_u_28
    local v47 = v_u_4:IsStudio()
    if v47 then
        v47 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
    end
    if v47 then
        return true
    end
    for _, v48 in v_u_8.Slots do
        if v48.Product == 0 then
            continue
        end
        v49 = true
    end
    local v49 = false
    if v49 then
        v49 = v_u_28 ~= "never"
    end
    return v49
end
local function v_u_58() -- name: watched
    -- upvalues: (copy) v_u_14, (copy) v_u_8
    local v50 = v_u_14
    local v51 = v_u_8.WatchedAttribute
    local v52 = tonumber(v50:GetAttribute(v51))
    local v53 = v_u_14
    local v54 = v_u_8.DateAttribute
    local v55 = tonumber(v53:GetAttribute(v54))
    if v52 == nil or v55 == nil then
        return nil
    end
    if not v_u_8.IsCurrent(v55, v_u_8.Today()) then
        return 0
    end
    local v56 = math.floor(v52)
    local v57 = v_u_8.Count
    return math.clamp(v56, 0, v57)
end
local function v_u_70(p59, p60) -- name: setButton
    -- upvalues: (copy) v_u_34, (copy) v_u_37, (copy) v_u_35, (copy) v_u_38, (copy) v_u_36, (copy) v_u_39
    local v61 = p59:FindFirstChild("Button")
    local v62 = p59:FindFirstChild("Shadow")
    local v63 = v61:FindFirstChild("Row")
    local v64 = v63:FindFirstChild("Label")
    local v65 = v63:FindFirstChild("Play")
    local v66 = p60 == "watch" and true or p60 == "wait"
    local v67
    if v66 then
        v67 = v_u_34
    else
        v67 = v_u_37
    end
    v61.BackgroundColor3 = v67
    local v68
    if v66 then
        v68 = v_u_35
    else
        v68 = v_u_38
    end
    v62.BackgroundColor3 = v68
    local v69
    if v66 then
        v69 = v_u_36
    else
        v69 = v_u_39
    end
    v64.TextColor3 = v69
    v65.Visible = p60 == "watch"
    v64.Text = p60 == "watch" and "Watch ad" or (p60 == "wait" and "Playing ad" or (p60 == "noad" and "No ad right now" or (p60 == "claimed" and "Claimed" or (p60 == "checking" and "Finding an ad" or "Locked"))))
end
local function v_u_107(p71, p72, p73) -- name: drawCard
    -- upvalues: (copy) v_u_26, (copy) v_u_8, (copy) v_u_11, (copy) v_u_39, (copy) v_u_41, (copy) v_u_34, (copy) v_u_40, (copy) v_u_42, (copy) v_u_45, (copy) v_u_9, (copy) v_u_43, (ref) v_u_31, (copy) v_u_4, (ref) v_u_28, (ref) v_u_30, (copy) v_u_70
    local v74 = v_u_26[p71]
    local v75 = v_u_8.Slots[p71]
    if v74 ~= nil and v75 ~= nil then
        local v76 = v74:FindFirstChild("Card")
        local v77
        if p72 == nil then
            v77 = false
        else
            v77 = p71 <= p72
        end
        local v78
        if p72 == nil then
            v78 = false
        else
            v78 = p71 == p72 + 1
        end
        local v79 = not v77
        if v79 then
            v79 = not v78
        end
        local v80, v81, v82, v83 = v_u_8.RewardOf(p71, p73)
        local v84
        if v81 then
            v84 = v_u_11.ById[v81]
        else
            v84 = nil
        end
        v76:FindFirstChild("Num").Text = "Ad " .. p71
        local v85 = v76:FindFirstChild("Num")
        local v86
        if v79 then
            v86 = v_u_39
        else
            v86 = v_u_41
        end
        v85.TextColor3 = v86
        v76:FindFirstChild("Lock").Visible = v79
        v76:FindFirstChild("Claimed").Visible = v77
        local v87 = v76:FindFirstChild("Rim")
        local v88
        if v78 then
            v88 = v_u_34
        else
            v88 = v_u_40
        end
        v87.Color = v88
        v87.Transparency = v78 and 0 or 0.86
        local v89 = workspace.CurrentCamera.ViewportSize
        local v90 = v89.X
        local v91 = v89.Y
        v87.Thickness = (v78 and 2 or 1) * math.min(v90, v91) / 1080
        local v92 = v76:FindFirstChild("Art")
        local v93 = v76:FindFirstChild("Amount")
        local v94 = v76:FindFirstChild("WrapName")
        local v95 = v76:FindFirstChild("Rarity")
        local v96 = v76:FindFirstChild("Glow")
        local v97 = v_u_42
        if v84 then
            v92.Image = v_u_11.Icons[v84.Id] or ""
            v92.Rotation = p71 == 3 and -6 or 6
            v94.Text = v84.Name
            v95.Text = v84.Rarity .. " wrap"
            v97 = v_u_45[v84.Rarity] or v_u_41
            v95.TextColor3 = v97
        elseif v75.Kind == "Wrap" then
            v92.Image = v_u_8.PackImage({
                ["Kind"] = "Worms",
                ["Pack"] = "Barrow",
                ["Product"] = 0
            })
            v92.Rotation = 0
            if v82 then
                v97 = v_u_45[v82] or v_u_42
            else
                v97 = v_u_42
            end
        elseif v75.Kind == "Tickets" then
            v92.Image = v_u_8.PackImage(v75)
            v92.Rotation = 0
            v97 = v_u_9.Gold
        else
            v92.Image = v_u_8.PackImage(v75)
            v92.Rotation = 0
        end
        v94.Visible = v84 ~= nil
        v95.Visible = v84 ~= nil
        v93.Visible = v84 == nil
        local v98 = v93:FindFirstChild("WormIcon")
        if v98 then
            if v_u_43[v98] == nil then
                v_u_43[v98] = v98.Image
            end
            if v83 > 0 then
                v_u_9.ApplyIcon(v98)
            else
                v98.Image = v_u_43[v98]
            end
        end
        local v99 = v93:FindFirstChild("Label")
        local v100
        if v83 > 0 then
            v100 = v83 == 1 and "1 ticket" or v83 .. " tickets"
        elseif v80 > 0 then
            local v101 = math.floor(v80)
            v100 = tostring(v101):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        else
            v100 = ""
        end
        v99.Text = v100
        v96.BackgroundColor3 = v97
        local v102
        if v84 then
            v102 = v79 and 0.45 or 0.2
        else
            v102 = v79 and 0.6 or 0.4
        end
        v96.BackgroundTransparency = v102
        local v103 = v77 and 0.65 or (v79 and 0.3 or 0)
        v92.ImageTransparency = v77 and 0.7 or (v79 and 0.45 or 0)
        v94.TextTransparency = v103
        v95.TextTransparency = v103
        for _, v104 in v93:GetChildren() do
            if v104:IsA("TextLabel") then
                v104.TextTransparency = v103
            else
                if not v104:IsA("ImageLabel") then
                    continue
                end
                v104.ImageTransparency = v103
            end
        end
        local v105
        if v77 then
            v105 = "claimed"
        elseif v79 then
            v105 = "locked"
        elseif v_u_31 == p71 then
            v105 = "wait"
        else
            local v106 = v_u_4:IsStudio()
            if v106 then
                v106 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
            end
            v105 = (v106 or v_u_28 == "yes") and "watch" or (v_u_30 and "checking" or "noad")
        end
        v_u_70(v74, v105)
    end
end
local function v_u_116(p_u_108) -- name: trackOpportunity
    -- upvalues: (ref) v_u_33, (copy) v_u_1, (copy) v_u_8, (copy) v_u_4
    if p_u_108 ~= v_u_33 then
        if v_u_33 then
            local function v109()
                -- upvalues: (ref) v_u_1, (ref) v_u_33
                v_u_1:UnregisterAdOpportunity(v_u_33)
            end
            pcall(v109)
        end
        v_u_33 = p_u_108
        if p_u_108 then
            for _, v110 in v_u_8.Slots do
                if v110.Product == 0 then
                    continue
                end
                v111 = true
            end
            local v111 = false
            if v111 then
                local v112 = v_u_4:IsStudio()
                if v112 then
                    v112 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
                end
                if not v112 then
                    task.spawn(function()
                        -- upvalues: (ref) v_u_8, (ref) v_u_1, (copy) p_u_108
                        local function v113()
                            -- upvalues: (ref) v_u_8, (ref) v_u_1, (ref) p_u_108
                            if v_u_8.PlacementId == 0 then
                                v_u_1:RegisterAdOpportunityAsync(p_u_108)
                            else
                                v_u_1:RegisterAdOpportunityAsync(p_u_108, v_u_8.PlacementId)
                            end
                        end
                        local v114, v115 = pcall(v113)
                        if not v114 then
                            warn("[RewardAds] RegisterAdOpportunityAsync failed:", v115)
                        end
                    end)
                end
            end
        end
    end
end
local function v_u_130() -- name: drawHint
    -- upvalues: (ref) v_u_15, (copy) v_u_13, (ref) v_u_18, (ref) v_u_16, (ref) v_u_24, (copy) v_u_8, (ref) v_u_23, (copy) v_u_58, (copy) v_u_4, (ref) v_u_28, (ref) v_u_29, (ref) v_u_20, (ref) v_u_22
    local v117
    if v_u_15.isOpen() and (v_u_13.Enabled() and v_u_18.Visible) then
        local v118 = v_u_16.AbsolutePosition.Y
        local v119 = v118 + v_u_16.AbsoluteWindowSize.Y
        local v120 = v_u_18.AbsolutePosition.Y + v_u_18.AbsoluteSize.Y * 0.5
        if v120 <= v119 then
            v117 = v118 <= v120
        else
            v117 = false
        end
    else
        v117 = false
    end
    if v117 and v_u_24 ~= v_u_8.Today() then
        v_u_24 = v_u_8.Today()
        if v_u_23 then
            local v121 = v_u_23
            local v122 = v_u_13.Enabled()
            if v122 then
                local v123 = v_u_58()
                if v123 == nil then
                    v122 = false
                else
                    v122 = v123 < v_u_8.Count
                end
                if v122 then
                    local v124 = v_u_4:IsStudio()
                    if v124 then
                        v124 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
                    end
                    if v124 then
                        v122 = true
                    else
                        if v_u_28 == "no" and os.clock() - v_u_29 > 900 then
                            v_u_28 = "unknown"
                        end
                        v122 = v_u_28 == "yes" and true or v_u_28 == "unknown"
                    end
                    if v122 then
                        v122 = v_u_24 ~= v_u_8.Today()
                    end
                end
            end
            v121.Visible = v122
        end
    end
    local v125 = v_u_20
    if v125 ~= nil then
        local v126 = v_u_15.isOpen() and v_u_13.Enabled()
        if v126 then
            local v127 = v_u_58()
            if v127 == nil then
                v126 = false
            else
                v126 = v127 < v_u_8.Count
            end
            if v126 then
                local v128 = v_u_4:IsStudio()
                if v128 then
                    v128 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
                end
                local v129
                if v128 then
                    v129 = true
                else
                    if v_u_28 == "no" and os.clock() - v_u_29 > 900 then
                        v_u_28 = "unknown"
                    end
                    v129 = v_u_28 == "yes" and true or v_u_28 == "unknown"
                end
                v126 = v129 and (v_u_22 == nil or not v_u_22.Visible)
                if v126 then
                    v126 = v_u_24 ~= v_u_8.Today()
                end
            end
        end
        if v126 then
            v126 = v_u_16.AbsolutePosition.Y + v_u_16.AbsoluteWindowSize.Y < v_u_18.AbsolutePosition.Y + v_u_18.AbsoluteSize.Y * 0.5
        end
        v125.Visible = v126
    end
end
local function v_u_144()
    -- upvalues: (copy) v_u_58, (copy) v_u_8, (copy) v_u_14, (copy) v_u_26, (copy) v_u_107, (copy) v_u_27, (copy) v_u_41, (copy) v_u_44, (copy) v_u_116, (ref) v_u_15, (ref) v_u_23, (copy) v_u_13, (copy) v_u_4, (ref) v_u_28, (ref) v_u_29, (ref) v_u_24, (copy) v_u_130
    local v131 = v_u_58()
    local v132 = v_u_8.DecodeWraps(v_u_14:GetAttribute(v_u_8.WrapsAttribute))
    for v133 = 1, #v_u_26 do
        v_u_107(v133, v131, v132)
    end
    for v134, v135 in v_u_27 do
        local v136
        if v131 == nil or v134 + 1 > v131 + 1 then
            v136 = v_u_44
        else
            v136 = v_u_41
        end
        v135.ImageColor3 = v136
    end
    local v137
    if v131 == nil or v131 >= v_u_8.Count then
        v137 = nil
    else
        v137 = v_u_26[v131 + 1]
    end
    local v138 = v_u_116
    local v139
    if v137 and v_u_15.isOpen() then
        v139 = v137:FindFirstChild("Button")
    else
        v139 = nil
    end
    v138(v139)
    if v_u_23 then
        local v140 = v_u_23
        local v141 = v_u_13.Enabled()
        if v141 then
            local v142 = v_u_58()
            if v142 == nil then
                v141 = false
            else
                v141 = v142 < v_u_8.Count
            end
            if v141 then
                local v143 = v_u_4:IsStudio()
                if v143 then
                    v143 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
                end
                if v143 then
                    v141 = true
                else
                    if v_u_28 == "no" and os.clock() - v_u_29 > 900 then
                        v_u_28 = "unknown"
                    end
                    v141 = v_u_28 == "yes" and true or v_u_28 == "unknown"
                end
                if v141 then
                    v141 = v_u_24 ~= v_u_8.Today()
                end
            end
        end
        v140.Visible = v141
    end
    v_u_130()
end
local function v_u_153() -- name: check
    -- upvalues: (copy) v_u_4, (copy) v_u_8, (ref) v_u_28, (ref) v_u_144, (ref) v_u_30, (copy) v_u_1, (copy) v_u_13, (copy) v_u_46, (ref) v_u_29, (ref) v_u_15
    local v145 = v_u_4:IsStudio()
    if v145 then
        v145 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
    end
    if v145 then
        v_u_28 = "yes"
        v_u_144()
        return
    else
        for _, v146 in v_u_8.Slots do
            if v146.Product == 0 then
                continue
            end
            v147 = true
        end
        local v147 = false
        if v147 and (v_u_28 ~= "never" and not v_u_30) then
            v_u_30 = true
            v_u_144()
            task.spawn(function()
                -- upvalues: (ref) v_u_1, (ref) v_u_30, (ref) v_u_13, (ref) v_u_28, (ref) v_u_46, (ref) v_u_29, (ref) v_u_15, (ref) v_u_144
                local function v148()
                    -- upvalues: (ref) v_u_1
                    return v_u_1:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo)
                end
                local v149, v150 = pcall(v148)
                v_u_30 = false
                local v151
                if v149 and typeof(v150) == "table" then
                    v151 = v150.AdAvailabilityResult
                else
                    v151 = nil
                end
                local v152 = v_u_13.Enabled()
                if v151 == Enum.AdAvailabilityResult.IsAvailable then
                    v_u_28 = "yes"
                elseif v151 and v_u_46[v151] then
                    v_u_28 = "never"
                else
                    v_u_28 = "no"
                    v_u_29 = os.clock()
                end
                if v152 ~= v_u_13.Enabled() then
                    v_u_15.relayout()
                end
                v_u_144()
            end)
        end
    end
end
local function v_u_154() -- name: hideReveal
    -- upvalues: (ref) v_u_22
    if v_u_22 then
        v_u_22.Visible = false
    end
end
local function v_u_163(p155, p156) -- name: showReveal
    -- upvalues: (ref) v_u_22, (copy) v_u_11, (copy) v_u_41, (copy) v_u_45, (ref) v_u_15, (copy) v_u_130
    local v157 = v_u_22
    if v157 ~= nil then
        local v158 = v157:FindFirstChild("Card")
        v158:FindFirstChild("Caption").Text = ("Ad %d reward"):format(p155)
        local v159 = v158:FindFirstChild("Roll")
        v159.Image = v_u_11.Icons[p156.Id] or ""
        local v160 = v158:FindFirstChild("WrapName")
        v160.Text = p156.Name
        v160.TextColor3 = v_u_41
        local v161 = v158:FindFirstChild("Rarity")
        v161.Text = p156.Rarity .. " wrap"
        v161.TextColor3 = v_u_45[p156.Rarity] or v_u_41
        local v162 = v158:FindFirstChild("Glow")
        v162.BackgroundColor3 = v_u_45[p156.Rarity] or v_u_41
        v162.BackgroundTransparency = 0.1
        v157.Visible = true
        v_u_15.pop(v158, 0.6)
        v_u_15.pop(v159, 0.4, 0.08)
        v_u_130()
    end
end
function v_u_13.ClosePopup() -- name: ClosePopup
    -- upvalues: (ref) v_u_22, (copy) v_u_130
    if not (v_u_22 and v_u_22.Visible) then
        return false
    end
    if v_u_22 then
        v_u_22.Visible = false
    end
    v_u_130()
    return true
end
local function v_u_170(p_u_164) -- name: onWatch
    -- upvalues: (copy) v_u_26, (copy) v_u_58, (ref) v_u_31, (ref) v_u_15, (copy) v_u_4, (copy) v_u_8, (ref) v_u_28, (copy) v_u_153, (ref) v_u_32, (copy) v_u_10, (ref) v_u_144
    local v165 = v_u_26[p_u_164]
    local v166 = v_u_58()
    if v166 == nil or (p_u_164 ~= v166 + 1 or v_u_31 ~= nil) then
        v_u_15.play("Menu.Deny", "UI.LowAmmo")
        v_u_15.shake(v165)
        return
    else
        local v167 = v_u_4:IsStudio()
        if v167 then
            v167 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
        end
        if v167 or v_u_28 == "yes" then
            v_u_15.play("Menu.Click", "UI.Switch")
            v_u_31 = p_u_164
            v_u_32 = v_u_32 + 1
            local v_u_168 = v_u_32
            local v169 = v_u_4:IsStudio()
            if v169 then
                v169 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
            end
            if not v169 then
                v_u_28 = "unknown"
            end
            v_u_10.Watch:Fire(p_u_164)
            v_u_144()
            task.delay(90, function()
                -- upvalues: (ref) v_u_32, (copy) v_u_168, (ref) v_u_31, (copy) p_u_164, (ref) v_u_144
                if v_u_32 == v_u_168 and v_u_31 == p_u_164 then
                    v_u_31 = nil
                    v_u_144()
                end
            end)
        else
            v_u_15.play("Menu.Click", "UI.Switch")
            v_u_153()
        end
    end
end
local function v_u_178(p171, p172, _, p173) -- name: onResult
    -- upvalues: (ref) v_u_31, (ref) v_u_32, (copy) v_u_26, (copy) v_u_8, (ref) v_u_15, (copy) v_u_11, (copy) v_u_163, (ref) v_u_28, (ref) v_u_29, (ref) v_u_144, (copy) v_u_153
    v_u_31 = nil
    v_u_32 = v_u_32 + 1
    local v174 = v_u_26[p172]
    local v175 = v_u_8.Result
    if p171 == v175.Granted then
        v_u_15.play("Menu.Buy", "UI.ReloadDone")
        if v174 then
            local v176 = v174:FindFirstChild("Card")
            v_u_15.pop(v176, 1.12)
            v_u_15.burst(v176)
        end
        local v177
        if p173 > 0 then
            v177 = v_u_11.ByIndex[p173]
        else
            v177 = nil
        end
        if v177 then
            v_u_163(p172, v177)
        end
    else
        if p171 == v175.NotReady and true or p171 == v175.Failed then
            v_u_28 = "no"
            v_u_29 = os.clock()
        end
        v_u_15.play("Menu.Deny", "UI.LowAmmo")
        if v174 then
            v_u_15.shake(v174)
        end
    end
    v_u_144()
    if v_u_15.isOpen() and (p171 ~= v175.NotReady and p171 ~= v175.Failed) then
        v_u_153()
    end
end
function v_u_13.RowHeight(p179) -- name: RowHeight
    local v180 = p179 * 330 / 940
    local v181 = p179 * 10 / 940
    return v180 + math.max(4, v181) * 2
end
function v_u_13.SetShown(p182) -- name: SetShown
    -- upvalues: (ref) v_u_16, (copy) v_u_130
    for _, v183 in { "AdsHeader", "AdsSub", "Ads" } do
        local v184 = v_u_16:FindFirstChild(v183)
        if not v184 then
            continue
        end
        v184.Visible = p182
    end
    v_u_130()
end
function v_u_13.Layout(p185, p186) -- name: Layout
    -- upvalues: (ref) v_u_19, (copy) v_u_26, (copy) v_u_27, (ref) v_u_18, (ref) v_u_25
    local v187 = p185 / 940
    local v188 = v_u_19:FindFirstChild("Caption")
    v188.Position = UDim2.new(0, p186 * 1.05, 0.5, 0)
    v188.Size = UDim2.fromOffset(p185 * 0.4, p186 * 0.77)
    local v189 = v187 * 190
    local v190 = v187 * 310
    local v191 = v187 * 56
    local v192 = p185 * 10 / 940
    local v193 = math.max(4, v192)
    local v194 = v193
    for v195, v196 in v_u_26 do
        if v195 > 1 then
            local v197 = v_u_27[v195 - 1]
            v197.AnchorPoint = Vector2.new(0.5, 0.5)
            v197.Size = UDim2.fromOffset(v187 * 34, v187 * 40)
            v197.Position = UDim2.fromOffset(v193 + v191 / 2, v194 + v187 * 128)
            v193 = v193 + v191
        end
        v196.Size = UDim2.fromOffset(v189, v190)
        v196.Position = UDim2.fromOffset(v193, v194)
        v193 = v193 + v189
    end
    v_u_18.CanvasSize = UDim2.fromOffset(v193 + v194, 0)
    for _, v198 in v_u_26 do
        for _, v199 in { v198:FindFirstChild("Card"):FindFirstChild("Amount"), v198:FindFirstChild("Button"):FindFirstChild("Row") } do
            local v200
            if v199 then
                v200 = v199:FindFirstChild("Label")
            else
                v200 = v199
            end
            if not v200 then
                continue
            end
            local v201 = v199.AbsoluteSize.Y
            local v202 = math.floor(v201)
            v200.TextSize = math.max(1, v202)
        end
    end
    if v_u_25 then
        local v203 = v_u_25
        local v204 = v_u_25.Parent.AbsoluteSize.Y
        local v205 = math.floor(v204)
        v203.TextSize = math.max(1, v205)
    end
end
function v_u_13.OnOpen() -- name: OnOpen
    -- upvalues: (ref) v_u_22, (copy) v_u_58, (copy) v_u_26, (ref) v_u_18, (ref) v_u_15, (copy) v_u_13, (copy) v_u_8, (copy) v_u_153, (ref) v_u_144
    if v_u_22 then
        v_u_22.Visible = false
    end
    local v206 = v_u_58()
    local v_u_207
    if v206 == nil then
        v_u_207 = nil
    else
        local v208 = v_u_26
        local v209 = v206 + 1
        local v210 = #v_u_26
        v_u_207 = v208[math.min(v209, v210)]
    end
    if v_u_207 then
        local v211 = v_u_18.Size.X.Offset
        local v212 = v_u_207.Position.X.Offset - v211 * 0.3
        local v213 = v_u_18
        local v214 = Vector2.new
        local v215 = v_u_18.CanvasSize.X.Offset - v211
        local v216 = math.max(0, v215)
        v213.CanvasPosition = v214(math.clamp(v212, 0, v216), 0)
        task.delay(0.4, function()
            -- upvalues: (ref) v_u_15, (ref) v_u_18, (copy) v_u_207
            if v_u_15.isOpen() then
                local v217 = v_u_18.Size.X.Offset
                local v218 = v_u_207.Position.X.Offset - v217 * 0.3
                local v219 = v_u_18
                local v220 = Vector2.new
                local v221 = v_u_18.CanvasSize.X.Offset - v217
                local v222 = math.max(0, v221)
                v219.CanvasPosition = v220(math.clamp(v218, 0, v222), 0)
            end
        end)
    end
    if v_u_13.Enabled() then
        local v223 = v_u_58()
        local v224
        if v223 == nil then
            v224 = false
        else
            v224 = v223 < v_u_8.Count
        end
        if v224 then
            v_u_153()
        end
    end
    v_u_144()
end
function v_u_13.OnClose() -- name: OnClose
    -- upvalues: (ref) v_u_22, (ref) v_u_33, (copy) v_u_1, (copy) v_u_130
    if v_u_22 then
        v_u_22.Visible = false
    end
    if v_u_33 ~= nil then
        if v_u_33 then
            local function v225()
                -- upvalues: (ref) v_u_1, (ref) v_u_33
                v_u_1:UnregisterAdOpportunity(v_u_33)
            end
            pcall(v225)
        end
        v_u_33 = nil
    end
    v_u_130()
end
function v_u_13.Init(p226, p227) -- name: Init
    -- upvalues: (ref) v_u_15, (ref) v_u_17, (ref) v_u_16, (ref) v_u_18, (ref) v_u_19, (copy) v_u_12, (ref) v_u_25, (ref) v_u_20, (ref) v_u_21, (ref) v_u_22, (copy) v_u_154, (copy) v_u_130, (copy) v_u_3, (copy) v_u_8, (copy) v_u_27, (copy) v_u_170, (copy) v_u_26, (copy) v_u_5, (copy) v_u_14, (ref) v_u_23, (copy) v_u_13, (copy) v_u_58, (copy) v_u_4, (ref) v_u_28, (ref) v_u_29, (ref) v_u_24, (ref) v_u_144, (copy) v_u_10, (copy) v_u_178
    v_u_15 = p227
    v_u_17 = p226
    v_u_16 = v_u_17:WaitForChild("Body")
    v_u_18 = v_u_16:WaitForChild("Ads")
    v_u_19 = v_u_16:WaitForChild("AdsHeader")
    v_u_12.Apply(v_u_19)
    local v228 = v_u_19:FindFirstChild("Timer")
    if v228 then
        v228 = v228:FindFirstChild("Label")
    end
    v_u_25 = v228
    v_u_20 = v_u_17:FindFirstChild("AdsHint")
    if v_u_20 then
        v_u_12.Apply(v_u_20)
        v_u_21 = v_u_20.Position
    end
    local v229 = v_u_17:FindFirstAncestorOfClass("ScreenGui")
    if v229 then
        v229 = v229:FindFirstChild("AdsReveal")
    end
    v_u_22 = v229
    if v_u_22 then
        v_u_12.Apply(v_u_22)
        v_u_22.Visible = false
        v_u_22.Activated:Connect(v_u_154)
        local v230 = v_u_22:FindFirstChild("Card"):FindFirstChild("Continue")
        if v230 then
            v230 = v230:FindFirstChild("Button")
        end
        if v230 then
            v_u_15.hookButton(v230)
            v230.Activated:Connect(function()
                -- upvalues: (ref) v_u_15, (ref) v_u_22, (ref) v_u_130
                v_u_15.play("Menu.Click", "UI.Switch")
                if v_u_22 then
                    v_u_22.Visible = false
                end
                v_u_130()
            end)
        end
    end
    local v231 = v_u_3:WaitForChild("Assets"):WaitForChild("UI")
    local v232 = v231:WaitForChild("AdRewardCard")
    v_u_12.Apply(v232)
    local v233 = v231:WaitForChild("AdRewardArrow")
    for _, v234 in v_u_18:GetChildren() do
        if not v234:IsA("GuiObject") then
            continue
        end
        v234:Destroy()
    end
    for v_u_235 = 1, v_u_8.Count do
        if v_u_235 > 1 then
            local v236 = v233:Clone()
            v236.Name = "Arrow" .. v_u_235 - 1
            v236.Parent = v_u_18
            local v237 = v_u_27
            table.insert(v237, v236)
        end
        local v238 = v232:Clone()
        v238.Name = "Ad" .. v_u_235
        v238.LayoutOrder = v_u_235
        v238.Parent = v_u_18
        local v239 = v238:FindFirstChild("Button")
        v_u_15.hookButton(v239)
        v239.Activated:Connect(function()
            -- upvalues: (ref) v_u_170, (copy) v_u_235
            v_u_170(v_u_235)
        end)
        local v240 = v_u_26
        table.insert(v240, v238)
    end
    if v_u_20 then
        v_u_15.hookButton(v_u_20)
        v_u_20.Activated:Connect(function()
            -- upvalues: (ref) v_u_15, (ref) v_u_16, (ref) v_u_19, (ref) v_u_5
            v_u_15.play("Menu.Click", "UI.Switch")
            local v241 = v_u_16.AbsoluteCanvasSize.Y - v_u_16.AbsoluteWindowSize.Y
            local v242 = math.max(0, v241)
            local v243 = v_u_19.Position.Y.Offset - v_u_16.AbsoluteWindowSize.Y * 0.02
            local v244 = math.max(0, v243)
            local v245 = math.min(v242, v244)
            v_u_5:Create(v_u_16, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ["CanvasPosition"] = Vector2.new(0, v245)
            }):Play()
        end)
    end
    v_u_16:GetPropertyChangedSignal("CanvasPosition"):Connect(v_u_130)
    task.spawn(function()
        -- upvalues: (ref) v_u_14, (ref) v_u_23, (ref) v_u_13, (ref) v_u_58, (ref) v_u_8, (ref) v_u_4, (ref) v_u_28, (ref) v_u_29, (ref) v_u_24
        local v246 = v_u_14:WaitForChild("PlayerGui"):WaitForChild("JoinMenu", 30)
        if v246 then
            v246 = v246:WaitForChild("Main", 10)
        end
        if v246 then
            v246 = v246:WaitForChild("Nav", 10)
        end
        if v246 then
            v246 = v246:WaitForChild("Shop", 10)
        end
        if v246 then
            v246 = v246:WaitForChild("Button", 10)
        end
        if v246 then
            v246 = v246:FindFirstChild("Free")
        end
        v_u_23 = v246
        if v_u_23 then
            local v247 = v_u_23
            local v248 = v_u_13.Enabled()
            if v248 then
                local v249 = v_u_58()
                if v249 == nil then
                    v248 = false
                else
                    v248 = v249 < v_u_8.Count
                end
                if v248 then
                    local v250 = v_u_4:IsStudio()
                    if v250 then
                        v250 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
                    end
                    if v250 then
                        v248 = true
                    else
                        if v_u_28 == "no" and os.clock() - v_u_29 > 900 then
                            v_u_28 = "unknown"
                        end
                        v248 = v_u_28 == "yes" and true or v_u_28 == "unknown"
                    end
                    if v248 then
                        v248 = v_u_24 ~= v_u_8.Today()
                    end
                end
            end
            v247.Visible = v248
        end
        while true do
            repeat
                task.wait(30)
            until v_u_24 ~= nil and (v_u_24 ~= v_u_8.Today() and v_u_23)
            local v251 = v_u_23
            local v252 = v_u_13.Enabled()
            if v252 then
                local v253 = v_u_58()
                if v253 == nil then
                    v252 = false
                else
                    v252 = v253 < v_u_8.Count
                end
                if v252 then
                    local v254 = v_u_4:IsStudio()
                    if v254 then
                        v254 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
                    end
                    if v254 then
                        v252 = true
                    else
                        if v_u_28 == "no" and os.clock() - v_u_29 > 900 then
                            v_u_28 = "unknown"
                        end
                        v252 = v_u_28 == "yes" and true or v_u_28 == "unknown"
                    end
                    if v252 then
                        v252 = v_u_24 ~= v_u_8.Today()
                    end
                end
            end
            v251.Visible = v252
        end
    end)
    for _, v255 in { v_u_8.WatchedAttribute, v_u_8.DateAttribute, v_u_8.WrapsAttribute } do
        v_u_14:GetAttributeChangedSignal(v255):Connect(v_u_144)
    end
    local function v257() -- name: worldChanged
        -- upvalues: (ref) v_u_28, (ref) v_u_4, (ref) v_u_8, (ref) v_u_15, (ref) v_u_144
        local v256 = v_u_4:IsStudio()
        if v256 then
            v256 = workspace:GetAttribute(v_u_8.FakeAttribute) == true
        end
        v_u_28 = v256 and "yes" or "unknown"
        v_u_15.relayout()
        v_u_144()
    end
    workspace:GetAttributeChangedSignal(v_u_8.FakeAttribute):Connect(v257)
    workspace:GetAttributeChangedSignal(v_u_8.OffsetAttribute):Connect(v_u_144)
    v_u_10.Result.OnClientEvent:Connect(v_u_178)
    local v_u_258 = -1
    local v_u_259 = v_u_8.Today()
    v_u_4.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_15, (ref) v_u_8, (ref) v_u_258, (ref) v_u_25, (ref) v_u_259, (ref) v_u_144, (ref) v_u_20, (ref) v_u_17, (ref) v_u_21
        if v_u_15.isOpen() then
            local v260 = v_u_8.SecondsLeft()
            local v261 = math.floor(v260)
            if v261 ~= v_u_258 then
                v_u_258 = v261
                if v_u_25 then
                    local v262 = v_u_25
                    local v263 = math.floor(v261)
                    local v264 = math.max(0, v263)
                    v262.Text = "New rewards in " .. ("%d:%02d:%02d"):format(v264 // 3600, v264 // 60 % 60, v264 % 60)
                end
                local v265 = v_u_8.Today()
                if v265 ~= v_u_259 then
                    v_u_259 = v265
                    v_u_144()
                end
            end
            local v266 = v_u_20
            if v266 and v266.Visible then
                local v267 = os.clock() * 4
                local v268 = math.sin(v267) * v_u_17.AbsoluteSize.Y * 0.006
                v266.Position = v_u_21 + UDim2.fromOffset(0, v268)
            end
        end
    end)
    v_u_144()
end
return v_u_13
