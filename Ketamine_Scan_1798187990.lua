local v_u_1 = {
    ["Rarities"] = {
        "Common",
        "Uncommon",
        "Rare",
        "Epic",
        "Legendary",
        "Mythic"
    },
    ["RarityRank"] = {}
}
for v2, v3 in v_u_1.Rarities do
    v_u_1.RarityRank[v3] = v2
end
v_u_1.Slots = {
    "Primary",
    "Secondary",
    "Special",
    "Gadget"
}
v_u_1.HotbarOrder = {
    ["Primary"] = 1,
    ["Secondary"] = 2,
    ["Special"] = 3,
    ["Gadget"] = 4
}
v_u_1.Starter = {
    ["Primary"] = "",
    ["Secondary"] = "Glock",
    ["Special"] = "",
    ["Gadget"] = ""
}
v_u_1.BuildingsOn = true
if v_u_1.BuildingsOn then
    local v4 = v_u_1.Slots
    table.insert(v4, "Building")
    v_u_1.HotbarOrder.Building = 5
    v_u_1.Starter.Building = ""
end
v_u_1.BuildingPlaced = "BuildingPlaced"
v_u_1.Weapons = {
    {
        ["Id"] = "AK",
        ["Slot"] = "Primary",
        ["Rarity"] = "Rare",
        ["Price"] = 2200,
        ["Blurb"] = "Two hits kill a worm. The worm-pile workhorse.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "1" },
            { "Fire rate", "{rate:FireInterval} / s", "0.35" },
            { "Magazine", "{MagSize}", "0.3" },
            { "Reload", "{ReloadTime} s", "0.55" }
        }
    },
    {
        ["Id"] = "Minigun",
        ["Pass"] = "FrostFallout",
        ["Slot"] = "Primary",
        ["Rarity"] = "Legendary",
        ["Price"] = 12500,
        ["Blurb"] = "Spins up, then shreds. You walk slowly while the barrels turn.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.4" },
            { "Fire rate", "{rate:FireInterval} / s", "1" },
            { "Magazine", "{MagSize}", "1" },
            { "Reload", "{ReloadTime} s", "0.2" }
        }
    },
    {
        ["Id"] = "Glock",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Common",
        ["Price"] = 0,
        ["Blurb"] = "Fast to reload, always ready.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.7" },
            { "Fire rate", "{rate:FireInterval} / s", "0.27" },
            { "Magazine", "{MagSize}", "0.15" },
            { "Reload", "{ReloadTime} s", "1" }
        }
    },
    {
        ["Id"] = "Uzi",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Uncommon",
        ["Price"] = 900,
        ["Blurb"] = "A sidearm that sprays. Big magazine for its size.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.68" },
            { "Fire rate", "{rate:FireInterval} / s", "0.47" },
            { "Magazine", "{MagSize}", "0.32" },
            { "Reload", "{ReloadTime} s", "0.8" }
        }
    },
    {
        ["Id"] = "RPG",
        ["Slot"] = "Special",
        ["Rarity"] = "Rare",
        ["Price"] = 1200,
        ["Blurb"] = "Flings everything within 20 studs and breaks worm balls apart.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{BlastDamage} within {BlastDamageRadius} studs", "0.6" },
            { "Fire rate", "One rocket", "0.1" },
            { "Knockback", "{BlastRadius} studs", "1" },
            { "Reload", "{ReloadTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "Flamethrower",
        ["Slot"] = "Special",
        ["Rarity"] = "Legendary",
        ["Price"] = 10000,
        ["Blurb"] = "Burns every worm in the cone, and burns worms off balls and snakes.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} / {HitInterval} s, cone", "0.8" },
            { "Range", "{Range} studs", "0.45" },
            { "Fuel", "{d1:FuelMax/FuelPerSecond} s", "0.5" },
            { "Reload", "{ReloadTime} s", "0.35" }
        }
    },
    {
        ["Id"] = "GrenadeLauncher",
        ["Slot"] = "Special",
        ["Rarity"] = "Legendary",
        ["Price"] = 7500,
        ["Blurb"] = "Six grenades that bounce, roll and pop worm piles apart. Lob them over hills.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{BlastDamage} within {BlastDamageRadius} studs", "0.4" },
            { "Fire rate", "{Rounds} shots", "0.45" },
            { "Knockback", "{BlastRadius} studs", "0.45" },
            { "Reload", "{ReloadTime} s", "0.3" }
        }
    },
    {
        ["Id"] = "Blueprint",
        ["Slot"] = "Special",
        ["Rarity"] = "Uncommon",
        ["Price"] = 350,
        ["Blurb"] = "Build defenses to hold the swarm back. Kill worms to earn the points to build them.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Builds", "Defenses", "0.6" },
            { "Points", "2 per kill", "0.5" },
            { "Assists", "1 point", "0.3" },
            { "Lasts", "Until used or chewed up", "0.5" }
        }
    },
    {
        ["Id"] = "PumpShotgun",
        ["Slot"] = "Primary",
        ["Rarity"] = "Common",
        ["Price"] = 250,
        ["Blurb"] = "Eight pellets a shot, pumped between shots. Wipes out what\'s right in front of you.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Pellets} pellets x {Damage}", "0.9" },
            { "Fire rate", "{rate:FireInterval} / s", "0.05" },
            { "Shells", "{MagSize}", "0.06" },
            { "Reload", "{ReloadTime} s a shell", "0.6" }
        }
    },
    {
        ["Id"] = "Thompson",
        ["Slot"] = "Primary",
        ["Rarity"] = "Common",
        ["Price"] = 10,
        ["Blurb"] = "Heavy .45 bullet hose. Steady and easy to control.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.8" },
            { "Fire rate", "{rate:FireInterval} / s", "0.41" },
            { "Magazine", "{MagSize}", "0.3" },
            { "Reload", "{ReloadTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "P90",
        ["Slot"] = "Primary",
        ["Rarity"] = "Uncommon",
        ["Price"] = 1200,
        ["Blurb"] = "Fifty rounds on top and almost no recoil. Hold a doorway longer.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.56" },
            { "Fire rate", "{rate:FireInterval} / s", "0.52" },
            { "Magazine", "{MagSize}", "0.5" },
            { "Reload", "{ReloadTime} s", "0.45" }
        }
    },
    {
        ["Id"] = "NailGun",
        ["Slot"] = "Primary",
        ["Rarity"] = "Uncommon",
        ["Price"] = 600,
        ["Blurb"] = "Nails pin worms in place. A row of pinned worms holds back the rest.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.6" },
            { "Fire rate", "{rate:FireInterval} / s", "0.52" },
            { "Nails", "{MagSize}", "0.6" },
            { "Pins", "{Pin} s", "0.5" }
        }
    },
    {
        ["Id"] = "Barrett",
        ["Slot"] = "Primary",
        ["Rarity"] = "Epic",
        ["Price"] = 8500,
        ["Blurb"] = "A .50 round through every worm in the line. Breaks worm balls apart.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage}, pierces all", "1" },
            { "Fire rate", "{rate:FireInterval} / s", "0.05" },
            { "Magazine", "{MagSize}", "0.1" },
            { "Reload", "{ReloadTime} s", "0.3" }
        }
    },
    {
        ["Id"] = "CryoCannon",
        ["Slot"] = "Special",
        ["Rarity"] = "Legendary",
        ["Price"] = 13500,
        ["Blurb"] = "Freezes worms solid: every hit stops them dead for a second.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} / {HitInterval} s, cone", "0.7" },
            { "Freeze", "{FreezeTime} s per hit", "0.6" },
            { "Tank", "{d1:MaxAmmo/PerSecond} s", "0.6" },
            { "Reload", "{ReloadTime} s", "0.3" }
        }
    },
    {
        ["Id"] = "Revolver",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Common",
        ["Price"] = 100,
        ["Blurb"] = "A .44 Magnum. One shot, one worm.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "1" },
            { "Fire rate", "{rate:FireInterval} / s", "0.09" },
            { "Cylinder", "{MagSize}", "0.06" },
            { "Reload", "{ReloadTime} s", "0.45" }
        }
    },
    {
        ["Id"] = "Machete",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Common",
        ["Price"] = 250,
        ["Blurb"] = "A sweep that cuts every worm in front of you, cuts snakes, and never reloads.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage}, sweep", "0.75" },
            { "Swings", "{rate:Interval} / s", "0.3" },
            { "Reach", "{Reach} studs", "0.3" },
            { "Ammo", "None needed", "1" }
        }
    },
    {
        ["Id"] = "MachinePistol",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Uncommon",
        ["Price"] = 500,
        ["Blurb"] = "A full-auto Beretta with a fold-down front grip. Empties in about a second.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.6" },
            { "Fire rate", "{rate:FireInterval} / s", "0.62" },
            { "Magazine", "{MagSize}", "0.2" },
            { "Reload", "{ReloadTime} s", "0.88" }
        }
    },
    {
        ["Id"] = "GrapplePistol",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Rare",
        ["Price"] = 1500,
        ["Blurb"] = "Fire a hook up to 100 studs and get pulled to it. Hook a cliff face and it boosts you up onto the ledge. Tall roofs are out of reach.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Range", "{Range} studs", "1" },
            { "Pull", "Fast", "0.8" },
            { "Shots", "{MaxAmmo}", "0.1" },
            { "Recharge", "{Recharge} s", "0.6" }
        }
    },
    {
        ["Id"] = "ShardPistol",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Rare",
        ["Price"] = 2500,
        ["Blurb"] = "Crystal shards. Every hit splits into three more.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "1" },
            { "Fire rate", "{rate:FireInterval} / s", "0.17" },
            { "Magazine", "{MagSize}", "0.15" },
            { "Splits", "{Split.Count} x {Split.Damage}", "0.6" }
        }
    },
    {
        ["Id"] = "VoidPistol",
        ["Pass"] = "Void",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Legendary",
        ["Price"] = 15000,
        ["Blurb"] = "Opens a little black hole that drags worms in, then implodes.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Pull", "{PullRadius} studs, {PullTime} s", "0.7" },
            { "Implode", "Kills worms, half a thick worm", "0.8" },
            { "Shots", "{MaxAmmo}", "0.1" },
            { "Recharge", "{Recharge} s", "0.4" }
        }
    },
    {
        ["Id"] = "M72LAW",
        ["Slot"] = "Special",
        ["Rarity"] = "Common",
        ["Price"] = 50,
        ["Blurb"] = "One rocket, then throw the tube away. A new one is ready after 30 s.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{BlastDamage} within {BlastDamageRadius} studs", "0.55" },
            { "Knockback", "{BlastRadius} studs", "0.8" },
            { "Rockets", "{MaxAmmo}", "0.1" },
            { "New tube", "{Recharge} s", "0.1" }
        }
    },
    {
        ["Id"] = "SaltThrower",
        ["Slot"] = "Special",
        ["Rarity"] = "Common",
        ["Price"] = 150,
        ["Blurb"] = "Worms hate salt. Sprays a wide fan that hurts and slows everything in it.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} / {HitInterval} s, cone", "0.4" },
            { "Slow", "{less:Slow}% for {SlowTime} s", "0.6" },
            { "Tank", "{d1:MaxAmmo/PerSecond} s", "0.6" },
            { "Pump", "{ReloadTime} s", "0.55" }
        }
    },
    {
        ["Id"] = "RecoillessRifle",
        ["Slot"] = "Special",
        ["Rarity"] = "Epic",
        ["Price"] = 2800,
        ["Blurb"] = "HE shells that fling everything, or flechettes that shred a crowd.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{BlastDamage} within {BlastDamageRadius} studs", "0.7" },
            { "Knockback", "{BlastRadius} studs", "0.9" },
            { "Flechettes", "{Flechettes} x {FlechetteDamage}", "0.8" },
            { "Reload", "{ReloadTime} s", "0.35" }
        }
    },
    {
        ["Id"] = "M2Browning",
        ["Slot"] = "Primary",
        ["Rarity"] = "Epic",
        ["Price"] = 5500,
        ["Blurb"] = "Set it up, then hold the line. Every round goes through three worms.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage}, pierces {Pierce}", "0.9" },
            { "Fire rate", "{rate:FireInterval} / s", "0.31" },
            { "Belt", "Infinite", "1" },
            { "Set up", "{DeployTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "Railgun",
        ["Slot"] = "Special",
        ["Rarity"] = "Epic",
        ["Price"] = 5500,
        ["Blurb"] = "Charges up, then one slug goes through everything in the line, worm balls too.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage}, pierces all", "1" },
            { "Charge", "{ChargeTime} s", "0.4" },
            { "Slugs", "{MagSize}", "0.05" },
            { "Reload", "{ReloadTime} s", "0.3" }
        }
    },
    {
        ["Id"] = "Thumper",
        ["Slot"] = "Special",
        ["Rarity"] = "Epic",
        ["Price"] = 4000,
        ["Blurb"] = "Plant it and it pounds the ground: stuns worms and drags burrowers up.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Pulse", "{PulseDamage} + stun, {PulseRadius} studs", "0.6" },
            { "Every", "{PulseEvery} s for {Life} s", "0.5" },
            { "Burrowers", "Forced up", "1" },
            { "Recharge", "{Recharge} s", "0.2" }
        }
    },
    {
        ["Id"] = "OrbitalLaser",
        ["Pass"] = "AirSupport",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Legendary",
        ["Price"] = 15000,
        ["Blurb"] = "Mark a spot and a beam comes down from orbit. Keep lasing to steer it.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} / {HitInterval} s", "1" },
            { "Beam", "{BeamTime} s", "0.6" },
            { "Radius", "{Radius} studs", "0.4" },
            { "Recharge", "{Recharge} s", "0.1" }
        }
    },
    {
        ["Id"] = "Grenade",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Common",
        ["Price"] = 100,
        ["Blurb"] = "Pull the pin and throw. It bounces, rolls and goes off a couple of seconds later.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{BlastDamage} within {BlastDamageRadius} studs", "1" },
            { "Knockback", "{BlastRadius} studs", "0.75" },
            { "Fuse", "{FuseTime} s", "0.5" },
            { "Recharge", "{Recharge} s", "0.45" }
        }
    },
    {
        ["Id"] = "Molotov",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Uncommon",
        ["Price"] = 300,
        ["Blurb"] = "Breaks on whatever it hits and sets the ground on fire. Worms that crawl through burn.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Burn", "{FireDamage} / {FireInterval} s", "0.5" },
            { "Pool", "{FireRadius} studs, {FireTime} s", "0.6" },
            { "Uses", "{MaxAmmo}", "0.1" },
            { "Recharge", "{Recharge} s", "0.4" }
        }
    },
    {
        ["Id"] = "HealPistol",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Uncommon",
        ["Price"] = 2000,
        ["Blurb"] = "A healing dart. Heal yourself, or patch up a hurt teammate.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Heal", "{Heal} over {HealTime} s", "0.6" },
            { "Range", "{Range} studs", "0.8" },
            { "Darts", "{MaxAmmo}", "0.1" },
            { "Recharge", "{Recharge} s", "0.35" }
        }
    },
    {
        ["Id"] = "DoubleAmmo",
        ["Slot"] = "Gadget",
        ["Kind"] = "Passive",
        ["Rarity"] = "Uncommon",
        ["Price"] = 650,
        ["Blurb"] = "Two magazines taped together. Guns that fire bullets hold twice as many rounds.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Magazines", "2x rounds", "1" },
            { "Works on", "Bullet guns", "0.8" },
            { "Type", "Passive", "0.5" },
            { "Uses", "Always on", "1" }
        }
    },
    {
        ["Id"] = "MarkedRifle",
        ["Slot"] = "Primary",
        ["Rarity"] = "Rare",
        ["Price"] = 3600,
        ["Blurb"] = "A scoped marksman rifle. Every hit marks the target and your next shots on it hit harder.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage}, +{Mark.Per} per mark", "0.9" },
            { "Fire rate", "{rate:FireInterval} / s", "0.14" },
            { "Magazine", "{MagSize}", "0.2" },
            { "Reload", "{ReloadTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "ChainCarbine",
        ["Slot"] = "Primary",
        ["Rarity"] = "Mythic",
        ["Price"] = 25000,
        ["Blurb"] = "Lightning jumps from each worm you hit to the next, up to 8 in a chain.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage}, chains x{Chain.Count}", "0.9" },
            { "Fire rate", "{rate:FireInterval} / s", "0.25" },
            { "Cell", "{MagSize}", "0.3" },
            { "Reload", "{ReloadTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "LaserPistol",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Rare",
        ["Price"] = 3200,
        ["Blurb"] = "A fast laser with no magazine and no reload. Run it hot and it has to cool down before it fires again.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.45" },
            { "Fire rate", "{rate:FireInterval} / s", "0.5" },
            { "Heat", "{MagSize} shots", "0.4" },
            { "Cool down", "{d1:Heat.Delay+MagSize/Heat.Cool} s from empty", "0.65" }
        }
    },
    {
        ["Id"] = "Blowpipe",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Legendary",
        ["Price"] = 10000,
        ["Blurb"] = "An acid dart bursts into a cloud. Worms in it corrode and spread it to the worms they touch.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} / {DamageEvery} s, spreads", "0.5" },
            { "Cloud", "{CloudRadius} studs, {CloudTime} s", "0.6" },
            { "Darts", "{MaxAmmo}", "0.1" },
            { "Reload", "{ReloadTime} s", "0.8" }
        }
    },
    {
        ["Id"] = "PlasmaSpike",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Epic",
        ["Price"] = 6500,
        ["Blurb"] = "A heavy spike sticks in a worm or a big target, then blows a second later.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} to one", "1" },
            { "Fuse", "{Fuse} s", "0.5" },
            { "Spikes", "{MaxAmmo}", "0.04" },
            { "Reload", "{ReloadTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "ShockHammer",
        ["Slot"] = "Special",
        ["Rarity"] = "Rare",
        ["Price"] = 700,
        ["Blurb"] = "Swing to knock worms away and stun them. Hold and let go to slam a shockwave into the ground.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Swing", "{Damage} + stun, sweep", "0.4" },
            { "Slam", "{SlamDamage} + stun, {SlamRadius} studs", "0.75" },
            { "Charge", "{ChargeTime} s", "0.5" },
            { "Ammo", "None needed", "1" }
        }
    },
    {
        ["Id"] = "OrbExpeller",
        ["Slot"] = "Special",
        ["Rarity"] = "Rare",
        ["Price"] = 1900,
        ["Blurb"] = "Slow energy orbs drift through walls and worms, swelling as they go and zapping the worms they pass.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Zap", "{ZapDamage} to {ZapDamage*DamageGrowTo} x {ZapMax} to {ZapMax+ZapMaxGrow} worms", "0.6" },
            { "Every", "{ZapEvery} s for {MaxLifetime} s", "0.6" },
            { "Orbs", "{MaxAmmo}", "0.3" },
            { "Reload", "{ReloadTime} s", "0.4" }
        }
    },
    {
        ["Id"] = "IonCannon",
        ["Pass"] = "FrostFallout",
        ["Slot"] = "Special",
        ["Rarity"] = "Mythic",
        ["Price"] = 25000,
        ["Blurb"] = "Brace for a 3 second charge, then sweep a huge beam across the map.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} / {HitInterval} s", "1" },
            { "Beam", "{BeamTime} s, {Range} studs", "0.8" },
            { "Charge", "{ChargeTime} s, rooted", "0.3" },
            { "Recharge", "{Recharge} s", "0.2" }
        }
    },
    {
        ["Id"] = "EnergyShield",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Uncommon",
        ["Price"] = 1200,
        ["Blurb"] = "A dome goes up at your feet. Worms can\'t get in and the ones touching it are stuck.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Dome", "{Radius} studs", "0.6" },
            { "Lasts", "{Life} s", "0.4" },
            { "Uses", "{MaxAmmo}", "0.1" },
            { "Recharge", "{Recharge} s", "0.4" }
        }
    },
    {
        ["Id"] = "TeslaPylon",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Rare",
        ["Price"] = 3200,
        ["Blurb"] = "Plant up to three pylons. Linked pylons make a fence that worms can\'t cross.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Fence", "{Damage} / {DamageEvery} s", "0.45" },
            { "Link", "{LinkRange} studs", "0.6" },
            { "Pylons", "{MaxAmmo}, {Life} s", "0.4" },
            { "Recharge", "{Recharge} s", "0.35" }
        }
    },
    {
        ["Id"] = "SwarmShredder",
        ["Slot"] = "Gadget",
        ["Kind"] = "Passive",
        ["Rarity"] = "Rare",
        ["Price"] = 5000,
        ["Blurb"] = "Every worm you kill bursts and cuts up to 4 worms next to it. Bursts don\'t chain.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Splash", "{Damage} to {MaxWorms} worms", "0.4" },
            { "Reach", "{Radius} studs", "0.3" },
            { "Type", "Passive", "0.5" },
            { "Uses", "Every kill", "1" }
        }
    },
    {
        ["Id"] = "SideDrone",
        ["Slot"] = "Gadget",
        ["Kind"] = "Passive",
        ["Rarity"] = "Epic",
        ["Price"] = 7500,
        ["Blurb"] = "A gun drone rides at your shoulder and shoots the nearest worm of any kind.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.5" },
            { "Fire rate", "{rate:FireInterval} / s", "0.15" },
            { "Range", "{Range} studs", "0.3" },
            { "Type", "Passive, always on", "1" }
        }
    },
    {
        ["Id"] = "Airstrike",
        ["Pass"] = "AirSupport",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Legendary",
        ["Price"] = 10500,
        ["Blurb"] = "Drag out a strip on the ground and a jet carpet-bombs it.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{BlastDamage} blast x{Bombs}", "1" },
            { "Strip", "{Length} studs", "0.8" },
            { "Delay", "{Delay} s", "0.6" },
            { "Recharge", "{Recharge} s", "0.1" }
        }
    },
    {
        ["Id"] = "ReaperScythe",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Mythic",
        ["Price"] = 25000,
        ["Blurb"] = "Spin three times and cut down every worm around you. Kills feed the soul gem; at 30 souls, throw the ghost scythe and heal yourself.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Spin", "{Damage} x{Spins}, {Radius} studs", "0.7" },
            { "Cooldown", "{Cooldown} s", "0.85" },
            { "Ghost scythe", "{GhostDamage}, {GhostRange} studs", "1" },
            { "Souls", "{SoulsMax} kills, heals {GhostHeal}", "0.5" }
        }
    },
    {
        ["Id"] = "NecroStaff",
        ["Slot"] = "Special",
        ["Rarity"] = "Legendary",
        ["Price"] = 12000,
        ["Blurb"] = "Raise worms, a thick worm, flyers or a spitter from the ground to fight the swarm for you.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Summons", "4 kinds to pick from", "0.8" },
            { "Lasts", "20 s", "0.5" },
            { "Army", "Up to 12", "0.7" },
            { "Mana", "Refills, faster with kills", "0.5" }
        }
    },
    {
        ["Id"] = "SawLauncher",
        ["Slot"] = "Primary",
        ["Rarity"] = "Epic",
        ["Price"] = 7000,
        ["Blurb"] = "Hold to spin up a sawblade, then let it roll. It tears along the ground, slices every worm in its path and bounces off walls three times.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per worm", "0.6" },
            { "Cuts", "Up to {MaxHits} a blade", "0.9" },
            { "Bounces", "{Bounces}", "0.6" },
            { "Blades", "{MaxAmmo}, {ReloadTime} s reload", "0.4" }
        }
    },
    {
        ["Id"] = "IncendiaryDMR",
        ["Slot"] = "Primary",
        ["Rarity"] = "Rare",
        ["Price"] = 3000,
        ["Blurb"] = "Semi-auto marksman rifle. Every hit sets the worm on fire, and the fire jumps to one more.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} + burn", "0.55" },
            { "Burn", "{Ignite.Dps} / s for {Ignite.Time} s", "0.5" },
            { "Fire rate", "{rate:FireInterval} / s", "0.5" },
            { "Magazine", "{MagSize}", "0.35" }
        }
    },
    {
        ["Id"] = "StickyPistol",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Epic",
        ["Price"] = 4000,
        ["Blurb"] = "Stick up to three charges on worms, creatures or the ground, then blow them all at once.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Blast", "{Damage}, {Radius} studs", "0.6" },
            { "Charges", "{MaxLive} at once", "0.45" },
            { "Fuse", "{Fuse} s", "0.5" },
            { "Reload", "{ReloadTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "ClusterGrenade",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Epic",
        ["Price"] = 6000,
        ["Blurb"] = "Throw the canister: it bursts into six bomblets that scatter and blow a whole patch of worms apart.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{BlastDamage} x {Bomblets} blasts", "0.8" },
            { "Scatter", "{ScatterMin}-{ScatterMax} studs", "0.7" },
            { "Fuse", "{FuseTime} s", "0.6" },
            { "Recharge", "{Recharge} s", "0.35" }
        }
    },
    {
        ["Id"] = "RallyBanner",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Epic",
        ["Price"] = 7000,
        ["Blurb"] = "Plant the banner. Everyone close to it fires faster and heals while it stands.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Fire rate", "+{pct:RateBoost}%", "0.6" },
            { "Regen", "{Regen} hp / s", "0.5" },
            { "Reach", "{Radius} studs, {Life} s", "0.75" },
            { "Recharge", "{Recharge} s", "0.25" }
        }
    },
    {
        ["Id"] = "SaltRing",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Rare",
        ["Price"] = 2600,
        ["Blurb"] = "A bucket of rock salt. Hold to pour your own line as you walk. Worms that cross it are stung and slowed.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} a crossing", "0.4" },
            { "Slow", "{less:Slow}% for {SlowTime} s", "0.7" },
            { "Bucket", "{MaxAmmo*SegLen} studs, lasts {Life} s", "0.6" },
            { "Recharge", "{Recharge} s once empty", "0.25" }
        }
    },
    {
        ["Id"] = "LeafBlower",
        ["Slot"] = "Special",
        ["Rarity"] = "Rare",
        ["Price"] = 1500,
        ["Blurb"] = "A turbine blower that shoves the swarm back, blows climbers off the walls and pushes worm balls away.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Push", "{Range}-stud cone", "0.9" },
            { "Damage", "{Damage/HitInterval} / s", "0.1" },
            { "Fuel", "{d1:MaxAmmo/PerSecond} s", "0.7" },
            { "Refill", "{d1:RefillDelay+MaxAmmo/RefillRate} s after release", "0.8" }
        }
    },
    {
        ["Id"] = "TarSprayer",
        ["Slot"] = "Special",
        ["Rarity"] = "Epic",
        ["Price"] = 4800,
        ["Blurb"] = "Lob hot tar: worms in a puddle are stuck fast. Any fire sets the tar ablaze.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Puddles", "{PuddleRadius} studs, {PuddleLife} s, up to {PuddleCap}", "0.7" },
            { "Stuck", "Held + {Damage} / s", "0.6" },
            { "Ablaze", "{BlazeDps} / s for {BlazeTime} s", "0.9" },
            { "Tank", "{d1:MaxAmmo/PerSecond} s, {ReloadTime} s pump", "0.5" }
        }
    },
    {
        ["Id"] = "PowerBow",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Legendary",
        ["Price"] = 14000,
        ["Blurb"] = "Hold to draw. A full draw goes through a line of worms and leaves a razor thread from the arrow to your bow: move, and it cuts whatever it sweeps through.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{DamageTap} to {Damage}", "0.85" },
            { "Pierces", "Up to {Pierce} worms", "0.7" },
            { "Thread", "{ThreadDamage} a worm, {ThreadTime} s", "0.75" },
            { "Arrows", "{MaxAmmo}, {ReloadTime} s reload", "0.25" }
        }
    },
    {
        ["Id"] = "RiotShield",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Epic",
        ["Price"] = 5000,
        ["Blurb"] = "A black ballistic shield. Open it to stop bites, acid, pounces and even a worm ball from the front, the sides and above, until the guard breaks. Every shove stuns all the worms around you.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Blocks", "{BlockArc} degrees and above", "0.9" },
            { "Guard", "{GuardMax}, breaks for {BreakTime} s", "0.6" },
            { "Shove", "{Damage}, stuns {StunRadius} studs around for {StunTime} s", "0.6" },
            { "Bash", "{Bash.Damage}, after {ChargeFull} bites", "0.7" }
        }
    },
    {
        ["Id"] = "AkimboPistols",
        ["Slot"] = "Secondary",
        ["Rarity"] = "Epic",
        ["Price"] = 5000,
        ["Blurb"] = "A long pistol in each hand, firing in turn. Forty rounds before you have to reload both.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "1" },
            { "Fire rate", "{rate:FireInterval} / s", "0.42" },
            { "Magazines", "{MagSize}", "0.4" },
            { "Reload", "{ReloadTime} s", "0.5" }
        }
    },
    {
        ["Id"] = "Prism",
        ["Slot"] = "Gadget",
        ["Kind"] = "Item",
        ["Rarity"] = "Mythic",
        ["Price"] = 16000,
        ["Blurb"] = "Plant a floating crystal and shoot through it: every bullet comes out as three beams of colour. Your whole team can fire through it.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Split", "1 bullet into 3", "0.9" },
            { "Side beams", "{pct:SideShare}% damage each", "0.55" },
            { "Lasts", "{Life} s", "0.6" },
            { "Recharge", "{Recharge} s", "0.25" }
        }
    },
    {
        ["Id"] = "Hydra",
        ["Slot"] = "Primary",
        ["Rarity"] = "Mythic",
        ["Price"] = 35000,
        ["Blurb"] = "Starts with one barrel. Keep killing and it grows up to four more heads that pick their own targets. Each one also makes your barrel faster and your drum bigger. Stop, and they fold away.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.7" },
            { "Extra heads", "Up to 4, {Heads.Damage} per hit", "0.95" },
            { "Fire rate", "{rate:FireInterval} / s, +{pct:Heads.Rate}% a head", "0.95" },
            { "Drum", "{MagSize}, +{Heads.Rounds} a head", "0.9" }
        }
    },
    {
        ["Id"] = "TwinRifle",
        ["Slot"] = "Primary",
        ["Rarity"] = "Epic",
        ["Price"] = 12000,
        ["Blurb"] = "Two barrels, two magazines, one trigger. Every shot sends a pair of heavy rounds side by side, and it kicks like it.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} x {Pellets} a shot", "0.95" },
            { "Fire rate", "{rate:FireInterval} / s", "0.4" },
            { "Magazines", "{MagSize}, {AmmoPerShot} a shot", "0.6" },
            { "Reload", "{ReloadTime} s", "0.35" }
        }
    },
    {
        ["Id"] = "Redline",
        ["Slot"] = "Primary",
        ["Rarity"] = "Legendary",
        ["Price"] = 16000,
        ["Blurb"] = "An engine with a trigger. The emptier the magazine, the faster it fires, until it screams through the last rounds.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage} per hit", "0.8" },
            { "Fire rate", "{rate:FireInterval} to {rate:Rev.Interval} / s", "0.95" },
            { "Magazine", "{MagSize}", "0.7" },
            { "Reload", "{ReloadTime} s", "0.4" }
        }
    },
    {
        ["Id"] = "VulcanCannon",
        ["Slot"] = "Special",
        ["Rarity"] = "Mythic",
        ["Price"] = 32000,
        ["Blurb"] = "The gun out of a fighter jet. It spins up, then every shell explodes. Four seconds and it glows: let it cool, or it shuts down until it has.",
        ["Stats"] = nil,
        ["Stats"] = {
            { "Damage", "{Damage}, up to {MaxHits} worms a shell", "0.95" },
            { "Blast", "{BlastRadius} studs", "0.45" },
            { "Fire rate", "{rate:FireInterval} / s", "0.6" },
            { "Heat", "{MaxAmmo} shells, {ReloadTime} s to cool", "0.4" }
        }
    }
}
if v_u_1.BuildingsOn then
    local function v13(p5, p6, p7, p8, p9, p10, p11, p12) -- name: stats
        return {
            { "Damage", p5, p6 },
            { "Fire rate", p7, p8 },
            { "Range", p9, p10 },
            { "Health", p11, p12 }
        }
    end
    local v14 = {}
    local v15 = {
        ["Id"] = "FlakNest",
        ["Name"] = "Flak Nest",
        ["Slot"] = "Building",
        ["Kind"] = "Building",
        ["Rarity"] = "Epic",
        ["Price"] = 9000,
        ["Tiers"] = nil,
        ["Tiers"] = {
            {
                ["Model"] = "FlakNest_T1",
                ["Points"] = 0,
                ["Blurb"] = "Shoots flyers and the worm copter. Ignores worms on the ground.",
                ["Stats"] = nil,
                ["Stats"] = v13("18", "0.14", "2 a second", "0.3", "90 studs", "0.64", "600", "0.46")
            },
            {
                ["Model"] = "FlakNest_T2",
                ["Points"] = 100,
                ["Blurb"] = "A fast rotary gun with its own radar. Air only.",
                ["Stats"] = nil,
                ["Stats"] = v13("9", "0.08", "10 a second", "1", "110 studs", "0.79", "900", "0.69")
            },
            {
                ["Model"] = "FlakNest_T3",
                ["Points"] = 250,
                ["Blurb"] = "A heavy cannon that drops a flyer in one shot. Air only.",
                ["Stats"] = nil,
                ["Stats"] = v13("500", "1", "1 every 2 s", "0.12", "140 studs", "1", "1,300", "1")
            }
        }
    }
    local v16 = {
        ["Id"] = "MortarPit",
        ["Name"] = "Mortar Pit",
        ["Slot"] = "Building",
        ["Kind"] = "Building",
        ["Rarity"] = "Mythic",
        ["Price"] = 50000,
        ["Tiers"] = nil,
        ["Tiers"] = {
            {
                ["Model"] = "MortarPit_T1",
                ["Points"] = 0,
                ["Blurb"] = "Lobs shells at worms on the ground. Can\'t hit anything flying.",
                ["Stats"] = nil,
                ["Stats"] = v13("50", "0.24", "1 every 5 s", "0.24", "90 studs", "0.64", "600", "0.46")
            },
            {
                ["Model"] = "MortarPit_T2",
                ["Points"] = 250,
                ["Blurb"] = "Three tubes that fire together. Ground only.",
                ["Stats"] = nil,
                ["Stats"] = v13("50 a shell", "0.24", "3 every 5 s", "0.7", "110 studs", "0.79", "900", "0.69")
            },
            {
                ["Model"] = "MortarPit_T3",
                ["Points"] = 600,
                ["Blurb"] = "One huge shell for a whole pile of worms. Ground only.",
                ["Stats"] = nil,
                ["Stats"] = v13("250", "1", "1 every 5 s", "0.24", "140 studs", "1", "1,300", "1")
            }
        }
    }
    local v17 = {
        ["Id"] = "LandingBeacon",
        ["Name"] = "Landing Beacon",
        ["Slot"] = "Building",
        ["Kind"] = "Building",
        ["Rarity"] = "Rare",
        ["Price"] = 6000,
        ["Tiers"] = nil,
        ["Tiers"] = {
            {
                ["Model"] = "LandingBeacon_T1",
                ["Points"] = 0,
                ["Blurb"] = "Your team can choose to land here after a death.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Recall", "None", "0" },
                    { "Respawn", "30 s", "0.5" },
                    { "Health", "600", "0.46" }
                }
            },
            {
                ["Model"] = "LandingBeacon_T2",
                ["Points"] = 80,
                ["Blurb"] = "Takes you back to it from anywhere on the map.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Recall", "You, every 60 s", "0.6" },
                    { "Respawn", "30 s", "0.5" },
                    { "Health", "900", "0.69" }
                }
            },
            {
                ["Model"] = "LandingBeacon_T3",
                ["Points"] = 200,
                ["Blurb"] = "Recalls the whole team. Air cannons clear the pad of worms.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Recall", "Team, every 45 s", "1" },
                    { "Respawn", "22 s", "0.8" },
                    { "Health", "1,300", "1" }
                }
            }
        }
    }
    local v18 = {
        ["Id"] = "ChargeShed",
        ["Name"] = "Charge Shed",
        ["Slot"] = "Building",
        ["Kind"] = "Building",
        ["Rarity"] = "Rare",
        ["Price"] = 4000,
        ["Tiers"] = nil,
        ["Tiers"] = {
            {
                ["Model"] = "ChargeShed_T1",
                ["Points"] = 0,
                ["Blurb"] = "Walk up to it to recharge your gadget faster. Works for the whole team.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Recharge", "15 s off", "0.43" },
                    { "Each player", "Every 60 s", "0.6" },
                    { "Health", "600", "0.46" }
                }
            },
            {
                ["Model"] = "ChargeShed_T2",
                ["Points"] = 60,
                ["Blurb"] = "A bigger charge for gadgets.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Recharge", "25 s off", "0.71" },
                    { "Each player", "Every 60 s", "0.6" },
                    { "Health", "900", "0.69" }
                }
            },
            {
                ["Model"] = "ChargeShed_T3",
                ["Points"] = 150,
                ["Blurb"] = "Charges gadgets and recharging special weapons.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Recharge", "35 s off", "1" },
                    { "Each player", "Every 45 s", "0.8" },
                    { "Health", "1,300", "1" }
                }
            }
        }
    }
    local v19 = {
        ["Id"] = "AidStation",
        ["Name"] = "Aid Station",
        ["Slot"] = "Building",
        ["Kind"] = "Building",
        ["Rarity"] = "Legendary",
        ["Price"] = 15000,
        ["Tiers"] = nil,
        ["Tiers"] = {
            {
                ["Model"] = "AidStation_T1",
                ["Points"] = 0,
                ["Blurb"] = "Heals every player near it from a tank that refills by itself.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Healing", "5 a second", "0.42" },
                    { "Tank", "100, +2 a second", "0.29" },
                    { "Range", "8 studs", "0.67" },
                    { "Health", "600", "0.46" }
                }
            },
            {
                ["Model"] = "AidStation_T2",
                ["Points"] = 120,
                ["Blurb"] = "Heals faster, from a bigger tank.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Healing", "8 a second", "0.67" },
                    { "Tank", "200, +4 a second", "0.57" },
                    { "Range", "10 studs", "0.83" },
                    { "Health", "900", "0.69" }
                }
            },
            {
                ["Model"] = "AidStation_T3",
                ["Points"] = 300,
                ["Blurb"] = "The fastest healing. Cures spider poison too.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Healing", "12 a second", "1" },
                    { "Tank", "350, +7 a second", "1" },
                    { "Range", "12 studs", "1" },
                    { "Health", "1,300", "1" }
                }
            }
        }
    }
    local v20 = {
        ["Id"] = "NukeCaller",
        ["Name"] = "Nuke Caller",
        ["Slot"] = "Building",
        ["Kind"] = "Building",
        ["Rarity"] = "Mythic",
        ["Price"] = 35000,
        ["Tiers"] = nil,
        ["Tiers"] = {
            {
                ["Model"] = "NukeCaller_T1",
                ["Points"] = 0,
                ["Blurb"] = "Mark a spot and drop a nuke on it, one every 90 seconds. Only hurts worms.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Damage", "250", "0.5" },
                    { "Blast", "18 studs", "0.45" },
                    { "Worms hit", "60", "0.3" },
                    { "Health", "600", "0.46" }
                }
            },
            {
                ["Model"] = "NukeCaller_T2",
                ["Points"] = 180,
                ["Blurb"] = "A bigger nuke. Hurts every creature and breaks worm balls and snakes.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Damage", "300", "0.6" },
                    { "Blast", "28 studs", "0.7" },
                    { "Worms hit", "120", "0.6" },
                    { "Health", "900", "0.69" }
                }
            },
            {
                ["Model"] = "NukeCaller_T3",
                ["Points"] = 450,
                ["Blurb"] = "The biggest nuke. Tears into the worm copter and stuns worms at its edge.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Damage", "500", "1" },
                    { "Blast", "40 studs", "1" },
                    { "Worms hit", "200", "1" },
                    { "Health", "1,300", "1" }
                }
            }
        }
    }
    local v21 = {
        ["Id"] = "FrostVent",
        ["Name"] = "Frost Vent",
        ["Slot"] = "Building",
        ["Kind"] = "Building",
        ["Rarity"] = "Epic",
        ["Price"] = 12000,
        ["Tiers"] = nil,
        ["Tiers"] = {
            {
                ["Model"] = "FrostVent_T1",
                ["Points"] = 0,
                ["Blurb"] = "Builds up cold, then lets it out in a ring that freezes worms on the ground.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Freeze", "{T1.Freeze} s, every {T1.Every} s", "0.67" },
                    { "Range", "{T1.Radius} studs", "0.55" },
                    { "Damage", "{T1.Damage}, {T1.MaxHits} worms", "0.4" },
                    { "Health", "600", "0.46" }
                }
            },
            {
                ["Model"] = "FrostVent_T2",
                ["Points"] = 110,
                ["Blurb"] = "A wider ring that freezes worms for longer.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Freeze", "{T2.Freeze} s, every {T2.Every} s", "0.83" },
                    { "Range", "{T2.Radius} studs", "0.75" },
                    { "Damage", "{T2.Damage}, {T2.MaxHits} worms", "0.6" },
                    { "Health", "900", "0.69" }
                }
            },
            {
                ["Model"] = "FrostVent_T3",
                ["Points"] = 275,
                ["Blurb"] = "The widest and coldest ring, for a whole horde at once.",
                ["Stats"] = nil,
                ["Stats"] = {
                    { "Freeze", "{T3.Freeze} s, every {T3.Every} s", "1" },
                    { "Range", "{T3.Radius} studs", "1" },
                    { "Damage", "{T3.Damage}, {T3.MaxHits} worms", "1" },
                    { "Health", "1,300", "1" }
                }
            }
        }
    }
    __set_list(v14, 1, {v15, v16, v17, v18, v19, v20, v21})
    for _, v22 in v14 do
        local v23 = v22.Tiers[1].Blurb
        local v24 = v22.Tiers[1].Stats
        v22.Blurb = v23
        v22.Stats = v24
        local v25 = v_u_1.Weapons
        table.insert(v25, v22)
    end
