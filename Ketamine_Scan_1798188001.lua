local v_u_1 = {
    ["WormHealth"] = 100,
    ["ThickWorm"] = {
        ["Every"] = 4,
        ["Health"] = 250,
        ["Girth"] = 1.6,
        ["HitScale"] = 1.7
    },
    ["Feats"] = {
        ["WormKill"] = 1,
        ["BallBreak"] = 2,
        ["SnakeCut"] = 3,
        ["SnakeKill"] = 4,
        ["SpitterKill"] = 5,
        ["BurrowerKill"] = 6,
        ["SpiderKill"] = 7,
        ["FlyerKill"] = 8,
        ["ThickKill"] = 9,
        ["GuardKill"] = 10
    },
    ["ReloadKeepAt"] = 0.9,
    ["ReloadKeepGrace"] = 0.2,
    ["Glock"] = {
        ["GunId"] = 1,
        ["Damage"] = 35,
        ["MagSize"] = 17,
        ["ReloadTime"] = 1.5,
        ["FireInterval"] = 0.13,
        ["Range"] = 300,
        ["Spread"] = 0,
        ["BloomPerShot"] = 0.6,
        ["BloomMax"] = 2.2,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 1.5,
        ["HitRadiusScale"] = 1.35
    },
    ["Uzi"] = {
        ["GunId"] = 2,
        ["Damage"] = 34,
        ["MagSize"] = 32,
        ["ReloadTime"] = 1.9,
        ["FireInterval"] = 0.075,
        ["Range"] = 220,
        ["Spread"] = 1.8,
        ["BloomPerShot"] = 0.3,
        ["BloomMax"] = 2.4,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.35
    },
    ["AK"] = {
        ["GunId"] = 3,
        ["Damage"] = 50,
        ["MagSize"] = 30,
        ["ReloadTime"] = 2.4,
        ["FireInterval"] = 0.1,
        ["Range"] = 350,
        ["Spread"] = 0.9,
        ["BloomPerShot"] = 0.3,
        ["BloomMax"] = 2.4,
        ["BloomRecovery"] = 5,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.35
    },
    ["Minigun"] = {
        ["GunId"] = 4,
        ["Damage"] = 20,
        ["MagSize"] = 200,
        ["ReloadTime"] = 4.2,
        ["FireInterval"] = 0.035,
        ["Range"] = 260,
        ["Spread"] = 2.6,
        ["BloomPerShot"] = 0.07,
        ["BloomMax"] = 1.6,
        ["BloomRecovery"] = 4,
        ["MaxBurst"] = 4,
        ["HitRadiusScale"] = 1.35,
        ["SpinUpTime"] = 0.6,
        ["SpinDownTime"] = 1.1,
        ["WalkSpeedScale"] = 0.55
    },
    ["Thompson"] = {
        ["GunId"] = 5,
        ["Damage"] = 40,
        ["MagSize"] = 30,
        ["ReloadTime"] = 2.6,
        ["FireInterval"] = 0.085,
        ["Range"] = 260,
        ["Spread"] = 1.4,
        ["BloomPerShot"] = 0.3,
        ["BloomMax"] = 2.4,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.35
    },
    ["P90"] = {
        ["GunId"] = 6,
        ["Damage"] = 28,
        ["MagSize"] = 50,
        ["ReloadTime"] = 2.9,
        ["FireInterval"] = 0.067,
        ["Range"] = 260,
        ["Spread"] = 1.2,
        ["BloomPerShot"] = 0.2,
        ["BloomMax"] = 2,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.35
    },
    ["PumpShotgun"] = {
        ["GunId"] = 7,
        ["Damage"] = 20,
        ["Pellets"] = 8,
        ["PelletSpread"] = 4.5,
        ["MagSize"] = 6,
        ["ReloadTime"] = 0.5,
        ["ReloadPerRound"] = true,
        ["FireInterval"] = 0.9,
        ["Range"] = 110,
        ["Spread"] = 0,
        ["BloomPerShot"] = 0,
        ["BloomMax"] = 0,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 1.5,
        ["HitRadiusScale"] = 1.5
    },
    ["NailGun"] = {
        ["GunId"] = 8,
        ["Damage"] = 30,
        ["MagSize"] = 60,
        ["ReloadTime"] = 2.6,
        ["FireInterval"] = 0.067,
        ["Range"] = 160,
        ["Pin"] = 1.5,
        ["Spread"] = 1.6,
        ["BloomPerShot"] = 0.25,
        ["BloomMax"] = 2.2,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.35
    },
    ["Barrett"] = {
        ["GunId"] = 9,
        ["Damage"] = 200,
        ["Pierce"] = 64,
        ["PierceFalloff"] = 1,
        ["BreaksBalls"] = true,
        ["MagSize"] = 10,
        ["ReloadTime"] = 3.8,
        ["FireInterval"] = 0.8,
        ["Range"] = 600,
        ["Spread"] = 0,
        ["BloomPerShot"] = 1.5,
        ["BloomMax"] = 3,
        ["BloomRecovery"] = 3,
        ["MaxBurst"] = 1.5,
        ["HitRadiusScale"] = 1.4,
        ["Explosive"] = nil,
        ["Explosive"] = {
            ["BlastRadius"] = 8,
            ["FlingSpeed"] = 70,
            ["FlingUp"] = 0.8,
            ["BlastDamage"] = 40,
            ["BlastDamageRadius"] = 4.5,
            ["BallBreakDistance"] = 0,
            ["SnakeBreakDistance"] = 0
        }
    },
    ["Revolver"] = {
        ["GunId"] = 10,
        ["Damage"] = 100,
        ["MagSize"] = 6,
        ["ReloadTime"] = 2.8,
        ["FireInterval"] = 0.4,
        ["Range"] = 300,
        ["Spread"] = 0,
        ["BloomPerShot"] = 1,
        ["BloomMax"] = 2.5,
        ["BloomRecovery"] = 5,
        ["MaxBurst"] = 1.5,
        ["HitRadiusScale"] = 1.35
    },
    ["MachinePistol"] = {
        ["GunId"] = 11,
        ["Damage"] = 30,
        ["MagSize"] = 20,
        ["ReloadTime"] = 1.5,
        ["FireInterval"] = 0.055,
        ["Range"] = 180,
        ["Spread"] = 2.2,
        ["BloomPerShot"] = 0.35,
        ["BloomMax"] = 3,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 4,
        ["HitRadiusScale"] = 1.35
    },
    ["ShardPistol"] = {
        ["GunId"] = 12,
        ["Damage"] = 50,
        ["MagSize"] = 15,
        ["ReloadTime"] = 2,
        ["FireInterval"] = 0.2,
        ["Range"] = 240,
        ["Split"] = nil,
        ["Spread"] = 0.6,
        ["BloomPerShot"] = 0.4,
        ["BloomMax"] = 2,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 2,
        ["HitRadiusScale"] = 1.35,
        ["Split"] = {
            ["Count"] = 3,
            ["Damage"] = 25,
            ["Range"] = 25,
            ["Cone"] = 35
        }
    },
    ["M2Browning"] = {
        ["GunId"] = 13,
        ["Damage"] = 80,
        ["Pierce"] = 3,
        ["PierceFalloff"] = 0.8,
        ["NeedsDeploy"] = true,
        ["MagSize"] = 100,
        ["ReloadTime"] = 6,
        ["FireInterval"] = 0.111,
        ["Range"] = 400,
        ["Spread"] = 0.8,
        ["BloomPerShot"] = 0.08,
        ["BloomMax"] = 1.2,
        ["BloomRecovery"] = 4,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.4,
        ["DeployTime"] = 1.5,
        ["TakedownTime"] = 1.5,
        ["InfiniteAmmo"] = true
    },
    ["Railgun"] = {
        ["GunId"] = 14,
        ["Damage"] = 400,
        ["Pierce"] = 64,
        ["PierceFalloff"] = 1,
        ["BreaksBalls"] = true,
        ["ChargeTime"] = 1,
        ["MagSize"] = 3,
        ["ReloadTime"] = 3.5,
        ["FireInterval"] = 1.1,
        ["Range"] = 800,
        ["Spread"] = 0,
        ["BloomPerShot"] = 0,
        ["BloomMax"] = 0,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 1.5,
        ["HitRadiusScale"] = 1.6
    },
    ["MarkedRifle"] = {
        ["GunId"] = 15,
        ["Damage"] = 60,
        ["MagSize"] = 20,
        ["ReloadTime"] = 2.6,
        ["FireInterval"] = 0.25,
        ["Range"] = 500,
        ["Mark"] = nil,
        ["Spread"] = 0.15,
        ["BloomPerShot"] = 0.7,
        ["BloomMax"] = 2.2,
        ["BloomRecovery"] = 5,
        ["MaxBurst"] = 1.5,
        ["HitRadiusScale"] = 1.4,
        ["Mark"] = {
            ["Per"] = 30,
            ["Max"] = 120,
            ["Time"] = 6
        }
    },
    ["ChainCarbine"] = {
        ["GunId"] = 16,
        ["Damage"] = 50,
        ["MagSize"] = 30,
        ["ReloadTime"] = 2.5,
        ["FireInterval"] = 0.14,
        ["Range"] = 160,
        ["Chain"] = nil,
        ["Spread"] = 0.8,
        ["BloomPerShot"] = 0.25,
        ["BloomMax"] = 2,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.4,
        ["Chain"] = {
            ["Count"] = 8,
            ["Reach"] = 8,
            ["Falloff"] = 0.85,
            ["Gather"] = 40
        }
    },
    ["LaserPistol"] = {
        ["GunId"] = 17,
        ["Damage"] = 22,
        ["MagSize"] = 40,
        ["ReloadTime"] = 2.2,
        ["FireInterval"] = 0.07,
        ["Range"] = 220,
        ["Heat"] = nil,
        ["Spread"] = 0.5,
        ["BloomPerShot"] = 0.12,
        ["BloomMax"] = 1.4,
        ["BloomRecovery"] = 8,
        ["MaxBurst"] = 4,
        ["HitRadiusScale"] = 1.35,
        ["Heat"] = {
            ["Cool"] = 25,
            ["Delay"] = 0.35
        }
    },
    ["IncendiaryDMR"] = {
        ["GunId"] = 18,
        ["Damage"] = 60,
        ["MagSize"] = 10,
        ["ReloadTime"] = 2.8,
        ["FireInterval"] = 0.22,
        ["Range"] = 500,
        ["Ignite"] = nil,
        ["Spread"] = 0.15,
        ["BloomPerShot"] = 0.6,
        ["BloomMax"] = 2,
        ["BloomRecovery"] = 5,
        ["MaxBurst"] = 1.5,
        ["HitRadiusScale"] = 1.4,
        ["Ignite"] = {
            ["Dps"] = 20,
            ["Time"] = 3,
            ["Tick"] = 0.5,
            ["JumpAfter"] = 0.6,
            ["JumpReach"] = 5,
            ["MaxBurning"] = 150
        }
    },
    ["Hydra"] = {
        ["GunId"] = 22,
        ["Damage"] = 50,
        ["MagSize"] = 60,
        ["ReloadTime"] = 2.8,
        ["FireInterval"] = 0.0833,
        ["Range"] = 240,
        ["Heads"] = nil,
        ["Grow"] = nil,
        ["Spread"] = 0.7,
        ["BloomPerShot"] = 0.08,
        ["BloomMax"] = 1.4,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 5,
        ["HitRadiusScale"] = 1.4,
        ["Heads"] = {
            ["Max"] = 5,
            ["Damage"] = 50,
            ["FireInterval"] = 0.25,
            ["Range"] = 90,
            ["Cone"] = 35,
            ["Rate"] = 0.25,
            ["Rounds"] = 30
        },
        ["Grow"] = {
            ["Head2"] = 3,
            ["Head3"] = 4,
            ["Head4"] = 5,
            ["Head5"] = 6,
            ["Hold"] = 8,
            ["Lose"] = 3,
            ["Active"] = 4
        }
    },
    ["Machete"] = {
        ["ArsenalId"] = 1,
        ["MaxAmmo"] = 0,
        ["Interval"] = 0.42,
        ["Damage"] = 75,
        ["Reach"] = 6.5,
        ["Arc"] = 100,
        ["BallKnock"] = 3
    },
    ["CryoCannon"] = {
        ["ArsenalId"] = 2,
        ["MaxAmmo"] = 100,
        ["PerSecond"] = 16.7,
        ["ReloadTime"] = 3.5,
        ["TickInterval"] = 0.1,
        ["Range"] = 22,
        ["ConeAngle"] = 12,
        ["Damage"] = 15,
        ["HitInterval"] = 0.2,
        ["FreezeTime"] = 1
    },
    ["SaltThrower"] = {
        ["ArsenalId"] = 3,
        ["MaxAmmo"] = 100,
        ["PerSecond"] = 16.7,
        ["ReloadTime"] = 2.5,
        ["TickInterval"] = 0.1,
        ["Range"] = 14,
        ["ConeAngle"] = 22,
        ["Damage"] = 20,
        ["HitInterval"] = 0.3,
        ["Slow"] = 0.5,
        ["SlowTime"] = 3
    },
    ["VoidPistol"] = {
        ["ArsenalId"] = 4,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 6,
        ["Interval"] = 0.5,
        ["Speed"] = 70,
        ["Radius"] = 0.4,
        ["MaxLifetime"] = 1.4,
        ["PullRadius"] = 12,
        ["PullTime"] = 3,
        ["PullSpeed"] = 28,
        ["PullSwirl"] = 0.8,
        ["CoreRadius"] = 2.5,
        ["MaxSwallow"] = 200,
        ["SpitSpeed"] = 26,
        ["SpitUp"] = 10,
        ["ThickShare"] = 0.5,
        ["ImplodeRadius"] = 6,
        ["BallBreakDistance"] = 6,
        ["SnakeBreakDistance"] = 6,
        ["ImplodeDamage"] = 80
    },
    ["M72LAW"] = {
        ["ArsenalId"] = 5,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 30,
        ["Interval"] = 0.6,
        ["Speed"] = 130,
        ["Gravity"] = 8,
        ["CollisionRadius"] = 0.3,
        ["MaxLifetime"] = 4,
        ["BlastRadius"] = 16,
        ["FlingSpeed"] = 140,
        ["FlingUp"] = 1,
        ["BlastDamage"] = 55,
        ["BlastDamageRadius"] = 6
    },
    ["RecoillessRifle"] = {
        ["ArsenalId"] = 6,
        ["MaxAmmo"] = 1,
        ["ReloadTime"] = 3,
        ["Interval"] = 0.6,
        ["Speed"] = 150,
        ["Gravity"] = 6,
        ["CollisionRadius"] = 0.35,
        ["MaxLifetime"] = 4,
        ["BlastRadius"] = 18,
        ["FlingSpeed"] = 150,
        ["FlingUp"] = 1,
        ["BlastDamage"] = 70,
        ["BlastDamageRadius"] = 7,
        ["Flechettes"] = 40,
        ["FlechetteDamage"] = 40,
        ["FlechetteCone"] = 7,
        ["FlechetteRange"] = 70
    },
    ["Thumper"] = {
        ["ArsenalId"] = 7,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 40,
        ["Interval"] = 1,
        ["Life"] = 20,
        ["PulseEvery"] = 2,
        ["PulseRadius"] = 15,
        ["PulseDamage"] = 50,
        ["StunTime"] = 1,
        ["PulseFling"] = 25,
        ["BurrowerReach"] = 40,
        ["BurrowerStun"] = 3,
        ["PlaceReach"] = 8
    },
    ["OrbitalLaser"] = {
        ["ArsenalId"] = 8,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 90,
        ["Interval"] = 1,
        ["Warmup"] = 1.2,
        ["BeamTime"] = 6,
        ["Radius"] = 5,
        ["Damage"] = 100,
        ["HitInterval"] = 0.2,
        ["Follow"] = 8,
        ["Range"] = 400,
        ["TickInterval"] = 0.1
    },
    ["GrapplePistol"] = {
        ["ArsenalId"] = 9,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 4,
        ["Interval"] = 0.3,
        ["Range"] = 100,
        ["HookSpeed"] = 160,
        ["PullSpeed"] = 70,
        ["Damage"] = 10,
        ["LedgeReach"] = 20,
        ["LedgeClear"] = 2.5,
        ["MaxRoof"] = 18
    },
    ["Grenade"] = {
        ["ArsenalId"] = 10,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 25,
        ["Interval"] = 0.8,
        ["Kind"] = 2,
        ["ThrowUp"] = 10,
        ["Speed"] = 55,
        ["Gravity"] = 60,
        ["Radius"] = 0.26,
        ["Restitution"] = 0.3,
        ["Friction"] = 0.6,
        ["RestSpeed"] = 3,
        ["RollDecel"] = 24,
        ["RollMemory"] = 0.15,
        ["Gap"] = 0.02,
        ["MaxMove"] = 2,
        ["MaxSubsteps"] = 8,
        ["FuseTime"] = 2.2,
        ["FuseFromThrow"] = true,
        ["ContactFuse"] = false,
        ["MaxLifetime"] = 3,
        ["BlastRadius"] = 15,
        ["FlingSpeed"] = 125,
        ["FlingUp"] = 1,
        ["BlastDamage"] = 100,
        ["BlastDamageRadius"] = 5.5,
        ["BallBreakDistance"] = 7,
        ["SnakeBreakDistance"] = 5
    },
    ["Molotov"] = {
        ["ArsenalId"] = 11,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 30,
        ["Interval"] = 0.8,
        ["Kind"] = 3,
        ["ThrowUp"] = 12,
        ["Speed"] = 48,
        ["Gravity"] = 60,
        ["Radius"] = 0.3,
        ["Restitution"] = 0,
        ["Friction"] = 0,
        ["RestSpeed"] = 3,
        ["RollDecel"] = 24,
        ["RollMemory"] = 0.15,
        ["Gap"] = 0.02,
        ["MaxMove"] = 2,
        ["MaxSubsteps"] = 8,
        ["Shatter"] = true,
        ["FuseTime"] = 99,
        ["MaxLifetime"] = 4,
        ["FireRadius"] = 7,
        ["FireTime"] = 7,
        ["FireDamage"] = 25,
        ["FireInterval"] = 0.5,
        ["FireTick"] = 0.25
    },
    ["HealPistol"] = {
        ["ArsenalId"] = 12,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 35,
        ["Interval"] = 0.6,
        ["Heal"] = 60,
        ["HealTime"] = 2,
        ["Range"] = 150,
        ["AssistRadius"] = 3,
        ["AssistAngle"] = 6,
        ["DartSpeed"] = 220
    },
    ["Blowpipe"] = {
        ["ArsenalId"] = 13,
        ["MaxAmmo"] = 1,
        ["ReloadTime"] = 1.1,
        ["AutoReload"] = true,
        ["Interval"] = 0.4,
        ["Speed"] = 140,
        ["Gravity"] = 15,
        ["CollisionRadius"] = 0.2,
        ["MaxLifetime"] = 2.5,
        ["CloudRadius"] = 7,
        ["CloudTime"] = 5,
        ["Damage"] = 12,
        ["DamageEvery"] = 0.5,
        ["CorrodeTime"] = 4,
        ["SpreadReach"] = 1.6,
        ["MaxInfected"] = 40,
        ["Tick"] = 0.25
    },
    ["PlasmaSpike"] = {
        ["ArsenalId"] = 14,
        ["MaxAmmo"] = 4,
        ["ReloadTime"] = 2.4,
        ["Interval"] = 0.5,
        ["Speed"] = 180,
        ["Gravity"] = 4,
        ["CollisionRadius"] = 0.3,
        ["MaxLifetime"] = 2,
        ["Fuse"] = 1,
        ["Damage"] = 400,
        ["PopRadius"] = 3,
        ["PopDamage"] = 30
    },
    ["ShockHammer"] = {
        ["ArsenalId"] = 15,
        ["MaxAmmo"] = 0,
        ["Interval"] = 0.7,
        ["Damage"] = 40,
        ["Reach"] = 7,
        ["Arc"] = 110,
        ["MaxHits"] = 12,
        ["Fling"] = 55,
        ["Stun"] = 1,
        ["ChargeTime"] = 1,
        ["SlamRadius"] = 16,
        ["SlamDamage"] = 60,
        ["SlamMaxHits"] = 60,
        ["SlamStun"] = 1.5,
        ["SlamFling"] = 70
    },
    ["OrbExpeller"] = {
        ["ArsenalId"] = 16,
        ["MaxAmmo"] = 6,
        ["ReloadTime"] = 3,
        ["Interval"] = 0.75,
        ["Speed"] = 35,
        ["Radius"] = 0.6,
        ["MaxLifetime"] = 6,
        ["ZapEvery"] = 0.3,
        ["ZapRadius"] = 5,
        ["ZapDamage"] = 15,
        ["ZapMax"] = 4,
        ["GrowTo"] = 2.2,
        ["DamageGrowTo"] = 2.5,
        ["ZapMaxGrow"] = 2
    },
    ["IonCannon"] = {
        ["ArsenalId"] = 17,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 60,
        ["Interval"] = 1,
        ["ChargeTime"] = 3,
        ["BeamTime"] = 5,
        ["Radius"] = 4,
        ["Range"] = 250,
        ["Damage"] = 100,
        ["HitInterval"] = 0.15,
        ["TurnRate"] = 50,
        ["MoveLimit"] = 3,
        ["TickInterval"] = 0.1
    },
    ["EnergyShield"] = {
        ["ArsenalId"] = 18,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 40,
        ["Interval"] = 0.8,
        ["Radius"] = 12,
        ["Life"] = 6,
        ["PlaceReach"] = 3
    },
    ["TeslaPylon"] = {
        ["ArsenalId"] = 19,
        ["MaxAmmo"] = 3,
        ["Recharge"] = 45,
        ["RefillAll"] = true,
        ["Interval"] = 0.5,
        ["PlaceReach"] = 8,
        ["LinkRange"] = 25,
        ["Life"] = 15,
        ["Damage"] = 20,
        ["DamageEvery"] = 0.5,
        ["Width"] = 1.6,
        ["Height"] = 4.6,
        ["Below"] = 2
    },
    ["SideDrone"] = {
        ["Range"] = 60,
        ["Damage"] = 50,
        ["FireInterval"] = 0.2
    },
    ["Airstrike"] = {
        ["ArsenalId"] = 21,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 90,
        ["Interval"] = 1,
        ["Range"] = 400,
        ["Length"] = 80,
        ["Delay"] = 1.5,
        ["Bombs"] = 8,
        ["BombGap"] = 0.12,
        ["JetSpeed"] = 220,
        ["BlastRadius"] = 12,
        ["FlingSpeed"] = 90,
        ["FlingUp"] = 1,
        ["BlastDamage"] = 120,
        ["BlastDamageRadius"] = 7,
        ["BallBreakDistance"] = 7,
        ["SnakeBreakDistance"] = 6
    },
    ["ReaperScythe"] = {
        ["ArsenalId"] = 40,
        ["MaxAmmo"] = 0,
        ["Interval"] = 1.9,
        ["Spins"] = 3,
        ["SpinEvery"] = 0.3,
        ["FirstHit"] = 0.12,
        ["Cooldown"] = 1,
        ["Damage"] = 40,
        ["MaxHits"] = 40,
        ["Radius"] = 10,
        ["HalfHeight"] = 5,
        ["SoulsMax"] = 30,
        ["GhostSpeed"] = 60,
        ["GhostRange"] = 40,
        ["GhostRadius"] = 3.5,
        ["GhostHeight"] = 1.8,
        ["GhostDamage"] = 150,
        ["GhostMaxHits"] = 80,
        ["GhostHeal"] = 15
    },
    ["SawLauncher"] = {
        ["ArsenalId"] = 22,
        ["MaxAmmo"] = 6,
        ["ReloadTime"] = 3,
        ["Interval"] = 0.55,
        ["ChargeTime"] = 0.65,
        ["LaunchSpeed"] = 70,
        ["Fall"] = 160,
        ["RollSpeed"] = 65,
        ["CutRadius"] = 1.3,
        ["Damage"] = 100,
        ["MaxHits"] = 60,
        ["Bounces"] = 3,
        ["MaxLifetime"] = 3,
        ["StuckTime"] = 1.5,
        ["BodyEvery"] = 0.15
    },
    ["StickyPistol"] = {
        ["ArsenalId"] = 23,
        ["MaxAmmo"] = 3,
        ["ReloadTime"] = 2.2,
        ["Interval"] = 0.35,
        ["Speed"] = 110,
        ["Gravity"] = 30,
        ["CollisionRadius"] = 0.3,
        ["MaxLifetime"] = 2.5,
        ["Fuse"] = 8,
        ["Radius"] = 8,
        ["Damage"] = 90,
        ["MaxHits"] = 40,
        ["MaxLive"] = 3,
        ["BallBreakDistance"] = 3
    },
    ["LeafBlower"] = {
        ["ArsenalId"] = 24,
        ["MaxAmmo"] = 100,
        ["PerSecond"] = 12.5,
        ["TickInterval"] = 0.1,
        ["RefillDelay"] = 0.5,
        ["RefillRate"] = 66.7,
        ["Range"] = 26,
        ["ConeAngle"] = 18,
        ["Push"] = 45,
        ["PushFar"] = 0.55,
        ["PushUp"] = 12,
        ["ClimbDrop"] = 18,
        ["MaxPush"] = 60,
        ["Damage"] = 2.5,
        ["HitInterval"] = 0.5,
        ["BallPush"] = 24
    },
    ["TarSprayer"] = {
        ["ArsenalId"] = 25,
        ["MaxAmmo"] = 100,
        ["PerSecond"] = 16.7,
        ["ReloadTime"] = 3,
        ["TickInterval"] = 0.1,
        ["GlobEvery"] = 0.2,
        ["GlobSpeed"] = 55,
        ["GlobGravity"] = 70,
        ["GlobRadius"] = 0.35,
        ["GlobLife"] = 2,
        ["PuddleRadius"] = 5,
        ["PuddleLife"] = 8,
        ["PuddleCap"] = 6,
        ["MergeShare"] = 0.6,
        ["Tick"] = 0.5,
        ["Hold"] = 0.7,
        ["Damage"] = 10,
        ["MaxHeld"] = 40,
        ["BlazeDps"] = 60,
        ["BlazeTime"] = 4,
        ["BlazeSpread"] = 2,
        ["MaxBlazeHits"] = 40
    },
    ["PowerBow"] = {
        ["ArsenalId"] = 26,
        ["MaxAmmo"] = 4,
        ["ReloadTime"] = 2.2,
        ["Interval"] = 0.45,
        ["ChargeTime"] = 1,
        ["HalfAt"] = 0.4,
        ["DamageTap"] = 50,
        ["DamageHalf"] = 120,
        ["Damage"] = 350,
        ["PierceHalf"] = 3,
        ["Pierce"] = 8,
        ["SpeedTap"] = 110,
        ["Speed"] = 210,
        ["Gravity"] = 22,
        ["Cut"] = 0.9,
        ["MaxLifetime"] = 3,
        ["BodyEvery"] = 0.4,
        ["ThreadTime"] = 3,
        ["ThreadTick"] = 0.05,
        ["ThreadRange"] = 60,
        ["ThreadMaxLength"] = 110,
        ["ThreadDamage"] = 150,
        ["ThreadMaxCuts"] = 15,
        ["ThreadCutRate"] = 11,
        ["ThreadCut"] = 0.9,
        ["ThreadDrop"] = 3.6,
        ["ThreadAbove"] = 2
    },
    ["VulcanCannon"] = {
        ["ArsenalId"] = 27,
        ["MaxAmmo"] = 48,
        ["ReloadTime"] = 3,
        ["Interval"] = 0,
        ["FireInterval"] = 0.08,
        ["MaxBurst"] = 3,
        ["Damage"] = 50,
        ["BlastRadius"] = 5.5,
        ["MaxHits"] = 8,
        ["Fuse"] = 1,
        ["Range"] = 260,
        ["Spread"] = 1.4,
        ["FlingMax"] = 3,
        ["FlingSpeed"] = 16,
        ["FlingUp"] = 14,
        ["BallKnock"] = 2,
        ["CoolDelay"] = 0.5,
        ["CoolRate"] = 12,
        ["SpinUpTime"] = 0.55,
        ["SpinDownTime"] = 1.4,
        ["WalkSpeedScale"] = 0.5
    },
    ["RiotShield"] = {
        ["ArsenalId"] = 28,
        ["MaxAmmo"] = 0,
        ["Interval"] = 0.7,
        ["Damage"] = 45,
        ["Reach"] = 7,
        ["Arc"] = 100,
        ["MaxHits"] = 10,
        ["Push"] = 40,
        ["Stun"] = 0.6,
        ["BallKnock"] = 2,
        ["StunRadius"] = 13,
        ["StunTime"] = 2,
        ["StunThrow"] = 26,
        ["Bash"] = nil,
        ["BlockArc"] = 220,
        ["CarryArc"] = 90,
        ["CarryShare"] = 0.3,
        ["StabShare"] = 0.5,
        ["OpenTime"] = 0.12,
        ["GuardMax"] = 100,
        ["GuardRegen"] = 20,
        ["RegenDelay"] = 2,
        ["BreakTime"] = 4,
        ["GuardPerDamage"] = 1.5,
        ["BiteCost"] = 4,
        ["SwarmBiteCost"] = 8,
        ["GrabCost"] = 50,
        ["ChargeFull"] = 8,
        ["SlowMul"] = 0.55,
        ["Bash"] = {
            ["Damage"] = 160,
            ["Reach"] = 11,
            ["Arc"] = 120,
            ["MaxHits"] = 30,
            ["Push"] = 75,
            ["Stun"] = 1.5,
            ["BallKnock"] = 5,
            ["StunRadius"] = 20,
            ["StunTime"] = 3.5,
            ["StunThrow"] = 45
        }
    },
    ["ClusterGrenade"] = {
        ["ArsenalId"] = 47,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 35,
        ["Interval"] = 0.8,
        ["Kind"] = 4,
        ["ThrowUp"] = 10,
        ["Speed"] = 52,
        ["Gravity"] = 60,
        ["Radius"] = 0.24,
        ["Restitution"] = 0.3,
        ["Friction"] = 0.6,
        ["RestSpeed"] = 3,
        ["RollDecel"] = 24,
        ["RollMemory"] = 0.15,
        ["Gap"] = 0.02,
        ["MaxMove"] = 2,
        ["MaxSubsteps"] = 8,
        ["FuseTime"] = 1.3,
        ["FuseFromThrow"] = true,
        ["ContactFuse"] = false,
        ["MaxLifetime"] = 2,
        ["Burst"] = true,
        ["Bomblets"] = 6,
        ["ScatterMin"] = 6,
        ["ScatterMax"] = 10,
        ["BombletDelay"] = 0.4,
        ["BombletGravity"] = 60,
        ["BurstLift"] = 1,
        ["BlastDamage"] = 80,
        ["BlastDamageRadius"] = 6,
        ["FlingSpeed"] = 45,
        ["FlingUp"] = 0.8,
        ["BallBreakDistance"] = 4,
        ["SnakeBreakDistance"] = 3,
        ["MaxHits"] = 160
    },
    ["RallyBanner"] = {
        ["ArsenalId"] = 48,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 50,
        ["Interval"] = 0.8,
        ["PlaceReach"] = 3,
        ["Life"] = 20,
        ["Radius"] = 15,
        ["RateBoost"] = 0.2,
        ["Regen"] = 6,
        ["Tick"] = 0.25,
        ["Linger"] = 0.6
    },
    ["Prism"] = {
        ["ArsenalId"] = 50,
        ["MaxAmmo"] = 1,
        ["Recharge"] = 45,
        ["Interval"] = 0.8,
        ["PlaceReach"] = 6,
        ["Life"] = 15,
        ["OpenTime"] = 0.9,
        ["Height"] = 4.1,
        ["HitRadius"] = 2.2,
        ["Angle"] = 15,
        ["SideShare"] = 0.5
    },
    ["SaltRing"] = {
        ["ArsenalId"] = 49,
        ["MaxAmmo"] = 50,
        ["Recharge"] = 60,
        ["RefillAll"] = true,
        ["RechargeWhenEmpty"] = true,
        ["Interval"] = 0.2,
        ["TickInterval"] = 0.1,
        ["PourRate"] = 22,
        ["SegLen"] = 1,
        ["BreakGap"] = 4,
        ["PourAhead"] = 1.5,
        ["PourSide"] = 0.45,
        ["ProbeDown"] = 9,
        ["Width"] = 1.1,
        ["Height"] = 0.32,
        ["Life"] = 20,
        ["FadeTime"] = 1,
        ["Damage"] = 40,
        ["Slow"] = 0.4,
        ["SlowTime"] = 2,
        ["ReHit"] = 2,
        ["Band"] = 1.2,
        ["Vertical"] = 4,
        ["CheckEvery"] = 0.1,
        ["MaxHitsPerTick"] = 120,
        ["MaxSegsPlayer"] = 80,
        ["MaxSegsServer"] = 400,
        ["Cell"] = 4,
        ["SendEvery"] = 0.1
    },
    ["SwarmShredder"] = {
        ["Radius"] = 5,
        ["Damage"] = 20,
        ["MaxWorms"] = 4,
        ["MaxPerFrame"] = 40
    },
    ["Flamethrower"] = {
        ["Range"] = 18,
        ["ConeAngle"] = 20,
        ["TickInterval"] = 0.1,
        ["FuelMax"] = 100,
        ["FuelPerSecond"] = 20,
        ["ReloadTime"] = 3,
        ["Damage"] = 35,
        ["HitInterval"] = 0.3
    },
    ["RPG"] = {
        ["Speed"] = 120,
        ["Gravity"] = 10,
        ["CollisionRadius"] = 0.35,
        ["MaxLifetime"] = 4,
        ["ReloadTime"] = 2.5,
        ["FireInterval"] = 0.6,
        ["BlastRadius"] = 20,
        ["FlingSpeed"] = 165,
        ["FlingUp"] = 1.1,
        ["BlastDamage"] = 60,
        ["BlastDamageRadius"] = 6
    },
    ["GrenadeLauncher"] = {
        ["Rounds"] = 6,
        ["FireInterval"] = 0.45,
        ["ReloadTime"] = 3.6,
        ["Speed"] = 120,
        ["Gravity"] = 60,
        ["Radius"] = 0.3,
        ["Restitution"] = 0.38,
        ["Friction"] = 0.72,
        ["RestSpeed"] = 3,
        ["RollDecel"] = 20,
        ["RollMemory"] = 0.15,
        ["Gap"] = 0.02,
        ["MaxMove"] = 2,
        ["MaxSubsteps"] = 8,
        ["FuseTime"] = 1.2,
        ["MaxLifetime"] = 5,
        ["BlastRadius"] = 9,
        ["FlingSpeed"] = 80,
        ["FlingUp"] = 0.8,
        ["BlastDamage"] = 40,
        ["BlastDamageRadius"] = 3,
        ["BallBreakDistance"] = 5,
        ["SnakeBreakDistance"] = 4
    },
    ["Validation"] = {
        ["MaxOriginDistance"] = 8,
        ["MinIntervalScale"] = 0.75,
        ["MaxRewind"] = 1.5
    },
    ["HealthBars"] = {
        ["MaxBars"] = 20,
        ["Distance"] = 40,
        ["UpdateInterval"] = 0.1,
        ["Offset"] = Vector3.new(0, 1.6, 0)
    },
    ["AkimboPistols"] = {
        ["GunId"] = 21,
        ["Damage"] = 40,
        ["MagSize"] = 40,
        ["ReloadTime"] = 2.6,
        ["FireInterval"] = 0.08,
        ["Range"] = 220,
        ["Spread"] = 1.4,
        ["BloomPerShot"] = 0.25,
        ["BloomMax"] = 2.4,
        ["BloomRecovery"] = 6,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.35
    },
    ["TwinRifle"] = {
        ["GunId"] = 19,
        ["Damage"] = 50,
        ["Pellets"] = 2,
        ["PelletSpread"] = 0.5,
        ["AmmoPerShot"] = 2,
        ["MagSize"] = 60,
        ["ReloadTime"] = 2.8,
        ["FireInterval"] = 0.13,
        ["Range"] = 350,
        ["Spread"] = 1.1,
        ["BloomPerShot"] = 0.15,
        ["BloomMax"] = 1.1,
        ["BloomRecovery"] = 5,
        ["MaxBurst"] = 3,
        ["HitRadiusScale"] = 1.35
    },
    ["Redline"] = {
        ["GunId"] = 20,
        ["Damage"] = 50,
        ["MagSize"] = 70,
        ["ReloadTime"] = 2.6,
        ["FireInterval"] = 0.125,
        ["Range"] = 260,
        ["Rev"] = nil,
        ["Spread"] = 1.2,
        ["BloomPerShot"] = 0.16,
        ["BloomMax"] = 2.6,
        ["BloomRecovery"] = 5,
        ["MaxBurst"] = 4,
        ["HitRadiusScale"] = 1.35,
        ["Rev"] = {
            ["Interval"] = 0.04
        }
    },
    ["FrostVent"] = {
        ["T1"] = {
            ["Every"] = 10,
            ["Radius"] = 22,
            ["Speed"] = 45,
            ["Freeze"] = 2,
            ["Damage"] = 10,
            ["MaxHits"] = 60
        },
        ["T2"] = {
            ["Every"] = 10,
            ["Radius"] = 30,
            ["Speed"] = 45,
            ["Freeze"] = 2.5,
            ["Damage"] = 15,
            ["MaxHits"] = 120
        },
        ["T3"] = {
            ["Every"] = 10,
            ["Radius"] = 40,
            ["Speed"] = 45,
            ["Freeze"] = 3,
            ["Damage"] = 25,
            ["MaxHits"] = 200
        }
    }
}
local v_u_2 = {}
local v3 = {}
for _, v4 in {
    "Glock",
    "Uzi",
    "AK",
    "Minigun",
    "Thompson",
    "P90",
    "PumpShotgun",
    "NailGun",
    "Barrett",
    "Revolver",
    "MachinePistol",
    "ShardPistol",
    "M2Browning",
    "Railgun",
    "MarkedRifle",
    "ChainCarbine",
    "LaserPistol",
    "IncendiaryDMR",
    "Hydra",
    "AkimboPistols",
    "TwinRifle",
    "Redline"
} do
    v_u_2[v4] = v_u_1[v4]
    v3[v_u_1[v4].GunId] = v4
