local v1 = require("../spring")
local v2 = require("../../../../test/suite").test
local v_u_3 = v1.createSpring
local v_u_4 = v1.scheduler
v2("should have expected api", function()
    -- upvalues: (copy) v_u_3
    local v5 = v_u_3(0)
    local v6 = v5.setPosition
    local v7 = type(v6) == "function"
    assert(v7, "missing setPosition")
    local v8 = v5.setVelocity
    local v9 = type(v8) == "function"
    assert(v9, "missing setVelocity")
    local v10 = v5.setGoal
    local v11 = type(v10) == "function"
    assert(v11, "missing setGoal")
    local v12 = v5.getPosition
    local v13 = type(v12) == "function"
    assert(v13, "missing getPosition")
    local v14 = v5.getVelocity
    local v15 = type(v14) == "function"
    assert(v15, "missing getVelocity")
    local v16 = v5.getGoal
    local v17 = type(v16) == "function"
    assert(v17, "missing getGoal")
    local v18 = v5.onChange
    local v19 = type(v18) == "function"
    assert(v19, "missing onChange")
    local v20 = v5.onComplete
    local v21 = type(v20) == "function"
    assert(v21, "missing onComplete")
    local v22 = v5.step
    local v23 = type(v22) == "function"
    assert(v23, "missing step")
    local v24 = v5.impulse
    local v25 = type(v24) == "function"
    assert(v25, "missing impulse")
    local v26 = v5.halt
    local v27 = type(v26) == "function"
    assert(v27, "missing halt")
    local v28 = v5.idle
    local v29 = type(v28) == "function"
    assert(v29, "missing idle")
    local v30 = v5.configure
    local v31 = type(v30) == "function"
    assert(v31, "missing configure")
    local v32 = v5.start
    local v33 = type(v32) == "function"
    assert(v33, "missing start")
    local v34 = v5.stop
    local v35 = type(v34) == "function"
    assert(v35, "missing stop")
    local v36 = v5.destroy
    local v37 = type(v36) == "function"
    assert(v37, "missing destroy")
end)
v2("should get properties", function()
    -- upvalues: (copy) v_u_3
    local v38 = v_u_3(Vector3.new(1, 1, 1))
    local v39 = v38:getPosition() == Vector3.new(1, 1, 1)
    assert(v39, "invalid position")
    local v40 = v38:getVelocity() == Vector3.new(0, 0, 0)
    assert(v40, "invalid velocity")
    local v41 = v38:getGoal() == Vector3.new(1, 1, 1)
    assert(v41, "invalid target")
    local v42 = v38:idle()
    assert(v42, "invalid complete")
end)
v2("should update properties", function()
    -- upvalues: (copy) v_u_3
    local v43 = v_u_3(Vector3.new(0, 0, 0))
    v43:setPosition(Vector3.new(1, 1, 1))
    v43:setVelocity(Vector3.new(1, 1, 1))
    v43:setGoal(Vector3.new(1, 1, 1))
    local v44 = v43:getPosition() == Vector3.new(1, 1, 1)
    assert(v44, "invalid position")
    local v45 = v43:getVelocity() == Vector3.new(1, 1, 1)
    assert(v45, "invalid velocity")
    local v46 = v43:getGoal() == Vector3.new(1, 1, 1)
    assert(v46, "invalid target")
    local v47 = not v43:idle()
    assert(v47, "invalid complete")
end)
v2("should handle tables", function()
    -- upvalues: (copy) v_u_3
    local v48 = v_u_3({ 0, 0, 0 })
    local v49 = v48:getPosition()
    local v50 = v48:getVelocity()
    v48:setPosition({ 0, 0, 0 })
    v48:setVelocity({ 0, 0, 0 })
    local v51 = v48:getPosition() == v49
    assert(v51, "unnecessary position copy")
    local v52 = v48:getVelocity() == v50
    assert(v52, "unnecessary velocity copy")
    v48:setPosition({
        [1] = 1,
        [3] = 1
    })
    v48:setVelocity({
        [1] = 1,
        [3] = 1
    })
    local v53 = table.concat(v48:getPosition()) == "101"
    assert(v53, "did not merge position")
    local v54 = table.concat(v48:getVelocity()) == "101"
    assert(v54, "did not merge velocity")
end)
v2("should complete if goal is in reach", function()
    -- upvalues: (copy) v_u_3
    local v_u_55 = nil
    local v56 = v_u_3(Vector3.new(1, 1, 1), {
        ["precision"] = 0.5,
        ["restVelocity"] = 0.5
    })
    v56:onComplete(function(p57)
        -- upvalues: (ref) v_u_55
        v_u_55 = p57
    end)
    v56:setPosition(Vector3.new(0, 0, 0))
    v56:step(0)
    local v58 = not v56:idle()
    assert(v58, "invalid complete")
    local v59 = not v_u_55
    assert(v59, "invalid result")
    local v60 = v56:getPosition() == Vector3.new(0, 0, 0)
    assert(v60, "invalid position")
    local v61 = v56:getVelocity() == Vector3.new(0, 0, 0)
    assert(v61, "invalid velocity")
    v56:setPosition(Vector3.new(0.5, 0.5, 0.5))
    v56:setVelocity(Vector3.new(0.5, 0.5, 0.5))
    v56:step(0)
    local v62 = v56:idle()
    assert(v62, "invalid complete")
    local v63 = v_u_55 == Vector3.new(1, 1, 1)
    assert(v63, "invalid result")
    local v64 = v56:getPosition() == Vector3.new(1, 1, 1)
    assert(v64, "invalid position")
    local v65 = v56:getVelocity() == Vector3.new(0, 0, 0)
    assert(v65, "invalid velocity")
end)
v2("should connect while active", function()
    -- upvalues: (copy) v_u_3, (copy) v_u_4
    local v66 = {}
    for v67 = 1, 10 do
        v66[v67] = v_u_3(Vector3.new(0, 0, 0), {
            ["start"] = true,
            ["precision"] = 0.1
        })
    end
    local v68 = #v_u_4.states == 0
    assert(v68, "start with 0 connections")
    for _ = 1, 2 do
        for _, v69 in v66 do
            v69:setGoal(v69:getGoal() + Vector3.new(1, 1, 1))
        end
        local v70 = #v_u_4.states == #v66
        assert(v70, "connect on update")
        v_u_4.step(0.2)
        local v71 = #v_u_4.states == #v66
        assert(v71, "stay connected on partial step")
        v_u_4.step(0.5)
        local v72 = #v_u_4.states == 0
        assert(v72, "disconnect on complete")
    end
end)
v2("should wake after update on complete", function()
    -- upvalues: (copy) v_u_3
    local v_u_73 = false
    local v_u_74 = 0
    local v_u_75 = v_u_3(0, {
        ["precision"] = 0.1
    })
    v_u_75:setGoal(1)
    v_u_75:onChange(function()
        -- upvalues: (ref) v_u_73
        v_u_73 = true
    end)
    v_u_75:onComplete(function()
        -- upvalues: (ref) v_u_74, (copy) v_u_75
        v_u_74 = v_u_74 + 1
        if v_u_75:getGoal() ~= 0 then
            v_u_75:setGoal(0)
            local v76 = not v_u_75:idle()
            assert(v76, "did not uncomplete")
        end
    end)
    v_u_75:step(1)
    local v77 = v_u_73
    assert(v77, "did not step")
    local v78 = v_u_74 == 1
    assert(v78, "did not complete")
    local v79 = not v_u_75:idle()
    assert(v79, "did not uncomplete")
    v_u_73 = false
    v_u_75:step(0.2)
    local v80 = v_u_73
    assert(v80, "did not step")
    local v81 = v_u_74 == 1
    assert(v81, "completed for wrong goal")
    v_u_73 = false
    v_u_75:step(0.2)
    local v82 = v_u_73
    assert(v82, "did not step")
    local v83 = v_u_74 == 2
    assert(v83, "did not finally complete")
    local v84 = v_u_75:idle()
    assert(v84, "did not complete")
    v_u_73 = false
    v_u_75:step(1)
    local v85 = not v_u_73
    assert(v85, "stepped after complete")
    local v86 = v_u_74 == 2
    assert(v86, "completed after completion")
end)
v2("should fire change with full state", function()
    -- upvalues: (copy) v_u_3
    local v_u_87 = {}
    local v88 = v_u_3({ 0, 0, 0 })
    v88:onChange(function(p89)
        -- upvalues: (ref) v_u_87
        v_u_87 = p89
    end)
    v88:setPosition({ 1, 1, 1 })
    local v90 = table.concat(v_u_87) == "111"
    assert(v90, "did not fire change with position")
    v88:setPosition({
        [1] = 2,
        [3] = 2
    })
    local v91 = table.concat(v_u_87) == "212"
    assert(v91, "did not fire change with position merge")
end)
v2("should update velocity intermediate", function()
    -- upvalues: (copy) v_u_3
    local v92 = v_u_3(0)
    v92:setVelocity(10)
    v92:step(0.1)
    v92:setVelocity(10)
    local v93 = v92:getVelocity() == 10
    assert(v93, "velocity intermediate not updated")
end)
return {}
