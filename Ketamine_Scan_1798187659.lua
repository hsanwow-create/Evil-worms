local script = game:GetService("Players")["1_jek2"]
local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = v_u_1:WaitForChild("Services")
local v3 = require(v_u_2:WaitForChild("ViewmodelService"):WaitForChild("ViewmodelController"))
local v4 = require(v_u_2:WaitForChild("ViewmodelService"):WaitForChild("ShoulderCamera"))
local v5 = require(v_u_2:WaitForChild("ViewmodelService"):WaitForChild("BodyPose"))
local v6 = require(v_u_2:WaitForChild("ToolService"):WaitForChild("ToolController"))
local v7 = require(v_u_2:WaitForChild("CombatService"):WaitForChild("CombatController"))
local v8 = require(v_u_2:WaitForChild("CombatService"):WaitForChild("HealthBars"))
local v9 = require(v_u_2:WaitForChild("CombatService"):WaitForChild("RocketController"))
local v10 = require(v_u_2:WaitForChild("CombatService"):WaitForChild("GrenadeController"))
local v11 = require(v_u_2:WaitForChild("CombatService"):WaitForChild("ArsenalController"))
local v12 = require(v_u_2:WaitForChild("UIService"):WaitForChild("UIController"))
local v13 = require(v_u_2:WaitForChild("UIService"):WaitForChild("HitFeedback"))
local v14 = require(v_u_2:WaitForChild("UIService"):WaitForChild("WeaponsMenu"))
local v15 = require(v_u_2:WaitForChild("UIService"):WaitForChild("JoinMenu"))
local v16 = require(v_u_2:WaitForChild("UIService"):WaitForChild("HealthHud"))
local v17 = require(v_u_2:WaitForChild("AdminService"):WaitForChild("AdminController"))
local v18 = require(v_u_2:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v19 = require(v_u_2:WaitForChild("WormBallService"):WaitForChild("CaughtController"))
local v20 = require(v_u_2:WaitForChild("WormSnakeService"):WaitForChild("SqueezeController"))
local v21 = require(v_u_2:WaitForChild("WormCopterService"):WaitForChild("CopterController"))
local v22 = require(v_u_2:WaitForChild("UIService"):WaitForChild("RoundHud"))
local v23 = require(v_u_2:WaitForChild("SpitterService"):WaitForChild("SpitterController"))
local v24 = require(v_u_2:WaitForChild("SpiderService"):WaitForChild("SpiderController"))
local v25 = require(v_u_2:WaitForChild("FlyerService"):WaitForChild("FlyerController"))
local v26 = require(v_u_2:WaitForChild("BurrowerService"):WaitForChild("BurrowerController"))
local v27 = require(v_u_2:WaitForChild("BuildService"):WaitForChild("BuildController"))
local v28 = require(v_u_2:WaitForChild("SettingsService"):WaitForChild("SettingsController"))
local v29 = require(v_u_2:WaitForChild("CombatService"):WaitForChild("AimAssist"))
local v30 = require(v_u_2:WaitForChild("UIService"):WaitForChild("SettingsMenu"))
local v31 = require(v_u_2:WaitForChild("UIService"):WaitForChild("LeaveMenu"))
local v32 = require(v_u_2:WaitForChild("UIService"):WaitForChild("ShopMenu"))
local v33 = require(v_u_2:WaitForChild("UIService"):WaitForChild("WrapsMenu"))
local v34 = require(v_u_2:WaitForChild("UIService"):WaitForChild("DailyMenu"))
local v35 = require(v_u_2:WaitForChild("UIService"):WaitForChild("MissionsMenu"))
local v36 = require(v_u_2:WaitForChild("UIService"):WaitForChild("MailMenu"))
local v37 = require(v_u_2:WaitForChild("WrapService"):WaitForChild("WrapScroller"))
local v38 = require(v_u_2:WaitForChild("AudioService"):WaitForChild("MusicController"))
local v39 = require(v_u_2:WaitForChild("MenuService"):WaitForChild("MapFx"))
local v40 = require(v_u_2:WaitForChild("MenuService"):WaitForChild("BorderFx"))
local v41 = require(v_u_2:WaitForChild("UIService"):WaitForChild("SafeArea"))
local v42 = require(v_u_2:WaitForChild("UIService"):WaitForChild("DeployGuide"))
local v43 = require(v_u_2:WaitForChild("UIService"):WaitForChild("Notify"))
local v44 = require(v_u_2:WaitForChild("UIService"):WaitForChild("PurchaseFx"))
local function v49(p_u_45) -- name: benchModule
    -- upvalues: (copy) v_u_2
    local function v46()
        -- upvalues: (ref) v_u_2, (copy) p_u_45
        return require(v_u_2:WaitForChild("BenchService"):WaitForChild(p_u_45))
    end
    local v47, v48 = pcall(v46)
    return (not v47 or type(v48) ~= "table") and {
        ["Init"] = function() -- name: Init end
    } or v48
end
local v50 = v49("BenchClient")
local v51 = v49("BenchController")
local v52 = game:GetService("StarterGui")
local v53 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local v_u_54 = {}
for _, v55 in v52:GetChildren() do
    if not v55:IsA("ScreenGui") then
        continue
    end
    local v56 = v53:FindFirstChild(v55.Name) or v55:Clone()
    v56.ResetOnSpawn = false
    v56.Parent = v53
    v_u_54[v55.Name] = v56
end
v53.ChildAdded:Connect(function(p57)
    -- upvalues: (copy) v_u_54
    if p57:IsA("ScreenGui") and (v_u_54[p57.Name] and v_u_54[p57.Name] ~= p57) then
        task.defer(p57.Destroy, p57)
    end
end)
local function v60(p58) -- name: noSwim
    local v59 = p58:WaitForChild("Humanoid", 10)
    if v59 then
        v59:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
    end
end
local v61 = game:GetService("Players").LocalPlayer
v61.CharacterAdded:Connect(v60)
if v61.Character then
    task.spawn(v60, v61.Character)
end
v41.Init()
task.spawn(function()
    local v62 = game:GetService("StarterGui")
    for _ = 1, 50 do
        local v63 = v62.SetCore
        if pcall(v63, v62, "ResetButtonCallback", false) then
            return
        end
        task.wait(0.2)
    end
end)
v18.Preload()
local v_u_64 = 10
local v_u_65 = coroutine.running()
local function v73(p_u_66, p_u_67, ...) -- name: init
    -- upvalues: (ref) v_u_64, (copy) v_u_65
    local v_u_68 = false
    task.spawn(function(...)
        -- upvalues: (copy) p_u_67, (ref) v_u_68, (copy) p_u_66
        local v69 = p_u_67
        local v70, v71 = pcall(v69, ...)
        v_u_68 = true
        if not v70 then
            warn("[GameClient] " .. p_u_66 .. ".Init failed: " .. tostring(v71))
        end
    end, ...)
    local v72 = os.clock() + v_u_64
    while not v_u_68 and os.clock() < v72 do
        task.wait()
    end
    if not v_u_68 then
        warn("[GameClient] " .. p_u_66 .. ".Init is still waiting after " .. v_u_64 .. " s; going on without it")
        if coroutine.running() == v_u_65 then
            v_u_64 = 1
        end
    end
end
v73("Notify", v43.Init)
v73("PurchaseFx", v44.Init)
v73("CombatController", v7.Init)
v73("RocketController", v9.Init, v7)
v73("GrenadeController", v10.Init, v7)
v73("ArsenalController", v11.Init)
v73("UIController", v12.Init, v6, v7)
v73("HealthHud", v16.Init)
v73("HitFeedback", v13.Init)
v73("WeaponsMenu", v14.Init, v12)
v73("SettingsController", v28.Init)
v73("AimAssist", v29.Init)
v73("MusicController", v38.Init)
v73("MapFx", v39.Init)
v73("BorderFx", v40.Init)
task.spawn(v73, "SpawnBubble", function()
    -- upvalues: (copy) v_u_2
    require(v_u_2:WaitForChild("MenuService"):WaitForChild("SpawnBubble")).Init()
end)
v73("SettingsMenu", v30.Init, v12)
v73("LeaveMenu", v31.Init, v12, v30)
v73("ShopMenu", v32.Init, v12)
v73("WrapsMenu", v33.Init, v12)
task.spawn(v73, "VipChat", function()
    -- upvalues: (copy) v_u_2
    require(v_u_2:WaitForChild("UIService"):WaitForChild("VipChat")).Init()
end)
v73("WrapScroller", v37.Init)
v73("DailyMenu", v34.Init, v12)
v73("MissionsMenu", v35.Init, v12)
v73("MailMenu", v36.Init, v12)
v73("JoinMenu", v15.Init, v14, v30, v32, v33, v34, v35, v36)
v73("DeployGuide", v42.Init, v15)
v73("BenchClient", v50.Init)
v73("BenchController", v51.Init, v12)
v73("ToolController", v6.Init, v3)
v73("ShoulderCamera", v4.Init)
v73("BodyPose", v5.Init, v6)
v73("HealthBars", v8.Init, v7)
v73("CaughtController", v19.Init, v6)
v73("SqueezeController", v20.Init, v6)
v73("CopterController", v21.Init)
v73("SpitterController", v23.Init)
v73("SpiderController", v24.Init)
v73("FlyerController", v25.Init)
v73("BurrowerController", v26.Init)
task.spawn(v73, "BossController", function()
    -- upvalues: (copy) v_u_2
    require(v_u_2:WaitForChild("BossService"):WaitForChild("BossController")).Init()
end)
v73("BuildController", v27.Init)
v73("RoundHud", v22.Init)
v73("BossHud", function()
    -- upvalues: (copy) v_u_2
    require(v_u_2:WaitForChild("UIService"):WaitForChild("BossHud")).Init()
end)
if game:GetService("RunService"):IsStudio() then
    v73("WeaponSmokeClient", require(v_u_2:WaitForChild("CombatService"):WaitForChild("WeaponSmokeClient")).Init, {
        ["Combat"] = v7,
        ["Arsenal"] = v11
    })
end
task.spawn(v17.Init)
task.spawn(function()
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v74 = require(v_u_1:WaitForChild("WormSwarm"):WaitForChild("ClientState"))
    local v75 = os.clock() + 60
    while v74.Dead == nil and os.clock() < v75 do
        task.wait(0.1)
    end
    require(v_u_2:WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatPackets")).LateSync:Fire()
end)
