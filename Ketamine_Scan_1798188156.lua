local v_u_39 = {
    ["Fill"] = Color3.fromHex("FFC7DB"),
    ["Outline"] = Color3.fromHex("5C0B29"),
    ["Text"] = function(p_u_1) -- name: Text
        -- upvalues: (copy) v_u_39
        if p_u_1 and (p_u_1:IsA("TextLabel") and not p_u_1:FindFirstChild("WormPriceStroke")) then
            p_u_1.TextColor3 = v_u_39.Fill
            local v_u_2 = Instance.new("UIStroke")
            v_u_2.Name = "WormPriceStroke"
            v_u_2.Color = v_u_39.Outline
            v_u_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
            v_u_2.LineJoinMode = Enum.LineJoinMode.Round
            v_u_2.Parent = p_u_1
            local function v11() -- name: size
                -- upvalues: (copy) p_u_1, (copy) v_u_2
                local v3 = p_u_1.TextBounds.Y
                local v4 = v_u_2
                if v3 <= 0 then
                    v3 = p_u_1.AbsoluteSize.Y
                end
                local v5 = workspace.CurrentCamera.ViewportSize
                local v6 = v5.X
                local v7 = v5.Y
                local v8 = math.min(v6, v7) / 1080
                local v9 = v3 * 0.075
                local v10 = math.max(v8, 0.5) * 3.5
                v4.Thickness = math.clamp(v9, 1, v10)
            end
            local v12 = p_u_1.TextBounds.Y
            if v12 <= 0 then
                v12 = p_u_1.AbsoluteSize.Y
            end
            local v13 = workspace.CurrentCamera.ViewportSize
            local v14 = v13.X
            local v15 = v13.Y
            local v16 = math.min(v14, v15) / 1080
            local v17 = v12 * 0.075
            local v18 = math.max(v16, 0.5) * 3.5
            v_u_2.Thickness = math.clamp(v17, 1, v18)
            p_u_1:GetPropertyChangedSignal("AbsoluteSize"):Connect(v11)
        end
    end,
    ["Icon"] = function(p_u_19) -- name: Icon
        -- upvalues: (copy) v_u_39
        if p_u_19 and (p_u_19:IsA("ImageLabel") and not p_u_19:FindFirstChild("Fill")) then
            p_u_19.ImageColor3 = v_u_39.Outline
            local v_u_20 = Instance.new("ImageLabel")
            v_u_20.Name = "Fill"
            v_u_20.BackgroundTransparency = 1
            v_u_20.Image = p_u_19.Image
            v_u_20.ScaleType = p_u_19.ScaleType
            v_u_20.AnchorPoint = Vector2.new(0.5, 0.5)
            v_u_20.Position = UDim2.fromScale(0.5, 0.5)
            v_u_20.ZIndex = p_u_19.ZIndex
            v_u_20.ImageColor3 = v_u_39.Fill
            v_u_20.Parent = p_u_19
            local v21 = p_u_19.AbsoluteSize.Y * 0.7
            local v22 = workspace.CurrentCamera.ViewportSize
            local v23 = v22.X
            local v24 = v22.Y
            local v25 = math.min(v23, v24) / 1080
            local v26 = v21 * 0.075
            local v27 = math.max(v25, 0.5) * 3.5
            local v28 = math.clamp(v26, 1, v27)
            v_u_20.Size = UDim2.new(1, v28 * -2, 1, v28 * -2)
            p_u_19:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: size
                -- upvalues: (copy) p_u_19, (copy) v_u_20
                local v29 = p_u_19.AbsoluteSize.Y * 0.7
                local v30 = workspace.CurrentCamera.ViewportSize
                local v31 = v30.X
                local v32 = v30.Y
                local v33 = math.min(v31, v32) / 1080
                local v34 = v29 * 0.075
                local v35 = math.max(v33, 0.5) * 3.5
                local v36 = math.clamp(v34, 1, v35)
                v_u_20.Size = UDim2.new(1, v36 * -2, 1, v36 * -2)
            end)
            p_u_19:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
                -- upvalues: (copy) v_u_20, (copy) p_u_19
                v_u_20.ImageTransparency = p_u_19.ImageTransparency
            end)
            v_u_20.ImageTransparency = p_u_19.ImageTransparency
        end
    end,
    ["Row"] = function(p37, p38) -- name: Row
        -- upvalues: (copy) v_u_39
        if p37 then
            v_u_39.Icon(p37:FindFirstChild("WormIcon"))
            v_u_39.Text(p37:FindFirstChild(p38 or "Label"))
        end
    end
}
return v_u_39