end
v_u_1.Guns = table.freeze(v_u_2)
v_u_1.GunNameById = table.freeze(v3)
local v5 = {}
local v6 = {}
for _, v7 in {
    "Machete",
    "CryoCannon",
    "SaltThrower",
    "VoidPistol",
    "M72LAW",
    "RecoillessRifle",
    "Thumper",
    "OrbitalLaser",
    "GrapplePistol",
    "Grenade",
    "Molotov",
    "HealPistol",
    "Blowpipe",
    "PlasmaSpike",
    "ShockHammer",
    "OrbExpeller",
    "IonCannon",
    "EnergyShield",
    "TeslaPylon",
    "Airstrike",
    "ReaperScythe",
    "SawLauncher",
    "StickyPistol",
    "LeafBlower",
    "TarSprayer",
    "PowerBow",
    "RiotShield",
    "VulcanCannon",
    "ClusterGrenade",
    "RallyBanner",
    "SaltRing",
    "Prism"
} do
    v5[v7] = v_u_1[v7]
    v6[v_u_1[v7].ArsenalId] = v7
end
v_u_1.Arsenal = table.freeze(v5)
v_u_1.ArsenalNameById = table.freeze(v6)
function v_u_1.BowShot(p8) -- name: BowShot
    -- upvalues: (copy) v_u_1
    local v9 = v_u_1.PowerBow
    local v10 = p8 >= 0.97
    local v11
    if p8 < v9.HalfAt then
        v11 = v9.DamageTap + (v9.DamageHalf - v9.DamageTap) * p8 / v9.HalfAt
    else
        v11 = v9.DamageHalf + (v9.Damage - v9.DamageHalf) * (p8 - v9.HalfAt) / (1 - v9.HalfAt)
    end
    local v12 = {}
    if v10 then
        v11 = v9.Damage
    end
    v12.Damage = v11
    local v13
    if v10 then
        v13 = v9.Pierce
    else
        v13 = v9.HalfAt > p8 and 1 or v9.PierceHalf
    end
    v12.Pierce = v13
    v12.Speed = v9.SpeedTap + (v9.Speed - v9.SpeedTap) * (v10 and 1 or p8)
    v12.Full = v10
    return v12
