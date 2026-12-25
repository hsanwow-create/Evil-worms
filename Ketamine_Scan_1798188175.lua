local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v_u_2:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared")
local v5 = require(v4:WaitForChild("CombatConfig"))
local v_u_6 = require(v4:WaitForChild("CombatPackets"))
local v_u_7 = Color3.new(1, 1, 1)
local v_u_8 = Color3.fromRGB(255, 127, 168)
local v_u_9 = Color3.fromRGB(200, 242, 90)
local v_u_10 = {
    [v5.Feats.WormKill] = {
        ["Text"] = "Worm squashed",
        ["Color"] = nil,
        ["Color"] = v_u_7
    },
    [v5.Feats.BallBreak] = {
        ["Text"] = "Ball broken!",
        ["Color"] = nil,
        ["Color"] = v_u_9
    },
    [v5.Feats.SnakeCut] = {
        ["Text"] = "Snake cut",
        ["Color"] = nil,
        ["Color"] = v_u_7
    },
    [v5.Feats.SnakeKill] = {
        ["Text"] = "Snake killed!",
        ["Color"] = nil,
        ["Color"] = v_u_8
    },
    [v5.Feats.SpitterKill] = {
        ["Text"] = "Spitter popped!",
        ["Color"] = nil,
        ["Color"] = v_u_9
    },
    [v5.Feats.BurrowerKill] = {
        ["Text"] = "Burrower slain!",
        ["Color"] = nil,
        ["Color"] = v_u_8
    },
    [v5.Feats.SpiderKill] = {
        ["Text"] = "Spider worm squished!",
        ["Color"] = nil,
        ["Color"] = v_u_9
    },
    [v5.Feats.GuardKill] = {
        ["Text"] = "Brood Guard slain!",
        ["Color"] = nil,
        ["Color"] = v_u_8
    },
    [v5.Feats.FlyerKill] = {
        ["Text"] = "Flyer swatted!",
        ["Color"] = nil,
        ["Color"] = v_u_9
    },
    [v5.Feats.ThickKill] = {
        ["Text"] = "Thick worm squashed",
        ["Color"] = nil,
        ["Color"] = v_u_7
    }
}
local v11 = {}
local v_u_12 = v1.LocalPlayer
local v_u_13 = {}
local v_u_14 = 1
local v_u_15 = {}
local v_u_16 = nil
local v_u_17 = nil
local v_u_18 = nil
local v_u_19 = {}
local v_u_20 = (-1 / 0)
local v_u_21 = (-1 / 0)
local v_u_22 = nil
local v_u_23 = (-1 / 0)
local v_u_24 = 0
local v_u_25 = Random.new()
local function v_u_34(p26, p27, p28) -- name: showNumber
    -- upvalues: (copy) v_u_13, (ref) v_u_14, (copy) v_u_25, (copy) v_u_8, (copy) v_u_7
    local v29 = v_u_13[v_u_14]
    v_u_14 = v_u_14 % #v_u_13 + 1
    v29.Born = os.clock()
    local v30 = v_u_25:NextNumber(-0.5, 0.5)
    local v31 = v_u_25
    v29.From = p26 + Vector3.new(v30, 0.6, v31:NextNumber(-0.5, 0.5))
    v29.Killed = p28
    v29.Label.Text = tostring(p27)
    local v32 = v29.Label
    local v33
    if p28 then
        v33 = v_u_8
    else
        v33 = v_u_7
    end
    v32.TextColor3 = v33
    v29.Gui.StudsOffsetWorldSpace = v29.From
    v29.Gui.Enabled = true
end
local function v_u_45(p35, p36) -- name: stepNumbers
    -- upvalues: (copy) v_u_13
    for _, v37 in v_u_13 do
        if not v37.Gui.Enabled then
            continue
        end
        local v38 = (p35 - v37.Born) / 0.75
        if v38 >= 1 then
            v37.Gui.Enabled = false
        else
            local v39 = v38 >= 0.15 and 1 or 1.6 - v38 / 0.15 * 0.6
            v37.Scale.Scale = v39 * (v37.Killed and 1.35 or 1) * p36
            local v40 = v37.Gui
            local v41 = v37.From
            local v42 = (1 - (1 - v38) ^ 2) * 2.2
            v40.StudsOffsetWorldSpace = v41 + Vector3.new(0, v42, 0)
            local v43 = (v38 - 0.66) / 0.34
            local v44 = math.clamp(v43, 0, 1)
            v37.Label.TextTransparency = v44
            v37.Stroke.Transparency = v44
        end
    end
