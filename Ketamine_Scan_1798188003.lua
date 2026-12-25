local v1 = {
    ["Groups"] = {
        ["Weapons"] = 0.9,
        ["Foley"] = 0.8,
        ["Impacts"] = 0.8,
        ["UI"] = 0.6,
        ["Events"] = 0.8,
        ["Music"] = 0.5
    }
}
local v2 = { 0.96, 1.04 }
local v3 = { 0.97, 1.03 }
local v4 = {}
local v5 = {
    ["MaxVoices"] = 4
}
local v6 = {
    ["Volume"] = 1.6,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v5 then
    for v7, v8 in v5 do
        v6[v7] = v8
    end
end
v4["Glock.Fire"] = v6
v4["Glock.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Glock.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Glock.MagOut"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Glock.MagIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Glock.SlideRelease"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v9 = {
    ["MaxVoices"] = 5
}
local v10 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v9 then
    for v11, v12 in v9 do
        v10[v11] = v12
    end
end
v4["Uzi.Fire"] = v10
v4["Uzi.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Uzi.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Uzi.MagOut"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Uzi.MagIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Uzi.Cock"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v13 = {
    ["MaxVoices"] = 5
}
local v14 = {
    ["Volume"] = 0.47,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v13 then
    for v15, v16 in v13 do
        v14[v15] = v16
    end
end
v4["AK.Fire"] = v14
v4["AK.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["AK.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["AK.Safety"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["AK.MagKnock"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["AK.MagIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["AK.Charge"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Minigun.SpinLoop"] = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
v4["Minigun.FireLoop"] = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
v4["Minigun.FireTail"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
v4["Minigun.Equip"] = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Minigun.CoverOpen"] = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Minigun.BeltDrop"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Minigun.BeltDraw"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Minigun.BeltSeat"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Minigun.CoverClose"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Minigun.BarrelTurn"] = {
    ["Volume"] = 0.95,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RPG.Fire"] = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
v4["RPG.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RPG.RocketSlide"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RPG.RocketSeat"] = {
    ["Volume"] = 0.45,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RPG.CapOff"] = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RPG.Cock"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v17 = {
    ["MaxVoices"] = 4,
    ["RollOff"] = nil,
    ["RollOff"] = { 20, 900 }
}
local v18 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.94, 1.04 }
}
if v17 then
    for v19, v20 in v17 do
        v18[v19] = v20
    end
end
v4.Explosion = v18
local v21 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 60, 2000 }
}
local v22 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.94, 1.04 }
}
if v21 then
    for v23, v24 in v21 do
        v22[v23] = v24
    end
end
v4["Explosion.Distant"] = v22
local v25 = {
    ["MaxVoices"] = 3
}
local v26 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v25 then
    for v27, v28 in v25 do
        v26[v27] = v28
    end
end
v4["GL.Fire"] = v26
v4["GL.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["GL.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["GL.Open"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["GL.Wind"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v29 = {
    ["MaxVoices"] = 3
}
local v30 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = { 0.95, 1.05 }
}
if v29 then
    for v31, v32 in v29 do
        v30[v31] = v32
    end
end
v4["GL.ShellIn"] = v30
v4["GL.Close"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v33 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.05,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 150 }
}
local v34 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.9, 1.1 }
}
if v33 then
    for v35, v36 in v33 do
        v34[v35] = v36
    end
end
v4["Grenade.Bounce"] = v34
local v37 = {
    ["MaxVoices"] = 4,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 700 }
}
local v38 = {
    ["Volume"] = 0.95,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v37 then
    for v39, v40 in v37 do
        v38[v39] = v40
    end
end
v4["Grenade.Explode"] = v38
local v41 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 50, 1600 }
}
local v42 = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v41 then
    for v43, v44 in v41 do
        v42[v43] = v44
    end
end
v4["Grenade.Explode.Distant"] = v42
local v45 = {
    ["MaxVoices"] = 4,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 700 }
}
local v46 = {
    ["Volume"] = 0.95,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v45 then
    for v47, v48 in v45 do
        v46[v47] = v48
    end
end
v4["Frag.Explode"] = v46
local v49 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 250 }
}
local v50 = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v49 then
    for v51, v52 in v49 do
        v50[v51] = v52
    end
end
v4["Molotov.Shatter"] = v50
local v53 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 250 }
}
local v54 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v53 then
    for v55, v56 in v53 do
        v54[v55] = v56
    end
end
v4["Molotov.Ignite"] = v54
v4["Molotov.Light"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Grenade.Draw"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Grenade.Pin"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Grenade.Spoon"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Gadget.Throw"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Throw.Aim"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Heal.Equip"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Heal.Fire"] = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Heal.Inject"] = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Heal.Hit"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v57 = {
    ["MaxVoices"] = 1,
    ["MinGap"] = 0.1
}
local v58 = {
    ["Volume"] = 0.4,
    ["Pitch"] = nil,
    ["Group"] = "UI"
}
if v57 then
    for v59, v60 in v57 do
        v58[v59] = v60
    end
end
v4["Heal.Select"] = v58
v4["Flame.Ignite"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v3
}
local v61 = {
    ["RollOff"] = { 10, 300 }
}
local v62 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
if v61 then
    for v63, v64 in v61 do
        v62[v63] = v64
    end
