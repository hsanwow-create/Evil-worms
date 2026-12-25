local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Packet"))
return {
    ["BallFormed"] = v2("BallFormed", v2.NumberU8, v2.Vector3F32, v2.NumberF64),
    ["BallBroken"] = v2("BallBroken", v2.NumberU8, v2.NumberU8, v2.Vector3F32, v2.Vector3F32, v2.NumberF64),
    ["WormAbsorbed"] = v2("WormAbsorbed", v2.NumberU16, v2.NumberU8, v2.NumberF64),
    ["WormReleased"] = v2("WormReleased", v2.NumberU16, v2.NumberU8, v2.NumberF64),
    ["PlayerCaught"] = v2("PlayerCaught", v2.NumberF64, v2.NumberU8, v2.NumberF32),
    ["PlayerReleased"] = v2("PlayerReleased", v2.NumberF64, v2.NumberU8),
    ["CatchTime"] = v2("CatchTime", v2.NumberF32),
    ["EscapeMash"] = v2("EscapeMash"),
    ["ReleaseReason"] = table.freeze({
        ["Timeout"] = 1,
        ["Escaped"] = 2,
        ["BallGone"] = 3,
        ["Died"] = 4
    }),
    ["Reason"] = table.freeze({
        ["Shrunk"] = 1,
        ["Timeout"] = 2,
        ["Fell"] = 3,
        ["Crashed"] = 4,
        ["Failed"] = 5,
        ["Removed"] = 6,
        ["Blasted"] = 7
    }),
    ["State"] = table.freeze({
        ["Forming"] = 1,
        ["Rolling"] = 2
    }),
    ["MAX_BALLS"] = 39,
    ["Encode"] = function(p3, p4) -- name: Encode
        local v5 = buffer.create(#p4 * 23 + 9)
        buffer.writef64(v5, 0, p3)
        local v6 = #p4
        buffer.writeu8(v5, 8, v6)
        local v7 = 9
        for _, v8 in p4 do
            local v9 = v8.Id
            buffer.writeu8(v5, v7, v9)
            local v10 = v7 + 1
            local v11 = v8.Pos.X
            buffer.writef32(v5, v10, v11)
            local v12 = v7 + 5
            local v13 = v8.Pos.Y
            buffer.writef32(v5, v12, v13)
            local v14 = v7 + 9
            local v15 = v8.Pos.Z
            buffer.writef32(v5, v14, v15)
            local v16 = v7 + 13
            local v17 = v8.Vel.X * 100
            local v18 = math.round(v17)
            local v19 = math.clamp(v18, -32768, 32767)
            buffer.writei16(v5, v16, v19)
            local v20 = v7 + 15
            local v21 = v8.Vel.Y * 100
            local v22 = math.round(v21)
            local v23 = math.clamp(v22, -32768, 32767)
            buffer.writei16(v5, v20, v23)
            local v24 = v7 + 17
            local v25 = v8.Vel.Z * 100
            local v26 = math.round(v25)
            local v27 = math.clamp(v26, -32768, 32767)
            buffer.writei16(v5, v24, v27)
            local v28 = v7 + 19
            local v29 = v8.Radius * 1000
            local v30 = math.round(v29)
            local v31 = math.clamp(v30, 0, 65535)
            buffer.writeu16(v5, v28, v31)
            local v32 = v7 + 21
            local v33 = v8.Worms
            local v34 = math.clamp(v33, 0, 255)
            buffer.writeu8(v5, v32, v34)
            local v35 = v7 + 22
            local v36 = v8.State
            buffer.writeu8(v5, v35, v36)
            v7 = v7 + 23
        end
        return v5
    end,
    ["Decode"] = function(p37) -- name: Decode
        local v38 = buffer.readf64(p37, 0)
        local v39 = buffer.readu8(p37, 8)
        local v40 = table.create(v39)
        local v41 = 9
        for _ = 1, v39 do
            local v42 = {
                ["Id"] = buffer.readu8(p37, v41)
            }
            local v43 = v41 + 1
            local v44 = buffer.readf32(p37, v43)
            local v45 = v41 + 5
            local v46 = buffer.readf32(p37, v45)
            local v47 = v41 + 9
            local v48 = buffer.readf32(p37, v47)
            v42.Pos = Vector3.new(v44, v46, v48)
            local v49 = v41 + 13
            local v50 = buffer.readi16(p37, v49)
            local v51 = v41 + 15
            local v52 = buffer.readi16(p37, v51)
            local v53 = v41 + 17
            local v54 = buffer.readi16(p37, v53)
            v42.Vel = Vector3.new(v50, v52, v54) / 100
            local v55 = v41 + 19
            v42.Radius = buffer.readu16(p37, v55) / 1000
            local v56 = v41 + 21
            v42.Worms = buffer.readu8(p37, v56)
            local v57 = v41 + 22
            v42.State = buffer.readu8(p37, v57)
            table.insert(v40, v42)
            v41 = v41 + 23
        end
        return v38, v40
    end,
    ["RadiusFor"] = function(p58, p59) -- name: RadiusFor
        if p59 > p58.FormCount then
            local v60 = (p59 - p58.FormCount) / (p58.MaxWorms - p58.FormCount)
            local v61 = math.clamp(v60, 0, 1)
            return p58.RadiusAtForm + (p58.RadiusAtMax - p58.RadiusAtForm) * v61
        end
        local v62 = p58.RadiusEmpty
        local v63 = p58.RadiusAtForm - p58.RadiusEmpty
        local v64 = p59 / p58.FormCount
        return v62 + v63 * math.clamp(v64, 0, 1)
    end
}
