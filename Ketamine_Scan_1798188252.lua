local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Packet"))
return {
    ["Foot"] = v2("BossFoot", v2.NumberU8, v2.Vector3F32, v2.NumberF32),
    ["Impact"] = v2("BossImpact", v2.NumberU8, v2.Vector3F32, v2.NumberU8),
    ["Web"] = v2("BossWeb", v2.Vector3F32, v2.NumberU8, v2.NumberU8),
    ["WebShot"] = v2("BossWebShot", v2.Vector3F32, v2.Vector3F32, v2.NumberF32),
    ["Plate"] = v2("BossPlate", v2.NumberU8, v2.Vector3F32),
    ["SacBurst"] = v2("BossSacBurst", v2.NumberU16, v2.Vector3F32, v2.NumberU8),
    ["Hatch"] = v2("BossHatch", v2.NumberU16, v2.Vector3F32),
    ["Announce"] = v2("BossAnnounce", v2.NumberU8, v2.NumberU16, v2.NumberU16),
    ["Hit"] = v2("BossHit", v2.NumberU8, v2.NumberU16),
    ["States"] = table.freeze({
        "Ascending",
        "Entering",
        "Roaming",
        "Crossing",
        "Launching",
        "Lurching",
        "Staggered",
        "Recovering",
        "Slam",
        "Dying",
        "Dead"
    }),
    ["ImpactKind"] = table.freeze({
        ["SacLand"] = 1,
        ["Stab"] = 2,
        ["Stomp"] = 3,
        ["Slam"] = 4,
        ["Collapse"] = 5,
        ["WebLand"] = 6,
        ["GuardSlam"] = 7
    }),
    ["SacType"] = table.freeze({
        ["Brood"] = 1,
        ["Thick"] = 2,
        ["Spider"] = 3,
        ["Flyer"] = 4,
        ["Queen"] = 5
    }),
    ["SacTypeName"] = table.freeze({
        "Brood",
        "Thick",
        "Spider",
        "Flyer",
        "Queen"
    }),
    ["AnnounceKind"] = table.freeze({
        ["Entrance"] = 1,
        ["Sacs"] = 2,
        ["SacBroken"] = 3,
        ["Down"] = 4,
        ["Up"] = 5,
        ["Phase"] = 6,
        ["Enraged"] = 7,
        ["Killed"] = 8,
        ["Call"] = 9,
        ["Queen"] = 10,
        ["QueenBare"] = 11,
        ["Bare"] = 12,
        ["QueenWave"] = 14
    }),
    ["Zone"] = table.freeze({
        ["Armour"] = 0,
        ["Plate"] = 1,
        ["Flesh"] = 2,
        ["Face"] = 3,
        ["PlateBroke"] = 4,
        ["Guarded"] = 5,
        ["QueenArmour"] = 6
    })
}