end
v4["Flame.Loop"] = v62
v4["Flame.Stop"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v3
}
v4["Flame.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Flame.Valve"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Flame.Hiss"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Flame.Drum"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Flame.Empty"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v65 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.045,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 150 }
}
local v66 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.9, 1.1 }
}
if v65 then
    for v67, v68 in v65 do
        v66[v67] = v68
    end
end
v4["Worm.Hit"] = v66
local v69 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.04,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v70 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.9, 1.1 }
}
if v69 then
    for v71, v72 in v69 do
        v70[v71] = v72
    end
end
v4["Worm.Death"] = v70
local v73 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 120 }
}
local v74 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v73 then
    for v75, v76 in v73 do
        v74[v75] = v76
    end
end
v4["Worm.Burn"] = v74
local v77 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.06,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 150 }
}
local v78 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.9, 1.1 }
}
if v77 then
    for v79, v80 in v77 do
        v78[v79] = v80
    end
end
v4["Bullet.Miss"] = v78
local v81 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 220 }
}
local v82 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v81 then
    for v83, v84 in v81 do
        v82[v83] = v84
    end
end
v4["Ball.Form"] = v82
local v85 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 200 }
}
local v86 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Impacts"
}
if v85 then
    for v87, v88 in v85 do
        v86[v87] = v88
    end
end
v4["Ball.Roll"] = v86
local v89 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v90 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v89 then
    for v91, v92 in v89 do
        v90[v91] = v92
    end
end
v4["Ball.Catch"] = v90
local v93 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 12, 300 }
}
local v94 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.92, 1.05 }
}
if v93 then
    for v95, v96 in v93 do
        v94[v95] = v96
    end
end
v4["Ball.Burst"] = v94
local v97 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 12, 300 }
}
local v98 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.92, 1.05 }
}
if v97 then
    for v99, v100 in v97 do
        v98[v99] = v100
    end
end
v4["Ball.Crash"] = v98
local v101 = {
    ["MaxVoices"] = 2
}
local v102 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "UI",
    ["Pitch"] = { 0.98, 1.02 }
}
if v101 then
    for v103, v104 in v101 do
        v102[v103] = v104
    end
end
v4["UI.Switch"] = v102
local v105 = {
    ["MaxVoices"] = 1
}
local v106 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "UI"
}
if v105 then
    for v107, v108 in v105 do
        v106[v107] = v108
    end
end
v4["UI.ReloadDone"] = v106
local v109 = {
    ["MaxVoices"] = 2,
    ["MinGap"] = 0.15
}
local v110 = {
    ["Volume"] = 0.4,
    ["Pitch"] = nil,
    ["Group"] = "UI",
    ["Pitch"] = { 0.98, 1.02 }
}
if v109 then
    for v111, v112 in v109 do
        v110[v111] = v112
    end
end
v4["UI.LowAmmo"] = v110
local v113 = {
    ["MaxVoices"] = 1
}
local v114 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "UI"
}
if v113 then
    for v115, v116 in v113 do
        v114[v115] = v116
    end
end
v4["Menu.Open"] = v114
local v117 = {
    ["MaxVoices"] = 1
}
local v118 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "UI"
}
if v117 then
    for v119, v120 in v117 do
        v118[v119] = v120
    end
end
v4["Menu.Close"] = v118
local v121 = {
    ["MaxVoices"] = 2,
    ["MinGap"] = 0.04
}
local v122 = {
    ["Volume"] = 0.35,
    ["Pitch"] = nil,
    ["Group"] = "UI",
    ["Pitch"] = { 0.96, 1.04 }
}
if v121 then
    for v123, v124 in v121 do
        v122[v123] = v124
    end
end
v4["Menu.Hover"] = v122
local v125 = {
    ["MaxVoices"] = 2,
    ["MinGap"] = 0.05
}
local v126 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "UI",
    ["Pitch"] = { 0.97, 1.03 }
}
if v125 then
    for v127, v128 in v125 do
        v126[v127] = v128
    end
end
v4["Menu.Click"] = v126
local v129 = {
    ["MaxVoices"] = 2,
    ["MinGap"] = 0.06
}
local v130 = {
    ["Volume"] = 0.45,
    ["Pitch"] = nil,
    ["Group"] = "UI",
    ["Pitch"] = { 0.97, 1.03 }
}
if v129 then
    for v131, v132 in v129 do
        v130[v131] = v132
    end
end
v4["Menu.Tab"] = v130
local v133 = {
    ["MaxVoices"] = 1
}
local v134 = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "UI"
}
if v133 then
    for v135, v136 in v133 do
        v134[v135] = v136
    end
end
v4["Menu.Buy"] = v134
local v137 = {
    ["MaxVoices"] = 1,
    ["MinGap"] = 0.12
}
local v138 = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "UI",
    ["Pitch"] = { 0.98, 1.02 }
}
if v137 then
    for v139, v140 in v137 do
        v138[v139] = v140
    end
end
v4["Menu.Deny"] = v138
local v141 = {
    ["MaxVoices"] = 1
}
local v142 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "UI",
    ["Pitch"] = { 0.98, 1.02 }
}
if v141 then
    for v143, v144 in v141 do
        v142[v143] = v144
    end