end
v_u_1.GrenadeKinds = table.freeze({
    v_u_1.GrenadeLauncher,
    v_u_1.Grenade,
    v_u_1.Molotov,
    v_u_1.ClusterGrenade
})
v_u_1.DoubleAmmoId = "DoubleAmmo"
function v_u_1.MagSize(p14, p15) -- name: MagSize
    -- upvalues: (copy) v_u_1
    local v16 = v_u_1.Guns[p15]
    if v16 == nil then
        return 0
    else
        local v17 = v16.MagSize
        if v16.Heads then
            local v18 = v16.Heads.Rounds
            local v19 = math.floor(v18)
            local v20
            if p14 then
                v20 = p14:GetAttribute("HydraHeads")
            else
                v20 = p14
            end
            local v21
            if typeof(v20) == "number" then
                local v22 = v20 - 1
                v21 = math.clamp(v22, 0, 4)
            else
                v21 = 0
            end
            v17 = v17 + v19 * v21
        end
        if p14 and (p14:GetAttribute("Loadout_Gadget") == v_u_1.DoubleAmmoId and not (p14:GetAttribute("GadgetTrial") or v16.InfiniteAmmo)) then
            return v17 * 2
        else
            return v17
        end
    end
end
function v_u_1.RevAt(p23, p24, p25) -- name: RevAt
    -- upvalues: (copy) v_u_1
    local v26 = v_u_1.MagSize(p23, p24)
    local v27 = p25 / math.max(v26, 1)
    return 1 - math.clamp(v27, 0, 1)