end
local function v_u_68(p46, p47) -- name: stepMarker
    -- upvalues: (ref) v_u_21, (ref) v_u_20, (ref) v_u_18, (copy) v_u_19, (copy) v_u_8, (ref) v_u_22, (copy) v_u_7
    local v48 = p46 - v_u_21
    local v49 = p46 - v_u_20
    local v50 = v48 < 0.32
    local v51
    if v50 then
        v51 = v48 / 0.32
    else
        v51 = v49 / 0.12
    end
    if v51 >= 1 then
        v_u_18.Visible = false
    else
        v_u_18.Visible = true
        local v52 = (11 + (v50 and 4 or 2) * (1 - v51)) * p47
        local v53 = (v50 and 11 or 8) * p47 + 0.5
        local v54 = math.floor(v53)
        local v55 = math.max(5, v54)
        local v56 = (v50 and 3 or 2) * p47 + 0.5
        local v57 = math.floor(v56)
        local v58 = math.max(2, v57)
        for _, v59 in v_u_19 do
            local v60 = (v59.Name == "TL" or v59.Name == "BL") and -1 or 1
            local v61 = (v59.Name == "TL" or v59.Name == "TR") and -1 or 1
            v59.Size = UDim2.fromOffset(v58, v55)
            local v62 = UDim2.new
            local v63 = v60 * v52 + 0.5
            local v64 = math.floor(v63)
            local v65 = v61 * v52 + 0.5
            v59.Position = v62(0.5, v64, 0.5, (math.floor(v65)))
            local v66
            if v50 then
                v66 = v_u_8
            else
                v66 = v_u_22 or v_u_7
            end
            v59.BackgroundColor3 = v66
            local v67 = (v51 - 0.5) * 2
            v59.BackgroundTransparency = math.clamp(v67, 0, 1)
        end
    end
end
local function v_u_73(p69) -- name: render
    -- upvalues: (copy) v_u_10, (copy) v_u_9
    local v70 = v_u_10[p69.Kind]
    local v71 = v70.Color:ToHex()
    local v72 = string.format("<font color=\"#%s\">%s</font>", v71, v70.Text)
    if p69.Count > 1 then
        v72 = v72 .. string.format(" <font color=\"#%s\">x%d</font>", v_u_9:ToHex(), p69.Count)
    end
    p69.Label.Text = v72