end
v4["Menu.Equip"] = v142
local v145 = {
    ["MaxVoices"] = 5
}
local v146 = {
    ["Volume"] = 0.58,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v145 then
    for v147, v148 in v145 do
        v146[v147] = v148
    end
end
v4["Thompson.Fire"] = v146
v4["Thompson.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Thompson.Equip"] = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Thompson.MagOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Thompson.MagIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Thompson.Cock"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v149 = {
    ["MaxVoices"] = 5
}
local v150 = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v149 then
    for v151, v152 in v149 do
        v150[v151] = v152
    end
end
v4["P90.Fire"] = v150
v4["P90.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["P90.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["P90.MagOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["P90.MagIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["P90.Cock"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v153 = {
    ["MaxVoices"] = 5
}
local v154 = {
    ["Volume"] = 0.95,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v153 then
    for v155, v156 in v153 do
        v154[v155] = v156
    end
end
v4["MachinePistol.Fire"] = v154
v4["MachinePistol.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MachinePistol.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MachinePistol.Selector"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MachinePistol.MagOut"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MachinePistol.MagIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MachinePistol.SlideRelease"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v157 = {
    ["MaxVoices"] = 3
}
local v158 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v157 then
    for v159, v160 in v157 do
        v158[v159] = v160
    end
end
v4["Revolver.Fire"] = v158
v4["Revolver.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Revolver.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Revolver.CylinderOpen"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Revolver.Eject"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Revolver.SpeedloaderIn"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Revolver.CylinderClose"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Revolver.HammerCock"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v161 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 12, 400 }
}
local v162 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v161 then
    for v163, v164 in v161 do
        v162[v163] = v164
    end
end
v4["PumpShotgun.Fire"] = v162
v4["PumpShotgun.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["PumpShotgun.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v165 = {
    ["MaxVoices"] = 2
}
local v166 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v165 then
    for v167, v168 in v165 do
        v166[v167] = v168
    end
end
v4["PumpShotgun.PumpBack"] = v166
local v169 = {
    ["MaxVoices"] = 2
}
local v170 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v169 then
    for v171, v172 in v169 do
        v170[v171] = v172
    end
end
v4["PumpShotgun.PumpForward"] = v170
local v173 = {
    ["MaxVoices"] = 3
}
local v174 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = { 0.95, 1.05 }
}
if v173 then
    for v175, v176 in v173 do
        v174[v175] = v176
    end
end
v4["PumpShotgun.ShellIn"] = v174
local v177 = {
    ["MaxVoices"] = 4
}
local v178 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v177 then
    for v179, v180 in v177 do
        v178[v179] = v180
    end
end
v4["NailGun.Fire"] = v178
v4["NailGun.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["NailGun.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["NailGun.StripOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["NailGun.StripIn"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v181 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 20, 700 }
}
local v182 = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v181 then
    for v183, v184 in v181 do
        v182[v183] = v184
    end
end
v4["Barrett.Fire"] = v182
v4["Barrett.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Barrett.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Barrett.MagOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Barrett.MagIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Barrett.Charge"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v185 = {
    ["MaxVoices"] = 5,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 600 }
}
local v186 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v185 then
    for v187, v188 in v185 do
        v186[v187] = v188
    end
end
v4["M2Browning.Fire"] = v186
v4["M2Browning.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["M2Browning.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["M2Browning.CoverOpen"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["M2Browning.BeltIn"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["M2Browning.CoverClose"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v189 = {
    ["MaxVoices"] = 2
}
local v190 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v189 then
    for v191, v192 in v189 do
        v190[v191] = v192
    end
end
v4["M2Browning.Charge"] = v190
local v193 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 140 }
}
local v194 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v193 then
    for v195, v196 in v193 do
        v194[v195] = v196
    end
end
v4["M2.Deploy"] = v194
local v197 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 120 }
}
local v198 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v197 then
    for v199, v200 in v197 do
        v198[v199] = v200
    end
end
v4["M2.Pickup"] = v198
local v201 = {
    ["MaxVoices"] = 4,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 400 }
}
local v202 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v201 then
    for v203, v204 in v201 do
        v202[v203] = v204
    end
end
v4["ShardPistol.Fire"] = v202
v4["ShardPistol.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["ShardPistol.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["ShardPistol.CrystalOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["ShardPistol.CrystalIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v205 = {
    ["MaxVoices"] = 3,
    ["MinGap"] = 0.03,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v206 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.94, 1.08 }
}
if v205 then
    for v207, v208 in v205 do
        v206[v207] = v208
    end
end
v4["Shard.Split"] = v206
local v209 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 250 }
}
local v210 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
if v209 then
    for v211, v212 in v209 do
        v210[v211] = v212
    end
end
v4["Railgun.Charge"] = v210
local v213 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 20, 900 }
}
local v214 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v213 then
    for v215, v216 in v213 do
        v214[v215] = v216
    end
end
v4["Railgun.Fire"] = v214
v4["Railgun.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Railgun.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Railgun.SlugOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Railgun.SlugIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v217 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 300 }
}
local v218 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v3
}
if v217 then
    for v219, v220 in v217 do
        v218[v219] = v220
    end