end
function v_u_1.FireIntervalAt(p28, p29, p30) -- name: FireIntervalAt
    -- upvalues: (copy) v_u_1
    local v31 = v_u_1.Guns[p29]
    if not v31.Heads then
        if v31.Rev == nil then
            return v31.FireInterval
        end
        local v32 = 1 / v31.FireInterval
        return 1 / (v32 + (1 / v31.Rev.Interval - v32) * v_u_1.RevAt(p28, p29, p30))
    end
    local v33 = v31.FireInterval
    local v34 = 1
    local v35 = v31.Heads.Rate
    if p28 then
        p28 = p28:GetAttribute("HydraHeads")
    end
    local v36
    if typeof(p28) == "number" then
        local v37 = p28 - 1
        v36 = math.clamp(v37, 0, 4)
    else
        v36 = 0
    end
    return v33 / (v34 + v35 * v36)
end
function v_u_1.IsThickWorm(p38) -- name: IsThickWorm
    -- upvalues: (copy) v_u_1
    return p38 % v_u_1.ThickWorm.Every == 0
end
function v_u_1.WormMaxHealth(p39) -- name: WormMaxHealth
    -- upvalues: (copy) v_u_1
    if p39 % v_u_1.ThickWorm.Every == 0 then
        return v_u_1.ThickWorm.Health
    else
        return v_u_1.WormHealth
    end
