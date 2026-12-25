local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = require(v2:WaitForChild("Packages"):WaitForChild("Signal"))
local v_u_4 = require(script.Parent:WaitForChild("SettingsDefs"))
local v_u_5 = require(script.Parent:WaitForChild("SettingsPackets"))
local v_u_6 = {
    ["Changed"] = v3.new()
}
local v_u_7 = v1.LocalPlayer
local v_u_8 = {}
local v_u_9 = 0
local v_u_10 = {}
for _, v11 in v_u_4.List do
    v_u_8[v11.Id] = v11.Default
end
function v_u_6.Get(p12) -- name: Get
    -- upvalues: (copy) v_u_8, (copy) v_u_4
    return v_u_8[p12] or v_u_4.ById[p12] and v_u_4.ById[p12].Default or 0
end
function v_u_6.Set(p_u_13, p14) -- name: Set
    -- upvalues: (copy) v_u_4, (copy) v_u_8, (copy) v_u_6, (ref) v_u_9, (copy) v_u_10, (copy) v_u_5
    if v_u_4.ById[p_u_13] == nil then
        return
    else
        local v15 = v_u_4.Clean(p_u_13, p14)
        if v_u_8[p_u_13] ~= v15 then
            v_u_8[p_u_13] = v15
            v_u_6.Changed:Fire(p_u_13, v15)
            v_u_9 = v_u_9 + 1
            local v_u_16 = v_u_9
            v_u_10[p_u_13] = v_u_16
            task.delay(0.4, function()
                -- upvalues: (ref) v_u_10, (copy) p_u_13, (copy) v_u_16, (ref) v_u_5, (ref) v_u_4, (ref) v_u_8
                if v_u_10[p_u_13] == v_u_16 then
                    v_u_10[p_u_13] = nil
                    v_u_5.Set:Fire(v_u_4.IndexOf[p_u_13], v_u_4.Encode(v_u_8[p_u_13]))
                end
            end)
        end
    end
end
function v_u_6.KeyGuides() -- name: KeyGuides
    -- upvalues: (copy) v_u_6
    return v_u_6.Get("Keys") >= 0.5
end
function v_u_6.HealthBars() -- name: HealthBars
    -- upvalues: (copy) v_u_6
    return v_u_6.Get("Bars") >= 0.5
end
function v_u_6.AimToggle() -- name: AimToggle
    -- upvalues: (copy) v_u_6
    return v_u_6.Get("AimToggle") >= 0.5
end
function v_u_6.FireToggle() -- name: FireToggle
    -- upvalues: (copy) v_u_6
    return v_u_6.Get("FireToggle") >= 0.5
end
function v_u_6.TouchLabels() -- name: TouchLabels
    -- upvalues: (copy) v_u_6
    return v_u_6.Get("TouchLabels") >= 0.5
end
function v_u_6.Flashes() -- name: Flashes
    -- upvalues: (copy) v_u_6
    return v_u_6.Get("Flashes") >= 0.5
end
function v_u_6.DetailLevel() -- name: DetailLevel
    -- upvalues: (copy) v_u_6
    local v17 = v_u_6.Get("Detail") + 0.5
    local v18 = math.floor(v17)
    if v18 <= 0 then
        return nil
    else
        return 5 - math.clamp(v18, 1, 4)
    end
end
function v_u_6.Reset() -- name: Reset
    -- upvalues: (copy) v_u_4, (copy) v_u_6
    for _, v19 in v_u_4.List do
        v_u_6.Set(v19.Id, v19.Default)
    end
end
local function v_u_23(p20) -- name: pull
    -- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_10, (copy) v_u_8, (copy) v_u_6
    local v21 = v_u_7:GetAttribute(v_u_4.Attribute(p20))
    if typeof(v21) == "number" and v_u_10[p20] == nil then
        local v22 = v_u_4.Clean(p20, v21)
        if v_u_8[p20] ~= v22 then
            v_u_8[p20] = v22
            v_u_6.Changed:Fire(p20, v22)
        end
    end
end
for _, v_u_24 in v_u_4.List do
    v_u_23(v_u_24.Id)
    v_u_7:GetAttributeChangedSignal(v_u_4.Attribute(v_u_24.Id)):Connect(function()
        -- upvalues: (copy) v_u_23, (copy) v_u_24
        v_u_23(v_u_24.Id)
    end)
end
return v_u_6