end
v4["Cryo.Start"] = v218
local v221 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 300 }
}
local v222 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
if v221 then
    for v223, v224 in v221 do
        v222[v223] = v224
    end
end
v4["Cryo.Loop"] = v222
local v225 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 300 }
}
local v226 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v3
}
if v225 then
    for v227, v228 in v225 do
        v226[v227] = v228
    end
end
v4["Cryo.Stop"] = v226
v4["CryoCannon.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["CryoCannon.TankOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["CryoCannon.TankIn"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v229 = {
    ["MaxVoices"] = 3,
    ["MinGap"] = 0.05,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v230 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v229 then
    for v231, v232 in v229 do
        v230[v231] = v232
    end
end
v4["Cryo.Freeze"] = v230
local v233 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.03,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 250 }
}
local v234 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.93, 1.07 }
}
if v233 then
    for v235, v236 in v233 do
        v234[v235] = v236
    end
end
v4["Cryo.Shatter"] = v234
local v237 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 400 }
}
local v238 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v237 then
    for v239, v240 in v237 do
        v238[v239] = v240
    end
end
v4["Void.Fire"] = v238
local v241 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 250 }
}
local v242 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.97, 1.03 }
}
if v241 then
    for v243, v244 in v241 do
        v242[v243] = v244
    end
end
v4["Void.Open"] = v242
local v245 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 600 }
}
local v246 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v245 then
    for v247, v248 in v245 do
        v246[v247] = v248
    end
end
v4["Void.Implode"] = v246
v4["VoidPistol.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v249 = {
    ["MaxVoices"] = 1
}
local v250 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley"
}
if v249 then
    for v251, v252 in v249 do
        v250[v251] = v252
    end
end
v4["Void.Ready"] = v250
local v253 = {
    ["MaxVoices"] = 1
}
local v254 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley"
}
if v253 then
    for v255, v256 in v253 do
        v254[v255] = v256
    end
end
v4["Orbital.Lock"] = v254
local v257 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 40, 1500 }
}
local v258 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v257 then
    for v259, v260 in v257 do
        v258[v259] = v260
    end
end
v4["Orbital.Fire"] = v258
local v261 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 30, 1200 }
}
local v262 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
if v261 then
    for v263, v264 in v261 do
        v262[v263] = v264
    end
end
v4["Orbital.Loop"] = v262
v4["OrbitalLaser.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["OrbitalLaser.Click"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v265 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 90 }
}
local v266 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.94, 1.06 }
}
if v265 then
    for v267, v268 in v265 do
        v266[v267] = v268
    end
end
v4["Machete.Swing"] = v266
local v269 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.03,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 150 }
}
local v270 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.93, 1.07 }
}
if v269 then
    for v271, v272 in v269 do
        v270[v271] = v272
    end
end
v4["Machete.Hit"] = v270
local v273 = {
    ["MaxVoices"] = 3,
    ["MinGap"] = 0.05,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 150 }
}
local v274 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v273 then
    for v275, v276 in v273 do
        v274[v275] = v276
    end
end
v4["Machete.HitHard"] = v274
v4["Machete.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v277 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 600 }
}
local v278 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v277 then
    for v279, v280 in v277 do
        v278[v279] = v280
    end
end
v4["M72LAW.Fire"] = v278
v4["M72LAW.Extend"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["M72LAW.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v281 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 120 }
}
local v282 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v281 then
    for v283, v284 in v281 do
        v282[v283] = v284
    end
end
v4["M72LAW.Throw"] = v282
local v285 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 20, 900 }
}
local v286 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v285 then
    for v287, v288 in v285 do
        v286[v287] = v288
    end
end
v4["RecoillessRifle.Fire"] = v286
v4["RecoillessRifle.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RecoillessRifle.VenturiOpen"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RecoillessRifle.CaseOut"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RecoillessRifle.RoundIn"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["RecoillessRifle.VenturiClose"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v289 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v290 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
if v289 then
    for v291, v292 in v289 do
        v290[v291] = v292
    end
end
v4["Salt.Loop"] = v290
local v293 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v294 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v3
}
if v293 then
    for v295, v296 in v293 do
        v294[v295] = v296
    end
end
v4["Salt.Start"] = v294
local v297 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v298 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v3
}
if v297 then
    for v299, v300 in v297 do
        v298[v299] = v300
    end
end
v4["Salt.Stop"] = v298
v4["SaltThrower.Equip"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v301 = {
    ["MaxVoices"] = 2
}
local v302 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = { 0.95, 1.05 }
}
if v301 then
    for v303, v304 in v301 do
        v302[v303] = v304
    end
end
v4["SaltThrower.Pump"] = v302
local v305 = {
    ["MaxVoices"] = 4
}
local v306 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v305 then
    for v307, v308 in v305 do
        v306[v307] = v308
    end
end
v4["MarkedRifle.Fire"] = v306
v4["MarkedRifle.Dry"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MarkedRifle.Equip"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MarkedRifle.MagOut"] = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MarkedRifle.MagIn"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["MarkedRifle.Cock"] = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v309 = {
    ["MaxVoices"] = 5
}
local v310 = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v309 then
    for v311, v312 in v309 do
        v310[v311] = v312
    end
