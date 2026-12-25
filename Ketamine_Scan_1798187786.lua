local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("UserInputService")
local v3 = v1:WaitForChild("Services")
local v_u_4 = require(v3:WaitForChild("ShopService"):WaitForChild("CodePackets"))
local v_u_5 = require(v3:WaitForChild("WrapService"):WaitForChild("WrapCatalog"))
local v_u_6 = require(script.Parent:WaitForChild("Notify"))
local v_u_7 = require(script.Parent:WaitForChild("SafeArea"))
local v_u_8 = {}
local v_u_9 = nil
local v_u_10 = nil
local v_u_11 = nil
local v_u_12 = nil
local v_u_13 = nil
local v_u_14 = 0
function v_u_8.RowHeight(p15) -- name: RowHeight
    local v16 = p15 * 118 / 1443
    return math.max(v16, 62)
end
function v_u_8.Layout(p17) -- name: Layout
    -- upvalues: (ref) v_u_11, (copy) v_u_8, (ref) v_u_13, (ref) v_u_12
    local v18 = v_u_11
    if v18 ~= nil then
        local v19 = v_u_8.RowHeight(p17)
        local v20 = v19 * 78 / 118
        local v21 = (v19 - v20) / 2
        local v22 = p17 * 300 / 1443
        local v23 = math.max(v22, 140)
        local v24 = v18:FindFirstChild("Field")
        local v25 = v18:FindFirstChild("Shadow")
        v24.Position = UDim2.fromOffset(v21, v21)
        v24.Size = UDim2.fromOffset(p17 - v23 - v21 * 3, v20)
        v_u_13.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_13.Position = UDim2.fromOffset(p17 - v21 - v23 / 2, v19 / 2)
        v_u_13.Size = UDim2.fromOffset(v23, v20)
        v25.AnchorPoint = Vector2.new(0.5, 0.5)
        v25.Position = v_u_13.Position + UDim2.fromOffset(0, v20 * 6 / 78)
        v25.Size = v_u_13.Size
        v_u_12.TextSize = v20 * 0.5
        v_u_12.Position = UDim2.fromOffset(v21, 0)
        v_u_12.Size = UDim2.new(1, -2 * v21, 1, 0)
    end
end
local function v_u_26() -- name: submit
    -- upvalues: (ref) v_u_12, (ref) v_u_9, (ref) v_u_13, (ref) v_u_14, (copy) v_u_4
    if v_u_12.Text:gsub("%s", "") == "" then
        v_u_9.shake(v_u_13)
        v_u_9.play("Menu.Deny", "UI.LowAmmo")
        return
    elseif os.clock() - v_u_14 >= 6 then
        v_u_14 = os.clock()
        v_u_9.play("Menu.Click", "UI.Switch")
        v_u_4.Redeem:Fire(v_u_12.Text:sub(1, 100))
    end
end
local v_u_27 = {
    [v_u_4.Codes.Unknown] = "That code doesn\'t exist",
    [v_u_4.Codes.Used] = "You already used that code",
    [v_u_4.Codes.Expired] = "That code has expired",
    [v_u_4.Codes.TooFast] = "Too many tries, wait a few seconds",
    [v_u_4.Codes.NotReady] = "Codes aren\'t ready yet, try again in a moment"
}
local function v_u_34(p28, p29, p30, p31, p32) -- name: onResult
    -- upvalues: (ref) v_u_14, (copy) v_u_4, (copy) v_u_6, (copy) v_u_27, (ref) v_u_9, (ref) v_u_13, (ref) v_u_12, (copy) v_u_5
    v_u_14 = 0
    if p28 == v_u_4.Codes.Redeemed then
        v_u_12.Text = ""
        v_u_9.play("Menu.Buy", "UI.ReloadDone")
        if v_u_9.isOpen() then
            v_u_9.pop(v_u_13, 1.1)
            v_u_9.burst(v_u_13)
        end
        if p29 > 0 then
            v_u_6.Show("{pink:+" .. v_u_9.commas(p29) .. "} worms")
        end
        if p30 > 0 then
            v_u_6.Show("{gold:+" .. p30 .. "} " .. (p30 == 1 and "ticket" or "tickets"))
        end
        local v33 = v_u_5.ByIndex[p31]
        if v33 then
            v_u_6.Show("You received the " .. v_u_6.Item(v33.Name, v33.Rarity) .. " wrap")
        elseif p32 > 0 then
            v_u_6.Show("You own every wrap it could give: {pink:+" .. v_u_9.commas(p32) .. "} worms")
        end
    else
        v_u_6.Error(v_u_27[p28] or "That code didn\'t work")
        if v_u_9.isOpen() then
            v_u_9.shake(v_u_13)
            v_u_9.play("Menu.Deny", "UI.LowAmmo")
        end
        return
    end
end
local function v_u_38() -- name: clearKeyboard
    -- upvalues: (copy) v_u_7, (ref) v_u_10, (ref) v_u_12, (copy) v_u_2
    local v35 = v_u_7.Home(v_u_10)
    local v36
    if v_u_12:IsFocused() and v_u_2.OnScreenKeyboardVisible then
        local v37 = v_u_12.AbsolutePosition.Y + v_u_12.AbsoluteSize.Y - v_u_10.Position.Y.Offset + v35.Y.Offset + 12 - v_u_2.OnScreenKeyboardPosition.Y
        v36 = math.max(0, v37)
    else
        v36 = 0
    end
    v_u_10.Position = v35 - UDim2.fromOffset(0, v36)
end
function v_u_8.Init(p39, p40) -- name: Init
    -- upvalues: (ref) v_u_9, (ref) v_u_10, (ref) v_u_12, (ref) v_u_13, (ref) v_u_11, (copy) v_u_26, (copy) v_u_38, (copy) v_u_2, (copy) v_u_4, (copy) v_u_34
    v_u_9 = p40
    v_u_10 = p39
    local v41 = v_u_10:WaitForChild("Body"):WaitForChild("Codes")
    v_u_12 = v41:WaitForChild("Field"):WaitForChild("Box")
    v_u_13 = v41:WaitForChild("Redeem")
    v_u_11 = v41
    v_u_9.hookButton(v_u_13)
    v_u_13.Activated:Connect(v_u_26)
    v_u_12.FocusLost:Connect(function(p42)
        -- upvalues: (ref) v_u_38, (ref) v_u_26
        v_u_38()
        if p42 then
            v_u_26()
        end
    end)
    v_u_12.Focused:Connect(v_u_38)
    for _, v43 in { "OnScreenKeyboardVisible", "OnScreenKeyboardPosition" } do
        v_u_2:GetPropertyChangedSignal(v43):Connect(v_u_38)
    end
    v_u_12:GetPropertyChangedSignal("Text"):Connect(function()
        -- upvalues: (ref) v_u_12, (ref) v_u_4
        if #v_u_12.Text > v_u_4.MaxLength + 10 then
            v_u_12.Text = v_u_12.Text:sub(1, v_u_4.MaxLength + 10)
        end
    end)
    v_u_4.Result.OnClientEvent:Connect(v_u_34)
end
function v_u_8.OnClose() -- name: OnClose
    -- upvalues: (ref) v_u_12, (ref) v_u_10, (copy) v_u_7
    v_u_12:ReleaseFocus()
    v_u_10.Position = v_u_7.Home(v_u_10)
end
return v_u_8