end
function v_u_1.IsGun(p26) -- name: IsGun
    local v27
    if p26.Slot == "Gadget" then
        v27 = false
    else
        v27 = p26.Slot ~= "Building"
    end
    return v27
end
v_u_1.Images = {
    ["AK"] = {
        ["Card"] = "rbxassetid://125330272112449",
        ["Hotbar"] = "rbxassetid://96619850213005"
    },
    ["Minigun"] = {
        ["Card"] = "rbxassetid://135627664172143",
        ["Hotbar"] = "rbxassetid://89536332625533"
    },
    ["Glock"] = {
        ["Card"] = "rbxassetid://125939945456898",
        ["Hotbar"] = "rbxassetid://136921416390009"
    },
    ["Uzi"] = {
        ["Card"] = "rbxassetid://100982253949945",
        ["Hotbar"] = "rbxassetid://130481251541627"
    },
    ["RPG"] = {
        ["Card"] = "rbxassetid://105509827504818",
        ["Hotbar"] = "rbxassetid://95442438555076"
    },
    ["Flamethrower"] = {
        ["Card"] = "rbxassetid://91866217584735",
        ["Hotbar"] = "rbxassetid://139448362468869"
    },
    ["GrenadeLauncher"] = {
        ["Card"] = "rbxassetid://71364402791077",
        ["Hotbar"] = "rbxassetid://116970821514343"
    },
    ["Blueprint"] = {
        ["Card"] = "rbxassetid://129431070268189",
        ["Hotbar"] = "rbxassetid://133547171713362"
    },
    ["Thompson"] = {
        ["Card"] = "rbxassetid://119352948978371",
        ["Hotbar"] = "rbxassetid://122949508534191"
    },
    ["P90"] = {
        ["Card"] = "rbxassetid://71723075829213",
        ["Hotbar"] = "rbxassetid://96171294813540"
    },
    ["PumpShotgun"] = {
        ["Card"] = "rbxassetid://72487875740728",
        ["Hotbar"] = "rbxassetid://98786767532068"
    },
    ["NailGun"] = {
        ["Card"] = "rbxassetid://133338967127159",
        ["Hotbar"] = "rbxassetid://100893533134388"
    },
    ["Barrett"] = {
        ["Card"] = "rbxassetid://140685965180454",
        ["Hotbar"] = "rbxassetid://96840083886909"
    },
    ["CryoCannon"] = {
        ["Card"] = "rbxassetid://75132151946461",
        ["Hotbar"] = "rbxassetid://70529919399329"
    },
    ["Revolver"] = {
        ["Card"] = "rbxassetid://96683272036563",
        ["Hotbar"] = "rbxassetid://127995360956114"
    },
    ["Machete"] = {
        ["Card"] = "rbxassetid://72567482729289",
        ["Hotbar"] = "rbxassetid://140085890705606"
    },
    ["MachinePistol"] = {
        ["Card"] = "rbxassetid://121203577821115",
        ["Hotbar"] = "rbxassetid://115823598948431"
    },
    ["GrapplePistol"] = {
        ["Card"] = "rbxassetid://135808865543001",
        ["Hotbar"] = "rbxassetid://76304040292851"
    },
    ["ShardPistol"] = {
        ["Card"] = "rbxassetid://100199819207593",
        ["Hotbar"] = "rbxassetid://140462536112465"
    },
    ["VoidPistol"] = {
        ["Card"] = "rbxassetid://104015160067434",
        ["Hotbar"] = "rbxassetid://89854259582630"
    },
    ["M72LAW"] = {
        ["Card"] = "rbxassetid://71460809710104",
        ["Hotbar"] = "rbxassetid://88869679220588"
    },
    ["SaltThrower"] = {
        ["Card"] = "rbxassetid://125994177786303",
        ["Hotbar"] = "rbxassetid://92082641118744"
    },
    ["RecoillessRifle"] = {
        ["Card"] = "rbxassetid://86555771880897",
        ["Hotbar"] = "rbxassetid://71755803126940"
    },
    ["M2Browning"] = {
        ["Card"] = "rbxassetid://83765699689506",
        ["Hotbar"] = "rbxassetid://82217676848610"
    },
    ["Railgun"] = {
        ["Card"] = "rbxassetid://95115416507993",
        ["Hotbar"] = "rbxassetid://109277458863537"
    },
    ["Thumper"] = {
        ["Card"] = "rbxassetid://85447005727632",
        ["Hotbar"] = "rbxassetid://99699937831869"
    },
    ["OrbitalLaser"] = {
        ["Card"] = "rbxassetid://119103708252718",
        ["Hotbar"] = "rbxassetid://106052842644594"
    },
    ["Grenade"] = {
        ["Card"] = "rbxassetid://130127702615295",
        ["Hotbar"] = "rbxassetid://82490850687239"
    },
    ["Molotov"] = {
        ["Card"] = "rbxassetid://98229203896834",
        ["Hotbar"] = "rbxassetid://117088258199012"
    },
    ["HealPistol"] = {
        ["Card"] = "rbxassetid://74573625377346",
        ["Hotbar"] = "rbxassetid://129484659465593"
    },
    ["DoubleAmmo"] = {
        ["Card"] = "rbxassetid://116000410000441",
        ["Hotbar"] = "rbxassetid://76561961279127"
    },
    ["MarkedRifle"] = {
        ["Card"] = "rbxassetid://106976326975755",
        ["Hotbar"] = "rbxassetid://103293425752113"
    },
    ["ChainCarbine"] = {
        ["Card"] = "rbxassetid://95395982429940",
        ["Hotbar"] = "rbxassetid://89406478339672"
    },
    ["LaserPistol"] = {
        ["Card"] = "rbxassetid://90828635929505",
        ["Hotbar"] = "rbxassetid://106790417332657"
    },
    ["Blowpipe"] = {
        ["Card"] = "rbxassetid://84685983885554",
        ["Hotbar"] = "rbxassetid://91614940046776"
    },
    ["EnergyShield"] = {
        ["Card"] = "rbxassetid://121129650439355",
        ["Hotbar"] = "rbxassetid://94319539641717"
    },
    ["TeslaPylon"] = {
        ["Card"] = "rbxassetid://127016992649833",
        ["Hotbar"] = "rbxassetid://91750171140490"
    },
    ["SideDrone"] = {
        ["Card"] = "rbxassetid://131888183512772",
        ["Hotbar"] = "rbxassetid://119910859445208"
    },
    ["SwarmShredder"] = {
        ["Card"] = "rbxassetid://111027413379176",
        ["Hotbar"] = "rbxassetid://103447197751979"
    },
    ["PlasmaSpike"] = {
        ["Card"] = "rbxassetid://123269482596331",
        ["Hotbar"] = "rbxassetid://75137640903897"
    },
    ["ShockHammer"] = {
        ["Card"] = "rbxassetid://116081705425617",
        ["Hotbar"] = "rbxassetid://131508210162423"
    },
    ["OrbExpeller"] = {
        ["Card"] = "rbxassetid://89800708304455",
        ["Hotbar"] = "rbxassetid://137598978267342"
    },
    ["IonCannon"] = {
        ["Card"] = "rbxassetid://109830340552329",
        ["Hotbar"] = "rbxassetid://108328386557295"
    },
    ["Airstrike"] = {
        ["Card"] = "rbxassetid://106232698503084",
        ["Hotbar"] = "rbxassetid://77520150990452"
    },
    ["IncendiaryDMR"] = {
        ["Card"] = "rbxassetid://81924766806362",
        ["Hotbar"] = "rbxassetid://110476101110817"
    },
    ["SawLauncher"] = {
        ["Card"] = "rbxassetid://90033434903468",
        ["Hotbar"] = "rbxassetid://107763667245330"
    },
    ["StickyPistol"] = {
        ["Card"] = "rbxassetid://122200400860392",
        ["Hotbar"] = "rbxassetid://139901181629764"
    },
    ["ReaperScythe"] = {
        ["Card"] = "rbxassetid://77592277201101",
        ["Hotbar"] = "rbxassetid://122044085981640"
    },
    ["LeafBlower"] = {
        ["Card"] = "rbxassetid://83189248240002",
        ["Hotbar"] = "rbxassetid://130800194894777"
    },
    ["TarSprayer"] = {
        ["Card"] = "rbxassetid://119403316556496",
        ["Hotbar"] = "rbxassetid://137314705362719"
    },
    ["NecroStaff"] = {
        ["Card"] = "rbxassetid://139379328336614",
        ["Hotbar"] = "rbxassetid://119190839202546"
    },
    ["ClusterGrenade"] = {
        ["Card"] = "rbxassetid://76408247302559",
        ["Hotbar"] = "rbxassetid://79182582068480"
    },
    ["RallyBanner"] = {
        ["Card"] = "rbxassetid://104693585245690",
        ["Hotbar"] = "rbxassetid://107654375924540"
    },
    ["SaltRing"] = {
        ["Card"] = "rbxassetid://111460170087774",
        ["Hotbar"] = "rbxassetid://96204050611008"
    },
    ["PowerBow"] = {
        ["Card"] = "rbxassetid://101555567028352",
        ["Hotbar"] = "rbxassetid://98973083435798"
    },
    ["AkimboPistols"] = {
        ["Card"] = "rbxassetid://94411985484659",
        ["Hotbar"] = "rbxassetid://123401856282599"
    },
    ["TwinRifle"] = {
        ["Card"] = "rbxassetid://70379140609543",
        ["Hotbar"] = "rbxassetid://127663342675652"
    },
    ["Redline"] = {
        ["Card"] = "rbxassetid://131429742104404",
        ["Hotbar"] = "rbxassetid://86554074361705"
    },
    ["Hydra"] = {
        ["Card"] = "rbxassetid://84707015801709",
        ["Hotbar"] = "rbxassetid://80172459530665"
    },
    ["Prism"] = {
        ["Card"] = "rbxassetid://94300435340813",
        ["Hotbar"] = "rbxassetid://125628986586779"
    },
    ["VulcanCannon"] = {
        ["Card"] = "rbxassetid://104954652591180",
        ["Hotbar"] = "rbxassetid://110242738556508"
    },
    ["RiotShield"] = {
        ["Card"] = "rbxassetid://129181378817212",
        ["Hotbar"] = "rbxassetid://92598564501507"
    },
    ["FlakNest"] = {
        ["Card"] = "rbxassetid://76761436884226",
        ["Hotbar"] = "rbxassetid://76761436884226"
    },
    ["MortarPit"] = {
        ["Card"] = "rbxassetid://125376319792949",
        ["Hotbar"] = "rbxassetid://125376319792949"
    },
    ["LandingBeacon"] = {
        ["Card"] = "rbxassetid://85928922140686",
        ["Hotbar"] = "rbxassetid://85928922140686"
    },
    ["ChargeShed"] = {
        ["Card"] = "rbxassetid://120665585549816",
        ["Hotbar"] = "rbxassetid://120665585549816"
    },
    ["AidStation"] = {
        ["Card"] = "rbxassetid://84095798974708",
        ["Hotbar"] = "rbxassetid://84095798974708"
    },
    ["NukeCaller"] = {
        ["Card"] = "rbxassetid://135221996263389",
        ["Hotbar"] = "rbxassetid://135221996263389"
    },
    ["FrostVent"] = {
        ["Card"] = "rbxassetid://96286020850474",
        ["Hotbar"] = "rbxassetid://96286020850474"
    }
}
v_u_1.ById = {}
v_u_1.ByIndex = {}
for v28, v29 in v_u_1.Weapons do
    v29.Index = v28
    v_u_1.ById[v29.Id] = v29
    v_u_1.ByIndex[v28] = v29