end
v4["ChainCarbine.Fire"] = v310
v4["ChainCarbine.Dry"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["ChainCarbine.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["ChainCarbine.CellOut"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["ChainCarbine.CellIn"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["ChainCarbine.Slap"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v313 = {
    ["MaxVoices"] = 6
}
local v314 = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v313 then
    for v315, v316 in v313 do
        v314[v315] = v316
    end
end
v4["LaserPistol.Fire"] = v314
v4["LaserPistol.Dry"] = {
    ["Volume"] = 0.95,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["LaserPistol.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v317 = {
    ["MaxVoices"] = 1
}
local v318 = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v317 then
    for v319, v320 in v317 do
        v318[v319] = v320
    end
end
v4["LaserPistol.Vent"] = v318
local v321 = {
    ["MaxVoices"] = 1
}
local v322 = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v321 then
    for v323, v324 in v321 do
        v322[v323] = v324
    end
end
v4["LaserPistol.VentShut"] = v322
local v325 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v326 = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v325 then
    for v327, v328 in v325 do
        v326[v327] = v328
    end
end
v4["Blowpipe.Fire"] = v326
v4["Blowpipe.Equip"] = {
    ["Volume"] = 1.05,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Blowpipe.DartDraw"] = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["Blowpipe.DartIn"] = {
    ["Volume"] = 1.2,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v329 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 250 }
}
local v330 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v329 then
    for v331, v332 in v329 do
        v330[v331] = v332
    end
end
v4["Blowpipe.Burst"] = v330
local v333 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 250 }
}
local v334 = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v333 then
    for v335, v336 in v333 do
        v334[v335] = v336
    end
end
v4["PlasmaSpike.Fire"] = v334
v4["PlasmaSpike.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["PlasmaSpike.MagOut"] = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["PlasmaSpike.MagIn"] = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["PlasmaSpike.Chamber"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v337 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.03,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v338 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v337 then
    for v339, v340 in v337 do
        v338[v339] = v340
    end
end
v4["PlasmaSpike.Stick"] = v338
local v341 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 500 }
}
local v342 = {
    ["Volume"] = 1.4,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v341 then
    for v343, v344 in v341 do
        v342[v343] = v344
    end
end
v4["PlasmaSpike.Boom"] = v342
local v345 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 120 }
}
local v346 = {
    ["Volume"] = 0.95,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.94, 1.06 }
}
if v345 then
    for v347, v348 in v345 do
        v346[v347] = v348
    end
end
v4["Hammer.Swing"] = v346
local v349 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 500 }
}
local v350 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v349 then
    for v351, v352 in v349 do
        v350[v351] = v352
    end
end
v4["Hammer.Slam"] = v350
local v353 = {
    ["MaxVoices"] = 1
}
local v354 = {
    ["Volume"] = 0.45,
    ["Pitch"] = nil,
    ["Group"] = "Foley"
}
if v353 then
    for v355, v356 in v353 do
        v354[v355] = v356
    end
end
v4["Hammer.Charge"] = v354
v4["Hammer.Equip"] = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v357 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 250 }
}
local v358 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v357 then
    for v359, v360 in v357 do
        v358[v359] = v360
    end
end
v4["OrbExpeller.Fire"] = v358
v4["OrbExpeller.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["OrbExpeller.LidOpen"] = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["OrbExpeller.LidShut"] = {
    ["Volume"] = 0.95,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
v4["OrbExpeller.Pour"] = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v361 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.04,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v362 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.92, 1.08 }
}
if v361 then
    for v363, v364 in v361 do
        v362[v363] = v364
    end
end
v4["Orb.Zap"] = v362
v4["Ion.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v365 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 20, 600 }
}
local v366 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
if v365 then
    for v367, v368 in v365 do
        v366[v367] = v368
    end
end
v4["Ion.Charge"] = v366
local v369 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 20, 600 }
}
local v370 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Weapons"
}
if v369 then
    for v371, v372 in v369 do
        v370[v371] = v372
    end
end
v4["Ion.Loop"] = v370
local v373 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 30, 1200 }
}
local v374 = {
    ["Volume"] = 1.25,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.97, 1.03 }
}
if v373 then
    for v375, v376 in v373 do
        v374[v375] = v376
    end
end
v4["Ion.Fire"] = v374
v4["Shield.Equip"] = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v377 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 250 }
}
local v378 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v377 then
    for v379, v380 in v377 do
        v378[v379] = v380
    end
end
v4["Shield.Up"] = v378
local v381 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 250 }
}
local v382 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v381 then
    for v383, v384 in v381 do
        v382[v383] = v384
    end
end
v4["Shield.Down"] = v382
v4["Pylon.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v385 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 300 }
}
local v386 = {
    ["Volume"] = 1.05,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.05 }
}
if v385 then
    for v387, v388 in v385 do
        v386[v387] = v388
    end
end
v4["Pylon.Plant"] = v386
local v389 = {
    ["MaxVoices"] = 4,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 120 }
}
local v390 = {
    ["Volume"] = 0.5,
    ["Pitch"] = nil,
    ["Group"] = "Impacts"
}
if v389 then
    for v391, v392 in v389 do
        v390[v391] = v392
    end