end
local v_u_40 = {
    ["ReaperScythe"] = true
}
function v_u_1.RateScale(p41) -- name: RateScale
    -- upvalues: (copy) v_u_1
    if p41 == nil then
        return 1
    end
    local v42 = p41:GetAttribute("RallyUntil")
    return (typeof(v42) ~= "number" or workspace:GetServerTimeNow() >= v42) and 1 or 1 / (1 + v_u_1.RallyBanner.RateBoost)
end
function v_u_1.RallyRated(p43) -- name: RallyRated
    -- upvalues: (copy) v_u_1, (copy) v_u_40
    if v_u_1.Guns[p43] or (p43 == "RPG" or (p43 == "GrenadeLauncher" or p43 == "Flamethrower")) then
        return true
    end
    local v44 = v_u_1.Arsenal[p43]
    local v45 = v44 ~= nil and not v44.Recharge
    if v45 then
        v45 = not v_u_40[p43]
    end
    return v45
end
local v_u_46 = game:GetService("HttpService")
local v_u_47 = game:GetService("ReplicatedStorage")
v_u_1.TuningAttribute = "WeaponTuning"
function v_u_1.CanReload(p48) -- name: CanReload
    -- upvalues: (copy) v_u_1
    local v49 = v_u_1.Guns[p48]
    if v49 then
        local v50 = not v49.InfiniteAmmo
        if v50 then
            v50 = v49.Heat == nil
        end
        return v50
    end
    local v51 = v_u_1.Arsenal[p48]
    if not v51 then
        return (p48 == "RPG" or p48 == "Flamethrower") and true or p48 == "GrenadeLauncher"
    end
    local v52
    if v51.ReloadTime == nil then
        v52 = false
    else
        v52 = v51.MaxAmmo > 0
    end
    return v52