end
local function v_u_81(p74, p75) -- name: showFeat
    -- upvalues: (copy) v_u_10, (copy) v_u_15, (copy) v_u_73, (ref) v_u_16, (ref) v_u_24, (ref) v_u_17
    if v_u_10[p74] == nil then
        return
    else
        local v76 = os.clock()
        local v77 = v_u_15[#v_u_15]
        if v77 and (v77.Kind == p74 and v76 - v77.Born < 1.5) then
            v77.Count = v77.Count + p75
            v77.Born = v76
            v77.Pop = v76
            v_u_73(v77)
        else
            if #v_u_15 >= 4 then
                table.remove(v_u_15, 1).Label:Destroy()
            end
            local v78 = v_u_16:Clone()
            v_u_24 = v_u_24 + 1
            v78.LayoutOrder = v_u_24
            v78.Parent = v_u_17
            local v79 = {
                ["Label"] = v78,
                ["Stroke"] = v78:FindFirstChildOfClass("UIStroke"),
                ["Scale"] = v78:FindFirstChildOfClass("UIScale"),
                ["Kind"] = p74,
                ["Count"] = p75,
                ["Born"] = v76,
                ["Pop"] = v76
            }
            v_u_73(v79)
            local v80 = v_u_15
            table.insert(v80, v79)
        end
    end
end
local function v_u_96(p82, p83) -- name: stepFeed
    -- upvalues: (ref) v_u_17, (copy) v_u_15
    local v84 = v_u_17
    local v85 = UDim2.new
    local v86 = p83 * 26 + 0.5
    local v87 = math.floor(v86)
    local v88 = p83 * 22 + 0.5
    v84.Position = v85(0.5, v87, 0.5, (math.floor(v88)))
    for v89 = #v_u_15, 1, -1 do
        local v90 = v_u_15[v89]
        local v91 = p82 - v90.Born
        if v91 > 2.1 then
            v90.Label:Destroy()
            table.remove(v_u_15, v89)
        else
            local v92 = 1 - (p82 - v90.Pop) / 0.15
            local v93 = math.max(0, v92)
            v90.Scale.Scale = p83 * (v93 * 0.25 + 1)
            local v94 = (v91 - 1.8) / 0.3
            local v95 = math.clamp(v94, 0, 1)
            v90.Label.TextTransparency = v95
            v90.Stroke.Transparency = v95
        end
    end
end
function v11.Flash(p97) -- name: Flash
    -- upvalues: (ref) v_u_20, (ref) v_u_22, (ref) v_u_23
    v_u_20 = os.clock()
    v_u_22 = p97
    v_u_23 = v_u_20
end
function v11.Init() -- name: Init
    -- upvalues: (copy) v_u_12, (ref) v_u_18, (copy) v_u_19, (ref) v_u_17, (copy) v_u_2, (ref) v_u_16, (copy) v_u_13, (copy) v_u_6, (ref) v_u_20, (ref) v_u_23, (ref) v_u_22, (ref) v_u_21, (copy) v_u_34, (copy) v_u_81, (copy) v_u_3, (copy) v_u_45, (copy) v_u_68, (copy) v_u_96
    local v98 = v_u_12:WaitForChild("PlayerGui")
    local v99 = v98:WaitForChild("CrosshairGui")
    v_u_18 = v99:WaitForChild("Crosshair"):WaitForChild("HitMarker")
    for _, v100 in v_u_18:GetChildren() do
        if not v100:IsA("Frame") then
            continue
        end
        local v101 = v_u_19
        table.insert(v101, v100)
    end
    v_u_17 = v99:WaitForChild("Feed")
    local v102 = v_u_2:WaitForChild("Assets"):WaitForChild("UI")
    v_u_16 = v102:WaitForChild("FeedEntry")
    local v103 = Instance.new("Part")
    v103.Name = "DamageNumberAnchor"
    v103.Anchored = true
    v103.CanCollide = false
    v103.CanQuery = false
    v103.CanTouch = false
    v103.Transparency = 1
    v103.Size = Vector3.new(0.1, 0.1, 0.1)
    v103.CFrame = CFrame.identity
    v103.Parent = workspace.CurrentCamera
    local v104 = v102:WaitForChild("DamageNumber")
    for _ = 1, 24 do
        local v105 = v104:Clone()
        v105.Adornee = v103
        v105.Enabled = false
        v105.Parent = v98
        local v106 = v105:WaitForChild("Label")
        local v107 = v_u_13
        local v108 = {
            ["Gui"] = nil,
            ["Label"] = nil,
            ["Stroke"] = nil,
            ["Scale"] = nil,
            ["Born"] = 0,
            ["From"] = Vector3.new(0, 0, 0),
            ["Killed"] = false,
            ["Gui"] = v105,
            ["Label"] = v106,
            ["Stroke"] = v106:FindFirstChildOfClass("UIStroke"),
            ["Scale"] = v106:FindFirstChildOfClass("UIScale")
        }
        table.insert(v107, v108)
    end
    v_u_6.HitConfirm.OnClientEvent:Connect(function(p109, p110, p111)
        -- upvalues: (ref) v_u_20, (ref) v_u_23, (ref) v_u_22, (ref) v_u_21, (ref) v_u_34
        local v112 = os.clock()
        v_u_20 = v112
        if v112 - v_u_23 > 0.1 then
            v_u_22 = nil
        end
        if p111 then
            v_u_21 = v112
        end
        if p110 > 0 then
            v_u_34(p109, p110, p111)
        end
    end)
    v_u_6.Feat.OnClientEvent:Connect(function(p113, p114)
        -- upvalues: (ref) v_u_81
        v_u_81(p113, p114)
    end)
    v_u_3.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_45, (ref) v_u_68, (ref) v_u_96
        local v115 = os.clock()
        local v116 = workspace.CurrentCamera.ViewportSize.Y / 1080
        v_u_45(v115, v116)
        v_u_68(v115, v116)
        v_u_96(v115, v116)
    end)
end
return v11