end
v4["Pylon.Hum"] = v390
local v393 = {
    ["MaxVoices"] = 4,
    ["MinGap"] = 0.04,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v394 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.92, 1.08 }
}
if v393 then
    for v395, v396 in v393 do
        v394[v395] = v396
    end
end
v4["Pylon.Zap"] = v394
v4["Drone.Equip"] = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v397 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v398 = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v397 then
    for v399, v400 in v397 do
        v398[v399] = v400
    end
end
v4["Drone.Up"] = v398
local v401 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 6, 150 }
}
local v402 = {
    ["Volume"] = 0.2,
    ["Pitch"] = nil,
    ["Group"] = "Impacts"
}
if v401 then
    for v403, v404 in v401 do
        v402[v403] = v404
    end
end
v4["Drone.Loop"] = v402
local v405 = {
    ["MaxVoices"] = 4,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v406 = {
    ["Volume"] = 0.55,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = v2
}
if v405 then
    for v407, v408 in v405 do
        v406[v407] = v408
    end
end
v4["Drone.Fire"] = v406
v4["Airstrike.Equip"] = {
    ["Volume"] = 0.6,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v409 = {
    ["MaxVoices"] = 1
}
local v410 = {
    ["Volume"] = 1.2,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
if v409 then
    for v411, v412 in v409 do
        v410[v411] = v412
    end
end
v4["Airstrike.Mark"] = v410
local v413 = {
    ["MaxVoices"] = 1,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 300 }
}
local v414 = {
    ["Volume"] = 1.15,
    ["Pitch"] = nil,
    ["Group"] = "Foley"
}
if v413 then
    for v415, v416 in v413 do
        v414[v415] = v416
    end
end
v4["Airstrike.Call"] = v414
local v417 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 60, 2000 }
}
local v418 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts"
}
if v417 then
    for v419, v420 in v417 do
        v418[v419] = v420
    end
end
v4["Jet.Flyby"] = v418
local v421 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 300 }
}
local v422 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = v3
}
if v421 then
    for v423, v424 in v421 do
        v422[v423] = v424
    end
end
v4["Thumper.Plant"] = v422
local v425 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 400 }
}
local v426 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.94, 1.04 }
}
if v425 then
    for v427, v428 in v425 do
        v426[v427] = v428
    end
end
v4["Thumper.Pound"] = v426
local v429 = {
    ["MaxVoices"] = 1,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 250 }
}
local v430 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Impacts"
}
if v429 then
    for v431, v432 in v429 do
        v430[v431] = v432
    end
end
v4["Thumper.Stop"] = v430
v4["Thumper.Equip"] = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v433 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v434 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Weapons",
    ["Pitch"] = { 0.96, 1.04 }
}
if v433 then
    for v435, v436 in v433 do
        v434[v435] = v436
    end
end
v4["Grapple.Fire"] = v434
local v437 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 150 }
}
local v438 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = { 0.97, 1.03 }
}
if v437 then
    for v439, v440 in v437 do
        v438[v439] = v440
    end
end
v4["Grapple.Reel"] = v438
local v441 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 8, 200 }
}
local v442 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.94, 1.06 }
}
if v441 then
    for v443, v444 in v441 do
        v442[v443] = v444
    end
end
v4["Grapple.Hit"] = v442
v4["GrapplePistol.Equip"] = {
    ["Volume"] = 0.65,
    ["Pitch"] = nil,
    ["Group"] = "Foley",
    ["Pitch"] = v3
}
local v445 = {
    ["MaxVoices"] = 1
}
local v446 = {
    ["Volume"] = 0.85,
    ["Pitch"] = nil,
    ["Group"] = "Events"
}
if v445 then
    for v447, v448 in v445 do
        v446[v447] = v448
    end
end
v4["Round.Start"] = v446
local v449 = {
    ["MaxVoices"] = 1
}
local v450 = {
    ["Volume"] = 0.8,
    ["Pitch"] = nil,
    ["Group"] = "Events"
}
if v449 then
    for v451, v452 in v449 do
        v450[v451] = v452
    end
end
v4["Wave.Start"] = v450
local v453 = {
    ["MaxVoices"] = 1
}
local v454 = {
    ["Volume"] = 0.7,
    ["Pitch"] = nil,
    ["Group"] = "Events"
}
if v453 then
    for v455, v456 in v453 do
        v454[v455] = v456
    end
end
v4["Wave.Clear"] = v454
local v457 = {
    ["MaxVoices"] = 1
}
local v458 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Events"
}
if v457 then
    for v459, v460 in v457 do
        v458[v459] = v460
    end
end
v4["Surge.Warn"] = v458
local v461 = {
    ["MaxVoices"] = 1,
    ["RollOff"] = nil,
    ["RollOff"] = { 60, 1200 }
}
local v462 = {
    ["Volume"] = 0.75,
    ["Pitch"] = nil,
    ["Group"] = "Events"
}
if v461 then
    for v463, v464 in v461 do
        v462[v463] = v464
    end
end
v4["Final.Siren"] = v462
local v465 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 25, 500 }
}
local v466 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts"
}
if v465 then
    for v467, v468 in v465 do
        v466[v467] = v468
    end