end
local v_u_53 = {}
local v54 = {
    ["GunId"] = true,
    ["ArsenalId"] = true,
    ["Kind"] = true,
    ["ReloadTime"] = true,
    ["MaxSubsteps"] = true,
    ["MaxMove"] = true,
    ["Gap"] = true,
    ["Cell"] = true,
    ["SendEvery"] = true,
    ["CheckEvery"] = true,
    ["SegLen"] = true,
    ["ProbeDown"] = true,
    ["MaxSegsServer"] = true,
    ["MaxHitsPerTick"] = true,
    ["TickInterval"] = true
}
local v_u_55 = {
    ["MagSize"] = true,
    ["MaxAmmo"] = true,
    ["Rounds"] = true,
    ["Bounces"] = true,
    ["Spins"] = true,
    ["SoulsMax"] = true,
    ["Bomblets"] = true,
    ["Bombs"] = true,
    ["Flechettes"] = true,
    ["Pellets"] = true,
    ["AmmoPerShot"] = true,
    ["Count"] = true,
    ["MaxSegsPlayer"] = true,
    ["MaxHits"] = true,
    ["MaxLive"] = true,
    ["MaxInfected"] = true,
    ["MaxSwallow"] = true,
    ["ChargeFull"] = true,
    ["BallKnock"] = true,
    ["MaxHeld"] = true,
    ["MaxBlazeHits"] = true,
    ["PuddleCap"] = true,
    ["ZapMax"] = true,
    ["GhostMaxHits"] = true,
    ["SlamMaxHits"] = true,
    ["Pierce"] = true,
    ["Max"] = true,
    ["FuelMax"] = true
}
local v_u_56 = {
    ["MagSize"] = true,
    ["MaxAmmo"] = true,
    ["Rounds"] = true,
    ["FuelMax"] = true
}
for v57, v58 in v_u_2 do
    v_u_53[v57] = v58
