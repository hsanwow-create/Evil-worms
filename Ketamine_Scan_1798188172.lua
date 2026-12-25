local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Packages"):WaitForChild("Packet"))
return {
    ["SnakeEnded"] = v2("SnakeEnded", v2.NumberU8, v2.NumberU8, v2.Vector3F32, v2.NumberF64),
    ["SnakeCut"] = v2("SnakeCut", v2.Vector3F32, v2.NumberF64),
    ["PlayerSqueezed"] = v2("PlayerSqueezed", v2.NumberF64, v2.NumberU8),
    ["PlayerFreed"] = v2("PlayerFreed", v2.NumberF64, v2.NumberU8),
    ["Grip"] = v2("SnakeGrip", v2.NumberF32),
    ["EscapeMash"] = v2("SnakeEscapeMash"),
    ["FIRST_ID"] = 128,
    ["Reason"] = table.freeze({
        ["Shrunk"] = 1,
        ["Timeout"] = 2,
        ["Fell"] = 3,
        ["Failed"] = 4,
        ["Removed"] = 5,
        ["Cut"] = 6
    }),
    ["FreeReason"] = table.freeze({
        ["Escaped"] = 1,
        ["SnakeGone"] = 2,
        ["Died"] = 3
    }),
    ["State"] = table.freeze({
        ["Forming"] = 1,
        ["Chasing"] = 2,
        ["Coiling"] = 3,
        ["Squeezing"] = 4,
        ["Recoiling"] = 5,
        ["Stunned"] = 6
    }),
    ["Encode"] = function(p3, p4) -- name: Encode
        local v5 = #p4.Spine
        local v6 = buffer.create((v5 - 1) * 6 + 24 + #p4.Worms * 2)
        buffer.writef64(v6, 0, p3)
        local v7 = p4.Id
        buffer.writeu8(v6, 8, v7)
        local v8 = p4.State
        buffer.writeu8(v6, 9, v8)
        local v9 = #p4.Worms
        buffer.writeu8(v6, 10, v9)
        buffer.writeu8(v6, 11, v5)
        local v10 = p4.Spine[1]
        local v11 = v10.X
        buffer.writef32(v6, 12, v11)
        local v12 = v10.Y
        buffer.writef32(v6, 16, v12)
        local v13 = v10.Z
        buffer.writef32(v6, 20, v13)
        local v14 = 24
        for v15 = 2, v5 do
            local v16 = (p4.Spine[v15] - v10) * 50
            local v17 = v16.X
            local v18 = math.round(v17)
            local v19 = math.clamp(v18, -32768, 32767)
            buffer.writei16(v6, v14, v19)
            local v20 = v14 + 2
            local v21 = v16.Y
            local v22 = math.round(v21)
            local v23 = math.clamp(v22, -32768, 32767)
            buffer.writei16(v6, v20, v23)
            local v24 = v14 + 4
            local v25 = v16.Z
            local v26 = math.round(v25)
            local v27 = math.clamp(v26, -32768, 32767)
            buffer.writei16(v6, v24, v27)
            v14 = v14 + 6
        end
        for _, v28 in p4.Worms do
            buffer.writeu16(v6, v14, v28)
            v14 = v14 + 2
        end
        return v6
    end,
    ["Decode"] = function(p29) -- name: Decode
        local v30 = buffer.readf64(p29, 0)
        local v31 = buffer.readu8(p29, 8)
        local v32 = buffer.readu8(p29, 9)
        local v33 = buffer.readu8(p29, 10)
        local v34 = buffer.readu8(p29, 11)
        local v35 = buffer.readf32(p29, 12)
        local v36 = buffer.readf32(p29, 16)
        local v37 = buffer.readf32(p29, 20)
        local v38 = Vector3.new(v35, v36, v37)
        local v39 = table.create(v34)
        v39[1] = v38
        local v40 = 24
        for v41 = 2, v34 do
            local v42 = buffer.readi16(p29, v40)
            local v43 = v40 + 2
            local v44 = buffer.readi16(p29, v43)
            local v45 = v40 + 4
            local v46 = buffer.readi16(p29, v45)
            v39[v41] = v38 + Vector3.new(v42, v44, v46) / 50
            v40 = v40 + 6
        end
        local v47 = table.create(v33)
        for v48 = 1, v33 do
            v47[v48] = buffer.readu16(p29, v40)
            v40 = v40 + 2
        end
        return v30, {
            ["Id"] = v31,
            ["State"] = v32,
            ["Spine"] = v39,
            ["Worms"] = v47
        }
    end
}