end
v4["Copter.Rotor"] = v466
local v469 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 20, 600 }
}
local v470 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.95, 1.03 }
}
if v469 then
    for v471, v472 in v469 do
        v470[v471] = v472
    end
end
v4["Copter.Crash"] = v470
local v473 = {
    ["MaxVoices"] = 2,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 260 }
}
local v474 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.94, 1.06 }
}
if v473 then
    for v475, v476 in v473 do
        v474[v475] = v476
    end
end
v4["Snake.Form"] = v474
local v477 = {
    ["MaxVoices"] = 3,
    ["RollOff"] = nil,
    ["RollOff"] = { 10, 260 }
}
local v478 = {
    ["Volume"] = 0.9,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.92, 1.08 }
}
if v477 then
    for v479, v480 in v477 do
        v478[v479] = v480
    end
end
v4["Spitter.Emerge"] = v478
local v481 = {
    ["MaxVoices"] = 1,
    ["RollOff"] = nil,
    ["RollOff"] = { 15, 450 }
}
local v482 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Impacts",
    ["Pitch"] = { 0.96, 1.04 }
}
if v481 then
    for v483, v484 in v481 do
        v482[v483] = v484
    end
end
v4["Burrower.Roar"] = v482
local v485 = {
    ["MaxVoices"] = 2
}
local v486 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Music"
}
if v485 then
    for v487, v488 in v485 do
        v486[v487] = v488
    end
end
v4["Music.Menu"] = v486
local v489 = {
    ["MaxVoices"] = 2
}
local v490 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Music"
}
if v489 then
    for v491, v492 in v489 do
        v490[v491] = v492
    end
end
v4["Music.Calm"] = v490
local v493 = {
    ["MaxVoices"] = 2
}
local v494 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Music"
}
if v493 then
    for v495, v496 in v493 do
        v494[v495] = v496
    end
end
v4["Music.Surge"] = v494
local v497 = {
    ["MaxVoices"] = 2
}
local v498 = {
    ["Volume"] = 1,
    ["Pitch"] = nil,
    ["Group"] = "Music"
}
if v497 then
    for v499, v500 in v497 do
        v498[v499] = v500
    end
end
v4["Music.Final"] = v498
local v501 = {
    ["MaxVoices"] = 1
}
local v502 = {
    ["Volume"] = 1.1,
    ["Pitch"] = nil,
    ["Group"] = "Music"
}
if v501 then
    for v503, v504 in v501 do
        v502[v503] = v504
    end
end
v4["Music.Win"] = v502
local v505 = {
    ["MaxVoices"] = 1
}
local v506 = {
    ["Volume"] = 1.1,
    ["Pitch"] = nil,
    ["Group"] = "Music"
}
if v505 then
    for v507, v508 in v505 do
        v506[v507] = v508
    end