end
for v59, v60 in v5 do
    v_u_53[v59] = v60
end
for _, v61 in {
    "RPG",
    "GrenadeLauncher",
    "Flamethrower",
    "FrostVent"
} do
    local v62 = v_u_1[v61]
    if type(v62) ~= "table" then
        continue
    end
    v_u_53[v61] = v_u_1[v61]
end
local v_u_63 = {}
for v64, v65 in v_u_53 do
    local v66 = {}
    for v67, v68 in v65 do
        if type(v67) ~= "string" or v54[v67] then
            continue
        end
        if type(v68) == "number" then
            v66[v67] = v68
        else
            if type(v68) ~= "table" or table.isfrozen(v68) then
                continue
            end
            for v69, v70 in v68 do
                if type(v69) ~= "string" or (type(v70) ~= "number" or v54[v69]) then
                    continue
                end
                v66[v67 .. "." .. v69] = v70
            end
        end
    end
    v_u_63[v64] = v66
end
function v_u_1.TuningDefault(p71, p72) -- name: TuningDefault
    -- upvalues: (copy) v_u_63
    local v73 = v_u_63[p71]
    if v73 then
        v73 = v73[p72]
    end
    return v73
end
function v_u_1.CleanTuning(p74) -- name: CleanTuning
    -- upvalues: (copy) v_u_63, (copy) v_u_55, (copy) v_u_56, (copy) v_u_2
    local v75 = {}
    local v76 = {}
    if type(p74) ~= "table" then
        return v75, { "WeaponStats is not a JSON object" }
    end
    for v77, v78 in p74 do
        local v79 = v_u_63[v77]
        if v79 == nil then
            local v80 = ("unknown weapon \"%*\""):format(v77)
            table.insert(v76, v80)
        elseif type(v78) == "table" then
            local v81 = {}
            for v82, v83 in v78 do
                if type(v83) == "table" then
                    for v84, v85 in v83 do
                        v81[("%*.%*"):format(v82, v84)] = v85
                    end
                else
                    v81[v82] = v83
                end
            end
            for v86, v90 in v81 do
                local v88 = string.match(v86, "([^.]+)$") or v86
                local v89 = v79[v86]
                if type(v90) == "string" then
                    local v90 = tonumber(v90)
                end
                if v89 == nil then
                    local v91 = ("%*.%*: not a tunable number"):format(v77, v86)
                    table.insert(v76, v91)
                elseif type(v90) == "number" and (v90 == v90 and (v90 ~= (1 / 0) and v90 ~= (-1 / 0))) then
                    if v89 <= 0 then
                        local v92 = ("%*.%*: default is %*, change it in code"):format(v77, v86, v89)
                        table.insert(v76, v92)
                    else
                        local v93 = v89 * 0.1
                        local v94 = v89 * 4
                        local v95 = math.clamp(v90, v93, v94)
                        if v_u_55[v88] then
                            local v96 = math.round(v95)
                            v95 = math.max(1, v96)
                            if v_u_56[v88] and not v_u_2[v77] then
                                v95 = math.min(v95, 255)
                            end
                        end
                        if v95 ~= v90 then
                            local v97 = ("%*.%*: %* -> %* (allowed %*..%*)"):format(v77, v86, v90, v95, v89 * 0.1, v89 * 4)
                            table.insert(v76, v97)
                        end
                        if v95 == v89 then
                            continue
                        end
                        v75[v77] = v75[v77] or {}
                        v75[v77][v86] = v95
                    end
                else
                    local v98 = ("%*.%*: not a number"):format(v77, v86)
                    table.insert(v76, v98)
                end
            end
        else
            local v99 = ("%*: not an object"):format(v77)
            table.insert(v76, v99)
        end
    end
    return v75, v76
