local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TweenService")
local v5 = v_u_2:WaitForChild("Services")
local v6 = v5:WaitForChild("BossService")
local v_u_7 = require(v6:WaitForChild("BossPackets"))
local v_u_8 = require(v6:WaitForChild("BossConfig"))
require(v5:WaitForChild("RoundService"):WaitForChild("RoundPackets"))
local v_u_9 = require(script.Parent:WaitForChild("RoundHud"))
local v_u_10 = require(v5:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_11 = require(script.Parent:WaitForChild("HideUi"))
local v_u_12 = require(script.Parent:WaitForChild("HitFeedback"))
local v_u_13 = require(script.Parent:WaitForChild("StrokeThickness"))
local v14 = {}
local v_u_15 = v1.LocalPlayer
local v16 = require(v_u_2:WaitForChild("Packages"):WaitForChild("Packet"))
local v17 = v_u_7.Announce
local v_u_18
if type(v17) == "table" and v17.OnClientEvent ~= nil then
    v_u_18 = v17
else
    v_u_18 = v16("BossAnnounce", v16.NumberU8, v16.NumberU16, v16.NumberU16)
end
local v_u_19 = (type(v17) ~= "table" or v17.Entrance == nil) and (v_u_7.AnnounceKind or {
    ["Entrance"] = 1,
    ["Sacs"] = 2,
    ["SacBroken"] = 3,
    ["Down"] = 4,
    ["Up"] = 5,
    ["Phase"] = 6,
    ["Enraged"] = 7,
    ["Killed"] = 8,
    ["Call"] = 9
}) or v17
local v_u_20 = v_u_7.Zone
local v_u_21 = Color3.new(1, 1, 1)
local v_u_22 = Color3.fromRGB(255, 127, 168)
local v_u_23 = Color3.fromRGB(200, 242, 90)
local v_u_24 = Color3.fromRGB(255, 197, 66)
local v_u_25 = Color3.fromRGB(201, 191, 211)
local v_u_26 = Color3.fromRGB(58, 46, 68)
local v_u_27 = Color3.fromRGB(122, 116, 128)
local v_u_28 = Color3.fromRGB(11, 7, 14)
local v_u_29 = {
    ["Brood"] = {
        ["Icon"] = "rbxassetid://79844573331866",
        ["Outline"] = "rbxassetid://116761958792354"
    },
    ["Thick"] = {
        ["Icon"] = "rbxassetid://75821465858071",
        ["Outline"] = "rbxassetid://115787235269966"
    },
    ["Spider"] = {
        ["Icon"] = "rbxassetid://137592204606313",
        ["Outline"] = "rbxassetid://129530572737704"
    },
    ["Flyer"] = {
        ["Icon"] = "rbxassetid://136648421419404",
        ["Outline"] = "rbxassetid://139643454684254"
    }
}
local v_u_30 = Color3.fromRGB(128, 122, 116)
local v_u_31 = Color3.fromRGB(214, 205, 190)
local function v35(p32, p33, p34) -- name: seq
    return ColorSequence.new({ ColorSequenceKeypoint.new(0, p32), ColorSequenceKeypoint.new(0.45, p33), ColorSequenceKeypoint.new(1, p34) })
end
local v_u_36 = v35(Color3.fromRGB(255, 179, 204), v_u_22, Color3.fromRGB(217, 70, 124))
local v_u_37 = v35(Color3.fromRGB(185, 179, 170), Color3.fromRGB(135, 129, 122), Color3.fromRGB(92, 87, 82))
local v_u_38 = v35(Color3.fromRGB(156, 106, 132), Color3.fromRGB(122, 78, 102), Color3.fromRGB(94, 58, 78))
local v_u_39 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_40 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_41 = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v_u_42 = nil
local v_u_43 = nil
local v_u_44 = nil
local v_u_45 = nil
local v_u_46 = nil
local v_u_47 = nil
local v_u_48 = nil
local v_u_49 = nil
local v_u_50 = nil
local v_u_51 = nil
local v_u_52 = nil
local v_u_53 = nil
local v_u_54 = nil
local v_u_55 = nil
local v_u_56 = {}
local v_u_57 = nil
local v_u_58 = {}
local v_u_59 = {}
local v_u_60 = {}
local v_u_61 = 0
local v_u_62 = ""
local v_u_63 = {}
local function v_u_68(p64, p65, ...) -- name: guard
    -- upvalues: (copy) v_u_63
    local v66, v67 = pcall(p65, ...)
    if not (v66 or v_u_63[p64]) then
        v_u_63[p64] = true
        warn(("[BossHud] %s failed: %s"):format(p64, (tostring(v67))))
    end
end
local function v_u_72(p69, p70) -- name: pop
    -- upvalues: (copy) v_u_4, (copy) v_u_41
    local v71 = p69:FindFirstChildOfClass("UIScale")
    if v71 then
        v71.Scale = p70
        v_u_4:Create(v71, v_u_41, {
            ["Scale"] = 1
        }):Play()
    end
end
local function v_u_82(p73) -- name: buildSegments
    -- upvalues: (copy) v_u_58, (copy) v_u_2, (ref) v_u_50
    for _, v74 in v_u_58 do
        v74.Frame:Destroy()
    end
    local v75 = v_u_58
    table.clear(v75)
    local v76 = v_u_2:WaitForChild("Assets"):WaitForChild("UI"):WaitForChild("BossSegment")
    local v77 = v_u_50:FindFirstChildOfClass("UIListLayout")
    local v78 = (1 - (not v77 and 0 or v77.Padding.Scale) * (p73 - 1)) / p73
    for v79 = 1, p73 do
        local v80 = v76:Clone()
        v80.LayoutOrder = v79
        v80.Size = UDim2.fromScale(v78, 1)
        local v81 = v80:FindFirstChild("Fill")
        v80.Parent = v_u_50
        v_u_58[v79] = {
            ["Frame"] = nil,
            ["Fill"] = nil,
            ["Trail"] = nil,
            ["Gradient"] = nil,
            ["Stripes"] = nil,
            ["Frac"] = 1,
            ["Mode"] = "pink",
            ["Token"] = 0,
            ["Frame"] = v80,
            ["Fill"] = v81,
            ["Trail"] = v80:FindFirstChild("Trail"),
            ["Gradient"] = v81:FindFirstChildOfClass("UIGradient"),
            ["Stripes"] = v81:FindFirstChild("Stripes")
        }
    end
end
local function v_u_88(p_u_83, p_u_84) -- name: setSeg
    -- upvalues: (copy) v_u_4, (copy) v_u_40, (copy) v_u_39
    local v85 = p_u_84 - p_u_83.Frac
    if math.abs(v85) < 0.001 then
        return
    else
        local v86 = p_u_84 < p_u_83.Frac
        p_u_83.Frac = p_u_84
        p_u_83.Token = p_u_83.Token + 1
        local v_u_87 = p_u_83.Token
        if v86 then
            v_u_4:Create(p_u_83.Fill, v_u_40, {
                ["Size"] = UDim2.fromScale(p_u_84, 1)
            }):Play()
            task.delay(0.35, function()
                -- upvalues: (copy) p_u_83, (copy) v_u_87, (ref) v_u_4, (ref) v_u_39, (copy) p_u_84
                if p_u_83.Token == v_u_87 and p_u_83.Trail.Parent then
                    v_u_4:Create(p_u_83.Trail, v_u_39, {
                        ["Size"] = UDim2.fromScale(p_u_84, 1)
                    }):Play()
                end
            end)
        else
            p_u_83.Fill.Size = UDim2.fromScale(p_u_84, 1)
            p_u_83.Trail.Size = UDim2.fromScale(p_u_84, 1)
        end
    end
end
local function v_u_97(p89, p90) -- name: setMode
    -- upvalues: (copy) v_u_37, (copy) v_u_38, (copy) v_u_36
    if p89.Mode ~= p90 then
        p89.Mode = p90
        local v91 = p89.Gradient
        local v92
        if p90 == "stone" then
            v92 = v_u_37
        elseif p90 == "muted" then
            v92 = v_u_38
        else
            v92 = v_u_36
        end
        v91.Color = v92
        if p89.Stripes then
            p89.Stripes.Visible = p90 == "stone"
        end
    end
    local v93 = p89.Stripes
    if v93 and v93.Visible then
        local v94 = p89.Frame.AbsoluteSize.Y + 0.5
        local v95 = math.floor(v94)
        local v96 = math.max(4, v95)
        if v93.TileSize.X.Offset ~= v96 then
            v93.TileSize = UDim2.fromOffset(v96, v96)
        end
    end
end
local function v_u_122() -- name: refreshBar
    -- upvalues: (ref) v_u_55, (copy) v_u_58, (ref) v_u_49, (copy) v_u_88, (copy) v_u_97, (ref) v_u_61, (copy) v_u_72
    local v98 = v_u_55
    if v98 and #v_u_58 ~= 0 then
        local v99 = #v_u_58
        local v100 = v98:GetAttribute("MaxHealth")
        local v101 = typeof(v100) ~= "number" and 1 or v100
        local v102 = math.max(v101, 1)
        local v103 = v98:GetAttribute("Health")
        if typeof(v103) ~= "number" then
            v103 = v102
        end
        local v104 = math.clamp(v103, 0, v102)
        local v105 = v98:GetAttribute("Phase")
        local v106 = typeof(v105) ~= "number" and 1 or v105
        local v107 = math.floor(v106)
        local v108 = math.clamp(v107, 1, v99)
        local v109 = v98:GetAttribute("Armoured") == true
        local v110 = v99 - v108 + 1
        local v111 = math.ceil(v104)
        local v112 = math.max(0, v111)
        local v113 = tostring(v112):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        if v_u_49.Text ~= v113 then
            v_u_49.Text = v113
        end
        local v114 = v102 / v99
        for v115, v116 in v_u_58 do
            local v117 = v_u_88
            local v118 = (v104 - (v115 - 1) * v114) / v114
            v117(v116, (math.clamp(v118, 0, 1)))
            local v119 = v_u_97
            local v120
            if v115 == v110 then
                v120 = v109 and "stone" or "pink"
            else
                v120 = v115 < v110 and "muted" or "pink"
            end
            v119(v116, v120)
        end
        local v121 = v_u_61 ~= 0 and v_u_61 < v108 and v_u_58[v110]
        if v121 then
            v_u_72(v121.Frame, 1.25)
        end
        v_u_61 = v108
    end
end
local function v_u_138(p123, p124) -- name: setShield
    -- upvalues: (ref) v_u_47, (ref) v_u_62, (ref) v_u_46, (copy) v_u_22, (copy) v_u_26, (copy) v_u_28, (copy) v_u_25, (ref) v_u_48, (copy) v_u_72
    if v_u_47.Text ~= p124 then
        v_u_47.Text = p124
    end
    local v125
    if p124 == "Exposed" then
        v125 = true
    elseif p123 == "stone" then
        v125 = p124 ~= "Armoured"
    else
        v125 = false
    end
    local v126 = p123 .. (v125 and "-plain" or "")
    if v_u_62 ~= v126 then
        local v127 = v_u_62 ~= ""
        if v127 then
            v127 = string.split(v_u_62, "-")[1] ~= p123
        end
        v_u_62 = v126
        v_u_46.Visible = p123 ~= "none"
        local v128 = p123 == "pink"
        local v129 = v_u_46
        local v130
        if v128 then
            v130 = v_u_22
        else
            v130 = v_u_26
        end
        v129.BackgroundColor3 = v130
        local v131 = v_u_47
        local v132
        if v128 then
            v132 = v_u_28
        else
            v132 = v_u_25
        end
        v131.TextColor3 = v132
        local v133
        if v125 then
            v133 = nil
        else
            v133 = p123 == "pink" and "rbxassetid://106351368375180" or (p124 == "Armoured" and "rbxassetid://110539526362639" or nil)
        end
        v_u_48.Visible = v133 ~= nil
        if v133 then
            v_u_48.Image = v133
            local v134 = v_u_48
            local v135
            if v128 then
                v135 = v_u_28
            else
                v135 = v_u_25
            end
            v134.ImageColor3 = v135
        end
        v_u_47.Position = UDim2.fromScale(v133 and 0.24 or 0.08, 0.5)
        v_u_47.Size = UDim2.fromScale(v133 and 0.69 or 0.84, 0.6)
        local v136 = v_u_47
        local v137
        if v133 then
            v137 = Enum.TextXAlignment.Left
        else
            v137 = Enum.TextXAlignment.Center
        end
        v136.TextXAlignment = v137
        if v127 and p123 ~= "none" then
            v_u_72(v_u_46, 1.3)
        end
    end
end
local function v_u_148() -- name: refreshTop
    -- upvalues: (ref) v_u_55, (copy) v_u_8, (ref) v_u_44, (copy) v_u_22, (copy) v_u_21, (ref) v_u_45, (copy) v_u_138
    local v139 = v_u_55
    if v139 then
        local v140 = v139:GetAttribute("Enraged") == true
        local v141 = v_u_55
        if v141 then
            v141 = v141:GetAttribute("Name")
        end
        if typeof(v141) ~= "string" or v141 == "" then
            v141 = v_u_8.Name
        end
        if v_u_44.Text ~= v141 then
            v_u_44.Text = v141
        end
        local v142 = v_u_44
        local v143
        if v140 then
            v143 = v_u_22
        else
            v143 = v_u_21
        end
        v142.TextColor3 = v143
        v_u_45.Visible = v140
        local v144 = v139:GetAttribute("State")
        if v144 == "Dying" or v144 == "Dead" then
            v_u_138("none", "")
            return
        elseif v144 == "Staggered" then
            local v145 = v139:GetAttribute("WindowEnds")
            local v146 = (typeof(v145) ~= "number" and 0 or v145) - workspace:GetServerTimeNow()
            local v147 = math.ceil(v146)
            v_u_138("pink", ("Exposed %ds"):format((math.max(0, v147))))
            return
        elseif v144 == "Lurching" then
            v_u_138("stone", "Collapsing")
            return
        elseif v144 == "Ascending" or v144 == "Entering" then
            v_u_138("stone", "Arriving")
            return
        elseif v144 == "Recovering" then
            v_u_138("stone", "Getting up")
            return
        elseif v139:GetAttribute("Armoured") == true then
            v_u_138("stone", "Armoured")
        else
            v_u_138("pink", "Exposed")
        end
    else
        return
    end
end
local v_u_149 = Color3.fromRGB(185, 179, 170)
local v_u_150 = {}
local function v_u_189() -- name: sacEntries
    -- upvalues: (ref) v_u_55, (copy) v_u_150, (copy) v_u_29
    local v151 = v_u_55
    local v152 = v151:GetAttribute("SacsTotal")
    local v153 = typeof(v152) ~= "number" and 0 or v152
    local v154 = math.floor(v153)
    local v155 = math.max(0, v154)
    local v156 = v151:GetAttribute("SacsLeft")
    local v157 = typeof(v156) ~= "number" and 0 or v156
    local v158 = math.floor(v157)
    local v159 = math.max(0, v158)
    local v160 = v151.Parent
    if v160 then
        v160 = v151.Parent:FindFirstChild("Sacs")
    end
    local v161 = {}
    if v160 then
        for _, v162 in v160:GetChildren() do
            local v163 = v162:GetAttribute("Id")
            local v164 = typeof(v163) ~= "number" and -1 or v163
            if v164 < 0 then
                continue
            end
            local v165 = v162:GetAttribute("State")
            local v166 = v162:GetAttribute("Type")
            local v167 = v162:GetAttribute("MaxHealth")
            local v168 = typeof(v167) ~= "number" and 1 or v167
            local v169 = math.max(v168, 1)
            v161[v164] = true
            local v170 = v_u_150
            local v171 = {
                ["Id"] = v164,
                ["Type"] = (typeof(v166) ~= "string" or not v_u_29[v166] and v166 ~= "Queen") and "Brood" or v166,
                ["State"] = typeof(v165) ~= "string" and "Carried" or v165
            }
            local v172 = v162:GetAttribute("Health")
            if typeof(v172) ~= "number" then
                v172 = v169
            end
            local v173 = v172 / v169
            v171.Frac = math.clamp(v173, 0, 1)
            v171.Armoured = v162:GetAttribute("Armoured") ~= false
            v170[v164] = v171
        end
    end
    local v174 = {}
    local v175 = nil
    for v176, v177 in v_u_150 do
        if not v161[v176] then
            v177.State = "Burst"
        end
        if v177.Type == "Queen" and v161[v176] then
            if v175 ~= nil and v177.Id <= v175.Id then
                continue
            end
            v175 = v177
        else
            if v177.Type == "Queen" then
                continue
            end
            table.insert(v174, v177)
        end
    end
    if v175 then
        local v178 = v155 - 1
        v155 = math.max(0, v178)
    end
    table.sort(v174, function(p179, p180)
        return p179.Id < p180.Id
    end)
    local v181 = {}
    if v175 then
        table.insert(v181, v175)
    end
    local v182 = #v174 - v155 + 1
    for v183 = math.max(1, v182), #v174 do
        local v184 = v174[v183]
        table.insert(v181, v184)
    end
    for v185 = 1, #v174 - v155 do
        v_u_150[v174[v185].Id] = nil
    end
    local v186 = 0
    for _, v187 in v181 do
        if v187.State == "Burst" then
            continue
        end
        v186 = v186 + 1
    end
    local v188 = v159 - v186
    for _ = 1, math.max(0, v188) do
        table.insert(v181, {
            ["Id"] = -1,
            ["Type"] = "Brood",
            ["State"] = "Carried",
            ["Frac"] = 1
        })
    end
    return v181
end
local function v_u_204(p190, p191) -- name: paintIcon
    -- upvalues: (copy) v_u_29, (copy) v_u_27, (copy) v_u_26, (copy) v_u_24, (copy) v_u_25, (copy) v_u_149, (copy) v_u_22
    local v192 = v_u_29[p191.Type == "Queen" and "Thick" or p191.Type] or v_u_29.Brood
    local v193 = p190:FindFirstChild("Icon")
    local v194 = p190:FindFirstChild("Outline")
    local v195 = p190:FindFirstChild("Clip")
    local v196 = v195:FindFirstChild("Fill")
    local v197 = p190:FindFirstChild("X")
    local v198 = p190:FindFirstChild("XOutline")
    if v193.Image ~= v192.Icon then
        v193.Image = v192.Icon
        v196.Image = v192.Icon
        v194.Image = v192.Outline
    end
    local v199 = p191.State
    local v200 = v199 == "Burst"
    v197.Visible = v200
    v198.Visible = v200
    local v201 = 0
    if v200 then
        v193.ImageColor3 = v_u_27
    elseif v199 == "Landed" or v199 == "Open" then
        v193.ImageColor3 = v_u_26
        local v202 = p191.Frac
        v201 = math.max(v202, 0.08)
    elseif v199 == "Flying" then
        v193.ImageColor3 = v_u_24
    else
        v193.ImageColor3 = v_u_25
    end
    v193.ImageTransparency = v199 == "Carried" and 0.3 or 0
    local v203
    if p191.Type == "Queen" and p191.Armoured then
        v203 = v_u_149
    else
        v203 = v_u_22
    end
    v196.ImageColor3 = v203
    v195.Visible = v201 > 0
    if v201 > 0 then
        v195.Size = UDim2.fromScale(1, v201)
        v196.Size = UDim2.fromScale(1, 1 / v201)
    end
end
local function v_u_213() -- name: refreshSacs
    -- upvalues: (ref) v_u_55, (copy) v_u_189, (ref) v_u_51, (copy) v_u_2, (copy) v_u_59, (copy) v_u_204, (copy) v_u_60, (copy) v_u_72
    if v_u_55 then
        local v205 = v_u_189()
        v_u_51.Visible = #v205 > 0
        local v206 = v_u_2:WaitForChild("Assets"):WaitForChild("UI"):WaitForChild("BossSacIcon")
        while #v_u_59 < #v205 do
            local v207 = v206:Clone()
            v207.LayoutOrder = #v_u_59 + 1
            v207.Parent = v_u_51
            local v208 = v_u_59
            table.insert(v208, v207)
        end
        while #v_u_59 > #v205 do
            table.remove(v_u_59):Destroy()
        end
        for v209, v210 in v205 do
            local v211 = v_u_59[v209]
            v_u_204(v211, v210)
            if v210.Id < 0 then
                continue
            end
            local v212 = v_u_60[v210.Id]
            if v212 == v210.State then
                continue
            end
            v_u_60[v210.Id] = v210.State
            if v212 == nil or v210.State ~= "Burst" and v210.State ~= "Landed" then
                continue
            end
            v_u_72(v211, v210.State == "Burst" and 1.5 or 1.25)
        end
    end
end
local function v_u_222() -- name: unbind
    -- upvalues: (copy) v_u_56, (ref) v_u_55, (copy) v_u_58, (copy) v_u_59, (copy) v_u_60, (copy) v_u_150, (ref) v_u_61, (ref) v_u_62, (ref) v_u_57, (copy) v_u_11, (copy) v_u_9, (ref) v_u_52, (ref) v_u_42
    for _, v214 in v_u_56 do
        v214:Disconnect()
    end
    local v215 = v_u_56
    table.clear(v215)
    v_u_55 = nil
    for _, v216 in v_u_58 do
        v216.Frame:Destroy()
    end
    local v217 = v_u_58
    table.clear(v217)
    for _, v218 in v_u_59 do
        v218:Destroy()
    end
    local v219 = v_u_59
    table.clear(v219)
    local v220 = v_u_60
    table.clear(v220)
    local v221 = v_u_150
    table.clear(v221)
    v_u_61 = 0
    v_u_62 = ""
    if v_u_57 then
        v_u_11.Hold(v_u_57, "boss", false)
        v_u_57 = nil
    end
    v_u_9.SetAnnounceBelow(nil)
    v_u_52.Visible = false
    if v_u_42 then
        v_u_42.Enabled = false
    end
end
local function v_u_232(p_u_223) -- name: bind
    -- upvalues: (ref) v_u_55, (copy) v_u_82, (copy) v_u_8, (ref) v_u_61, (ref) v_u_62, (copy) v_u_56, (copy) v_u_68, (copy) v_u_122, (copy) v_u_222, (copy) v_u_9, (ref) v_u_43
    v_u_55 = p_u_223
    local v224 = v_u_82
    local v225 = v_u_8.Phases
    v224((math.max(1, v225)))
    v_u_61 = 0
    v_u_62 = ""
    local v226 = v_u_56
    local v227 = p_u_223:GetAttributeChangedSignal("Health")
    local function v228()
        -- upvalues: (ref) v_u_68, (ref) v_u_122
        v_u_68("bar", v_u_122)
    end
    table.insert(v226, v227:Connect(v228))
    local v229 = v_u_56
    local v230 = p_u_223.AncestryChanged
    local function v231()
        -- upvalues: (copy) p_u_223, (ref) v_u_55, (ref) v_u_68, (ref) v_u_222
        if not p_u_223:IsDescendantOf(workspace) and v_u_55 == p_u_223 then
            v_u_68("unbind", v_u_222)
        end
    end
    table.insert(v229, v230:Connect(v231))
    v_u_9.SetAnnounceBelow(v_u_43)
end
local function v_u_239() -- name: step
    -- upvalues: (ref) v_u_55, (copy) v_u_222, (copy) v_u_232, (ref) v_u_42, (copy) v_u_15, (ref) v_u_57, (copy) v_u_11, (copy) v_u_68, (copy) v_u_122, (copy) v_u_148, (copy) v_u_213
    local v233 = workspace:FindFirstChild("Boss")
    if v233 then
        v233 = v233:FindFirstChild("Spider")
    end
    if v233 ~= v_u_55 then
        if v_u_55 then
            v_u_222()
        end
        if v233 then
            v_u_232(v233)
        end
    end
    local v234 = v_u_42
    if v_u_55 then
        local v235 = v_u_15:FindFirstChildOfClass("PlayerGui")
        if v235 then
            v235 = v235:FindFirstChild("RoundHud")
        end
        if v235 then
            v235 = v235:FindFirstChild("Timer")
        end
        if v235 ~= v_u_57 then
            if v_u_57 then
                v_u_11.Hold(v_u_57, "boss", false)
            end
            v_u_57 = v235
            if v235 then
                v_u_11.Hold(v235, "boss", true)
            end
        end
        local v236 = workspace:GetAttribute("RoundState")
        local v237 = v236 == "Playing" and true or v236 == "Finale"
        if v237 then
            local v238 = v_u_15.Character
            if v238 then
                v238 = v238:FindFirstChildOfClass("Humanoid")
            end
            if v238 == nil then
                v237 = false
            else
                v237 = v238.Health > 0
            end
        end
        v234.Enabled = v237
        if v237 then
            v_u_68("bar", v_u_122)
            v_u_68("top", v_u_148)
            v_u_68("sacs", v_u_213)
        end
    else
        v234.Enabled = false
        return
    end
end
local v_u_240 = {
    [2] = "The Crossing. It runs across the arena",
    [3] = "Enraged. It\'s faster now"
}
local v_u_241 = (-1 / 0)
local v_u_242 = 0
local function v_u_247(p_u_243, p_u_244) -- name: bannerAfterPhase
    -- upvalues: (ref) v_u_241, (ref) v_u_242, (copy) v_u_9, (ref) v_u_55
    local v245 = v_u_241 + 2.4 - os.clock()
    if v245 <= 0 then
        v_u_242 = v_u_242 + 1
        v_u_9.Announce(p_u_243, p_u_244)
    else
        v_u_242 = v_u_242 + 1
        local v_u_246 = v_u_242
        task.delay(v245, function()
            -- upvalues: (copy) v_u_246, (ref) v_u_242, (ref) v_u_55, (ref) v_u_9, (copy) p_u_243, (copy) p_u_244
            if v_u_246 == v_u_242 and v_u_55 then
                v_u_9.Announce(p_u_243, p_u_244)
            end
        end)
    end
end
local function v_u_266(p248, p249, p250) -- name: onAnnounce
    -- upvalues: (copy) v_u_68, (copy) v_u_239, (copy) v_u_19, (ref) v_u_55, (copy) v_u_8, (ref) v_u_242, (copy) v_u_9, (copy) v_u_10, (copy) v_u_247, (ref) v_u_241, (copy) v_u_240, (copy) v_u_213
    v_u_68("bind", v_u_239)
    if p248 == v_u_19.Entrance then
        task.wait()
        local v251 = v_u_55
        if v251 then
            v251 = v251:GetAttribute("Name")
        end
        if typeof(v251) ~= "string" or v251 == "" then
            v251 = v_u_8.Name
        end
        v_u_242 = v_u_242 + 1
        v_u_9.Announce(v251, "Break its egg sacs, then hit the flesh")
        v_u_10.Play("Round.Start")
    elseif p248 == v_u_19.Sacs then
        v_u_247("Break the egg sacs", ("0 of %d broken"):format(p249))
    elseif p248 == v_u_19.SacBroken then
        local v252 = math.max(p250, 1)
        if p249 <= 0 then
            v_u_242 = v_u_242 + 1
            v_u_9.Announce("All sacs broken!", "Its armour is gone. It\'s coming down")
        else
            local v253 = ("%d of %d broken"):format(v252 - p249, v252)
            v_u_242 = v_u_242 + 1
            v_u_9.Announce("Sac broken!", v253)
        end
    elseif p248 == v_u_19.Down then
        local v254 = ("Hit the flesh! %d seconds"):format(p249)
        v_u_242 = v_u_242 + 1
        v_u_9.Announce("IT\'S DOWN", v254)
    elseif p248 == v_u_19.Up then
        local v255
        if v_u_8.Phases <= p249 then
            v255 = ("Phase %d. Its queen is coming"):format(p249)
        else
            v255 = ("Phase %d. More sacs are coming"):format(p249)
        end
        v_u_242 = v_u_242 + 1
        v_u_9.Announce("It\'s getting up", v255)
    elseif p248 == v_u_19.Phase then
        v_u_241 = os.clock()
        local v256 = ("Phase %d"):format(p249)
        local v257 = v_u_240[p249] or "It\'s angrier now"
        v_u_242 = v_u_242 + 1
        v_u_9.Announce(v256, v257)
        v_u_10.Play("Wave.Clear")
    elseif p248 == v_u_19.Killed then
        local v258 = "%s down in %d:%02d"
        local v259 = v_u_55
        if v259 then
            v259 = v259:GetAttribute("Name")
        end
        if typeof(v259) ~= "string" or v259 == "" then
            v259 = v_u_8.Name
        end
        local v260 = v258:format(v259, p249 // 60, p249 % 60)
        v_u_242 = v_u_242 + 1
        v_u_9.Announce("Killed!", v260)
    elseif p248 == v_u_19.Call then
        if p249 > 0 then
            v_u_242 = v_u_242 + 1
            v_u_9.Announce("Brood call!", "Worms are pouring out of the sacs")
        end
    elseif p248 == v_u_19.Queen then
        v_u_247("The Queen", "Break her brood, then break her")
    elseif p248 == v_u_19.QueenBare then
        if p249 <= 0 then
            v_u_242 = v_u_242 + 1
            v_u_9.Announce("The queen is bare!", "Her last brood is gone. Break her")
        else
            local v261 = ("Hit her! At %d%% she calls more"):format(p249)
            v_u_242 = v_u_242 + 1
            v_u_9.Announce("The queen is bare!", v261)
        end
    elseif p248 == v_u_19.QueenWave then
        local v262 = ("She\'s sealed. Wave %d of %d: break the new sacs"):format(p249, p250)
        v_u_242 = v_u_242 + 1
        v_u_9.Announce("The queen calls her brood!", v262)
    elseif p248 == v_u_19.Bare then
        local v263 = "%s\'s armour is falling off. Kill it!"
        local v264 = v_u_55
        if v264 then
            v264 = v264:GetAttribute("Name")
        end
        if typeof(v264) ~= "string" or v264 == "" then
            v264 = v_u_8.Name
        end
        local v265 = v263:format(v264)
        v_u_242 = v_u_242 + 1
        v_u_9.Announce("The queen is broken!", v265)
    end
    v_u_68("sacs", v_u_213)
end
local v_u_267 = (-1 / 0)
local v_u_268 = nil
local function v_u_278() -- name: stepCue
    -- upvalues: (ref) v_u_267, (ref) v_u_52, (ref) v_u_268, (ref) v_u_53, (ref) v_u_54
    local v269 = os.clock() - v_u_267
    local v270 = workspace.CurrentCamera.ViewportSize.Y / 1080
    local v271 = v_u_52
    local v272 = UDim2.new
    local v273 = 40 * v270 + 0.5
    v271.Position = v272(0.5, 0, 0.5, (math.floor(v273)))
    if v269 > 0.95 then
        v_u_52.Visible = false
        if v_u_268 then
            v_u_268:Disconnect()
            v_u_268 = nil
        end
    else
        local v274 = (v269 - 0.7) / 0.25
        local v275 = math.clamp(v274, 0, 1)
        v_u_52.TextTransparency = v275
        if v_u_53 then
            v_u_53.Transparency = v275
        end
        if v_u_54 then
            local v276 = v_u_54
            local v277 = 1 - v269 / 0.12
            v276.Scale = math.max(0, v277) * 0.25 + 1
        end
    end
end
local function v_u_281(p279, p280) -- name: showCue
    -- upvalues: (ref) v_u_52, (ref) v_u_267, (ref) v_u_268, (copy) v_u_3, (copy) v_u_68, (copy) v_u_278
    if v_u_52.Text ~= p279 then
        v_u_52.Text = p279
    end
    v_u_52.TextColor3 = p280
    v_u_267 = os.clock()
    v_u_52.Visible = true
    if not v_u_268 then
        v_u_268 = v_u_3.RenderStepped:Connect(function()
            -- upvalues: (ref) v_u_68, (ref) v_u_278
            v_u_68("cue", v_u_278)
        end)
    end
end
local function v_u_283(p282, _) -- name: onHit
    -- upvalues: (copy) v_u_20, (copy) v_u_12, (copy) v_u_30, (copy) v_u_281, (copy) v_u_25, (copy) v_u_31, (copy) v_u_22, (copy) v_u_23
    if p282 == v_u_20.Armour then
        v_u_12.Flash(v_u_30)
        v_u_281("Armoured", v_u_25)
        return
    elseif p282 == v_u_20.Plate then
        v_u_12.Flash(v_u_31)
        return
    elseif p282 == v_u_20.Flesh then
        v_u_12.Flash(v_u_22)
        return
    elseif p282 == v_u_20.Face then
        v_u_12.Flash(v_u_22)
        v_u_281("Weak spot", v_u_22)
        return
    elseif p282 == v_u_20.PlateBroke then
        v_u_12.Flash(v_u_23)
        v_u_281("Plate broken!", v_u_23)
        return
    elseif p282 == v_u_20.QueenArmour then
        v_u_12.Flash(v_u_30)
        v_u_281("Break her brood first", v_u_25)
    elseif p282 == v_u_20.Guarded then
        v_u_12.Flash(v_u_30)
        v_u_281("Guarded", v_u_25)
    end
end
function v14.Init() -- name: Init
    -- upvalues: (copy) v_u_15, (ref) v_u_42, (copy) v_u_13, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (ref) v_u_46, (ref) v_u_47, (ref) v_u_48, (ref) v_u_50, (ref) v_u_49, (ref) v_u_51, (ref) v_u_52, (ref) v_u_53, (ref) v_u_54, (copy) v_u_18, (copy) v_u_68, (copy) v_u_266, (copy) v_u_7, (copy) v_u_283, (copy) v_u_239
    task.spawn(function()
        -- upvalues: (ref) v_u_15, (ref) v_u_42, (ref) v_u_13, (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (ref) v_u_46, (ref) v_u_47, (ref) v_u_48, (ref) v_u_50, (ref) v_u_49, (ref) v_u_51, (ref) v_u_52, (ref) v_u_53, (ref) v_u_54, (ref) v_u_18, (ref) v_u_68, (ref) v_u_266, (ref) v_u_7, (ref) v_u_283, (ref) v_u_239
        local v284 = v_u_15:WaitForChild("PlayerGui"):WaitForChild("BossHud", 30)
        if v284 then
            v_u_42 = v284
            v284.Enabled = false
            v_u_13.Apply(v284)
            local v285 = v284:WaitForChild("Boss")
            v_u_43 = v285
            local v286 = v285:WaitForChild("Title")
            v_u_44 = v286:WaitForChild("Name")
            v_u_45 = v286:WaitForChild("Enraged")
            v_u_46 = v286:WaitForChild("Shield")
            v_u_47 = v_u_46:WaitForChild("Label")
            v_u_48 = v_u_46:WaitForChild("Icon")
            local v287 = v285:WaitForChild("Bar")
            v_u_50 = v287:WaitForChild("Track")
            v_u_49 = v287:WaitForChild("Health")
            v_u_51 = v285:WaitForChild("Sacs")
            v_u_52 = v284:WaitForChild("Cue")
            v_u_53 = v_u_52:FindFirstChildOfClass("UIStroke")
            v_u_54 = v_u_52:FindFirstChildOfClass("UIScale")
            v_u_18.OnClientEvent:Connect(function(p288, p289, p290)
                -- upvalues: (ref) v_u_68, (ref) v_u_266
                v_u_68("announce", v_u_266, p288, p289, p290)
            end)
            v_u_7.Hit.OnClientEvent:Connect(function(p291, p292)
                -- upvalues: (ref) v_u_68, (ref) v_u_283
                v_u_68("hit", v_u_283, p291, p292)
            end)
            while true do
                v_u_68("step", v_u_239)
                task.wait(0.1)
            end
        else
            warn("[BossHud] PlayerGui.BossHud missing (StarterGui.BossHud: MapBuild/BossHudBuild.luau)")
            return
        end
    end)
end
return v14