end
v4["Music.Lose"] = v506
v1.Cues = v4
v1.Aliases = {
    ["Flyer.Shriek"] = "Burrower.Roar",
    ["Guard.Roar"] = "Burrower.Roar",
    ["Boss.Roar"] = "Burrower.Roar",
    ["IncendiaryDMR.Fire"] = "MarkedRifle.Fire",
    ["IncendiaryDMR.Dry"] = "MarkedRifle.Dry",
    ["IncendiaryDMR.Equip"] = "MarkedRifle.Equip",
    ["IncendiaryDMR.MagOut"] = "MarkedRifle.MagOut",
    ["IncendiaryDMR.MagIn"] = "MarkedRifle.MagIn",
    ["IncendiaryDMR.Cock"] = "MarkedRifle.Cock",
    ["IncendiaryDMR.Ignite"] = "Molotov.Ignite",
    ["Prism.Equip"] = "Pylon.Equip",
    ["Prism.Plant"] = "Pylon.Plant",
    ["Prism.Rise"] = "Shield.Up",
    ["Prism.Fold"] = "Shield.Down",
    ["Prism.Split"] = "Shard.Split",
    ["PowerBow.Equip"] = "Blowpipe.Equip",
    ["PowerBow.Draw"] = "Grapple.Reel",
    ["PowerBow.Full"] = "PlasmaSpike.Chamber",
    ["PowerBow.Fire"] = "Grapple.Fire",
    ["PowerBow.Nock"] = "Blowpipe.DartIn",
    ["PowerBow.Quiver"] = "Blowpipe.DartDraw",
    ["PowerBow.Stick"] = "PlasmaSpike.Stick",
    ["PowerBow.Thread"] = "Pylon.Zap",
    ["PowerBow.Hum"] = "Pylon.Hum",
    ["PowerBow.Cut"] = "Machete.Hit",
    ["PowerBow.Snap"] = "Grapple.Hit",
    ["AkimboPistols.Fire"] = "Glock.Fire",
    ["AkimboPistols.Dry"] = "Glock.Dry",
    ["AkimboPistols.Equip"] = "Glock.Equip",
    ["AkimboPistols.MagOut"] = "Glock.MagOut",
    ["AkimboPistols.MagIn"] = "Glock.MagIn",
    ["AkimboPistols.SlideRelease"] = "Glock.SlideRelease",
    ["TwinRifle.Fire"] = "AK.Fire",
    ["TwinRifle.Dry"] = "MarkedRifle.Dry",
    ["TwinRifle.Equip"] = "MarkedRifle.Equip",
    ["TwinRifle.MagOut"] = "MarkedRifle.MagOut",
    ["TwinRifle.MagIn"] = "MarkedRifle.MagIn",
    ["TwinRifle.Cock"] = "MarkedRifle.Cock",
    ["Redline.Fire"] = "MachinePistol.Fire",
    ["Redline.Rev"] = "Minigun.SpinLoop",
    ["Redline.Dry"] = "MarkedRifle.Dry",
    ["Redline.Equip"] = "MarkedRifle.Equip",
    ["Redline.MagOut"] = "MarkedRifle.MagOut",
    ["Redline.MagIn"] = "MarkedRifle.MagIn",
    ["Redline.Cock"] = "MarkedRifle.Cock",
    ["VulcanCannon.Equip"] = "Minigun.Equip",
    ["VulcanCannon.Spin"] = "Minigun.SpinLoop",
    ["VulcanCannon.Fire"] = "M2Browning.Fire",
    ["VulcanCannon.Tail"] = "Minigun.FireTail",
    ["VulcanCannon.Burst"] = "Grenade.Explode",
    ["VulcanCannon.Vent"] = "LaserPistol.Vent",
    ["VulcanCannon.VentShut"] = "LaserPistol.VentShut",
    ["RiotShield.Equip"] = "Shield.Equip",
    ["RiotShield.Open"] = "Minigun.CoverOpen",
    ["RiotShield.Close"] = "Minigun.CoverClose",
    ["RiotShield.Block"] = "Machete.HitHard",
    ["RiotShield.Shove"] = "Hammer.Swing",
    ["RiotShield.Hit"] = "Machete.HitHard",
    ["RiotShield.Bash"] = "Hammer.Slam",
    ["RiotShield.Break"] = "Shield.Down",
    ["RiotShield.Ready"] = "PlasmaSpike.Chamber",
    ["Hydra.Fire"] = "Thompson.Fire",
    ["Hydra.Dry"] = "Barrett.Dry",
    ["Hydra.Equip"] = "Minigun.Equip",
    ["Hydra.DrumOut"] = "ChainCarbine.CellOut",
    ["Hydra.DrumIn"] = "ChainCarbine.CellIn",
    ["Hydra.Head"] = "NailGun.Fire",
    ["Hydra.Grow"] = "Minigun.CoverOpen",
    ["Hydra.Fold"] = "Minigun.CoverClose",
    ["SawLauncher.Equip"] = "Minigun.Equip",
    ["SawLauncher.Spin"] = "Minigun.SpinLoop",
    ["SawLauncher.Fire"] = "NailGun.Fire",
    ["SawLauncher.Whoosh"] = "Machete.Swing",
    ["SawLauncher.Cut"] = "Machete.Hit",
    ["SawLauncher.Bounce"] = "Machete.HitHard",
    ["SawLauncher.Latch"] = "Minigun.CoverOpen",
    ["SawLauncher.DrumOut"] = "Minigun.BeltDrop",
    ["SawLauncher.DrumIn"] = "Minigun.CoverClose",
    ["StickyPistol.Equip"] = "GrapplePistol.Equip",
    ["StickyPistol.Fire"] = "Grapple.Fire",
    ["StickyPistol.Stick"] = "PlasmaSpike.Stick",
    ["StickyPistol.Boom"] = "Grenade.Explode",
    ["StickyPistol.Click"] = "OrbitalLaser.Click",
    ["StickyPistol.CapOpen"] = "OrbExpeller.LidOpen",
    ["StickyPistol.Pour"] = "OrbExpeller.Pour",
    ["StickyPistol.CapShut"] = "OrbExpeller.LidShut",
    ["StickyPistol.Dry"] = "Glock.Dry",
    ["LeafBlower.Equip"] = "Flame.Equip",
    ["LeafBlower.PullStart"] = "PumpShotgun.PumpBack",
    ["Blower.Start"] = "Cryo.Start",
    ["Blower.Loop"] = "Minigun.SpinLoop",
    ["Blower.Stop"] = "Cryo.Stop",
    ["TarSprayer.Equip"] = "SaltThrower.Equip",
    ["TarSprayer.Pump"] = "SaltThrower.Pump",
    ["Tar.Start"] = "Salt.Start",
    ["Tar.Loop"] = "Salt.Loop",
    ["Tar.Stop"] = "Salt.Stop",
    ["Tar.Splat"] = "PlasmaSpike.Stick",
    ["Tar.Ignite"] = "Molotov.Ignite",
    ["SaltRing.Equip"] = "Heal.Equip",
    ["SaltRing.Start"] = "Salt.Start",
    ["SaltRing.Loop"] = "Salt.Loop",
    ["SaltRing.Stop"] = "Salt.Stop",
    ["SaltRing.Sting"] = "Salt.Stop",
    ["FrostVent.Blast"] = "Cryo.Start",
    ["FrostVent.Boom"] = "Thumper.Pound",
    ["FrostVent.Hum"] = "Minigun.SpinLoop",
    ["FrostVent.Shutters"] = "M2.Deploy"
}
return v1