end
local v_u_100 = {}
function v_u_1.ActiveTuning() -- name: ActiveTuning
    -- upvalues: (ref) v_u_100
    return table.clone(v_u_100)
end
local function v_u_120(p_u_101) -- name: applyTuning
    -- upvalues: (ref) v_u_100, (copy) v_u_53, (copy) v_u_63, (copy) v_u_46, (copy) v_u_1
    for v102, v103 in v_u_100 do
        for v104 in v103 do
            local v105 = v_u_53[v102]
            local v106 = v_u_63[v102][v104]
            local v107, v108 = string.match(v104, "^([^.]+)%.(.+)$")
            if v107 then
                v105[v107][v108] = v106
            else
                v105[v104] = v106
            end
        end
    end
    v_u_100 = {}
    if type(p_u_101) == "string" and p_u_101 ~= "" then
        local function v109()
            -- upvalues: (ref) v_u_46, (copy) p_u_101
            return v_u_46:JSONDecode(p_u_101)
        end
        local v110, v111 = pcall(v109)
        if v110 then
            local v112 = v_u_1.CleanTuning(v111)
            for v113, v114 in v112 do
                for v115, v116 in v114 do
                    local v117 = v_u_53[v113]
                    local v118, v119 = string.match(v115, "^([^.]+)%.(.+)$")
                    if v118 then
                        v117[v118][v119] = v116
                    else
                        v117[v115] = v116
                    end
                end
            end
            v_u_100 = v112
        end
    else
        return
    end
end
v_u_120(v_u_47:GetAttribute(v_u_1.TuningAttribute))
v_u_47:GetAttributeChangedSignal(v_u_1.TuningAttribute):Connect(function()
    -- upvalues: (copy) v_u_120, (copy) v_u_47, (copy) v_u_1
    v_u_120(v_u_47:GetAttribute(v_u_1.TuningAttribute))
end)
return table.freeze(v_u_1)
