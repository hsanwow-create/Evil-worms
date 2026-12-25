local v_u_1 = {
    ["List"] = {
        {
            ["Id"] = "Wire",
            ["Name"] = "Barbed Wire",
            ["Blurb"] = "Hurts and slows worms crawling through",
            ["Cost"] = 10,
            ["Kind"] = "Wire",
            ["Model"] = "BarbedWire",
            ["Size"] = Vector3.new(10, 2.8, 2.6),
            ["Health"] = 25,
            ["Max"] = 6,
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(150, 140, 130)
        },
        {
            ["Id"] = "Tar",
            ["Name"] = "Tar Patch",
            ["Blurb"] = "Worms crawling into it get stuck",
            ["Cost"] = 15,
            ["Kind"] = "Tar",
            ["Model"] = "TarPatch",
            ["Size"] = Vector3.new(12, 0.4, 12),
            ["Health"] = 45,
            ["Max"] = 4,
            ["Slow"] = 0.2,
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(30, 24, 20)
        },
        {
            ["Id"] = "Barricade",
            ["Name"] = "Barricade",
            ["Blurb"] = "A wooden wall: blocks worms until they chew through",
            ["Cost"] = 25,
            ["Kind"] = "Wall",
            ["Model"] = "WoodBarricade",
            ["Size"] = Vector3.new(10, 4.55, 2.44),
            ["Health"] = 700,
            ["Max"] = 6,
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(176, 156, 112)
        },
        {
            ["Id"] = "Scarecrow",
            ["Name"] = "Scarecrow",
            ["Blurb"] = "Worms nearby go after it instead of you",
            ["Cost"] = 40,
            ["Kind"] = "Decoy",
            ["Model"] = "Scarecrow",
            ["Size"] = Vector3.new(5.4, 6.5, 1.7),
            ["Health"] = 450,
            ["Max"] = 2,
            ["Radius"] = 35,
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(200, 170, 90)
        },
        {
            ["Id"] = "Turret",
            ["Name"] = "Auto-Turret",
            ["Blurb"] = "Shoots nearby worms until its ammo runs out",
            ["Cost"] = 60,
            ["Kind"] = "Turret",
            ["Model"] = "AutoTurret",
            ["Size"] = Vector3.new(3, 3.8, 3),
            ["Health"] = 300,
            ["Max"] = 3,
            ["Ammo"] = 120,
            ["Range"] = 45,
            ["FireRate"] = 6,
            ["Damage"] = 26,
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(90, 96, 88)
        }
    },
    ["ById"] = {}
}
for _, v2 in v_u_1.List do
    v_u_1.ById[v2.Id] = v2
end
v_u_1.KillPoints = 2
v_u_1.AssistPoints = 1
v_u_1.PlaceRange = 26
v_u_1.MaxSlope = 0.55
v_u_1.ChewDps = 1.5
v_u_1.ChewMax = 12
v_u_1.WireDps = 160
v_u_1.WireSlow = 0.15
v_u_1.MaxRise = 14
local v_u_3 = RaycastParams.new()
v_u_3.FilterType = Enum.RaycastFilterType.Include
function v_u_1.CanReach(p4, p5, p6, p7) -- name: CanReach
    -- upvalues: (copy) v_u_1, (copy) v_u_3
    local v8 = p6.Y - (p4.Position.Y - 3)
    if math.abs(v8) > v_u_1.MaxRise then
        return false
    end
    local v9
    if p5 then
        v9 = p5.Position
    else
        v9 = p4.Position + Vector3.new(0, 1.5, 0)
    end
    local v10 = p6 + Vector3.new(0, 2.5, 0)
    v_u_3.FilterDescendantsInstances = p7
    local v11 = workspace:Raycast(v9, v10 - v9, v_u_3)
    return v11 == nil and true or v11.Distance >= (v10 - v9).Magnitude - 1
end
local v_u_12 = RaycastParams.new()
v_u_12.FilterType = Enum.RaycastFilterType.Include
function v_u_1.Conform(p13, p14) -- name: Conform
    -- upvalues: (copy) v_u_12
    v_u_12.FilterDescendantsInstances = p14
    for _, v15 in p13:GetDescendants() do
        local v16 = v15:GetAttribute("Lift")
        if not v15:IsA("BasePart") or typeof(v16) ~= "number" then
            continue
        end
        local v17 = v15.CFrame
        local v18 = workspace:Raycast(v17.Position + Vector3.new(0, 4, 0), Vector3.new(0, -10, 0), v_u_12)
        if not v18 then
            continue
        end
        local v19 = v18.Normal
        local v20 = v17.LookVector - v19 * v17.LookVector:Dot(v19)
        local v21
        if v20.Magnitude > 0.001 then
            v21 = v20.Unit
        else
            v21 = v19:Cross(Vector3.new(1, 0, 0)).Unit
        end
        local v22 = v18.Position + Vector3.new(0, v16, 0)
        v15.CFrame = CFrame.lookAt(v22, v22 + v21, v19)
    end
end
return v_u_1