end
if #v_u_1.Weapons > 254 then
    warn(string.format("WeaponCatalog: %d weapons, but packets send the index as a byte (254 max): widen the packet fields", #v_u_1.Weapons))
end
v_u_1.ByPrice = table.clone(v_u_1.Weapons)
table.sort(v_u_1.ByPrice, function(p30, p31)
    if p30.Price == p31.Price then
        return p30.Id < p31.Id
    else
        return p30.Price < p31.Price
    end
end)
v_u_1.TrialCost = {
    ["Minigun"] = 15,
    ["VoidPistol"] = 10,
    ["IonCannon"] = 15,
    ["Airstrike"] = 10,
    ["OrbitalLaser"] = 10
}
v_u_1.TrialTickets = {
    ["Common"] = 5,
    ["Uncommon"] = 5,
    ["Rare"] = 10,
    ["Epic"] = 10,
    ["Legendary"] = 10,
    ["Mythic"] = 15
}
v_u_1.TrialMinPrice = 1000
v_u_1.TrialTiers = {
    { 15000, 10 },
    { 10000, 7 },
    { 6000, 5 },
    { 3000, 3 },
    { 1000, 2 }
}
function v_u_1.CanTry(p32) -- name: CanTry
    -- upvalues: (copy) v_u_1
    if p32.Kind == "Passive" or p32.Slot == "Building" then
        return false
    else
        return p32.Pass ~= nil and true or (p32.ListPrice or p32.Price) >= v_u_1.TrialMinPrice
    end
end
function v_u_1.TrialPrice(p33) -- name: TrialPrice
    -- upvalues: (copy) v_u_1
    if p33.Pass then
        return v_u_1.TrialCost[p33.Id] or v_u_1.TrialTickets[p33.Rarity] or 10
    end
    local v34 = p33.ListPrice or p33.Price
    for _, v35 in v_u_1.TrialTiers do
        if v35[1] > v34 then
            continue
        end
        return v35[2]
    end
    return 1
end
v_u_1.Result = {
    ["Bought"] = 1,
    ["TooPoor"] = 2,
    ["Equipped"] = 3,
    ["Failed"] = 4
}
v_u_1.HeadsForFeat = {
    1,
    15,
    3,
    10,
    20,
    60,
    15,
    15,
    3,
    15
}
return v_u_1
