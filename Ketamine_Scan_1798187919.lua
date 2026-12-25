local v1 = require("./utils/schedule")
local v_u_2 = require("./utils/signal")
local v_u_3 = require("./spring")
local v_u_4 = require("./tween")
require("./types")
local v_u_5 = {}
v_u_5.__index = v_u_5
local v_u_10 = v1("Motion", function(p6, p7, p8)
    if p6.complete then
        p8(p6)
        return p6.current:getPosition()
    end
    local v9 = p6.current:step(p7)
    if p6.current:idle() then
        p8(p6)
        p6.complete = true
        p6.fireComplete(v9)
    end
    return v9
end)
function v_u_5.scheduleUpdate(p11) -- name: scheduleUpdate
    -- upvalues: (copy) v_u_10
    p11.state.complete = false
    if p11.state.started then
        v_u_10.add(p11.state)
    end
end
function v_u_5.prepareSpring(p12) -- name: prepareSpring
    local v13 = p12.state
    if v13.current ~= v13.spring then
        v13.spring:setPosition(v13.tween:getPosition())
        v13.current = v13.spring
    end
end
function v_u_5.prepareTween(p14) -- name: prepareTween
    local v15 = p14.state
    if v15.current ~= v15.tween then
        v15.tween:setPosition(v15.spring:getPosition())
        v15.spring:halt()
        v15.current = v15.tween
    end
end
function v_u_5.start(p16) -- name: start
    -- upvalues: (copy) v_u_10
    p16.state.started = true
    if not p16.state.complete then
        v_u_10.add(p16.state)
    end
end
function v_u_5.stop(p17) -- name: stop
    -- upvalues: (copy) v_u_10
    p17.state.started = false
    v_u_10.remove(p17.state)
end
function v_u_5.idle(p18) -- name: idle
    return p18.state.complete
end
function v_u_5.step(p19, p20) -- name: step
    -- upvalues: (copy) v_u_10
    return v_u_10.update(p19.state, p20)
end
function v_u_5.configure(p21, p22) -- name: configure
    if p22.spring then
        p21.state.spring:configure(p22.spring)
    end
    if p22.tween then
        p21.state.tween:configure(p22.tween)
    end
    if not p21.state.current:idle() then
        p21:scheduleUpdate()
    end
end
function v_u_5.getPosition(p23) -- name: getPosition
    return p23.state.current:getPosition()
end
function v_u_5.getVelocity(p24) -- name: getVelocity
    return p24.state.spring:getVelocity()
end
function v_u_5.getGoal(p25) -- name: getGoal
    return p25.state.current:getGoal()
end
function v_u_5.setPosition(p26, p27) -- name: setPosition
    p26.state.current:setPosition(p27)
    if not p26.state.current:idle() then
        p26:scheduleUpdate()
    end
end
function v_u_5.setVelocity(p28, p29) -- name: setVelocity
    if p28.state.current == p28.state.spring then
        p28.state.spring:setVelocity(p29)
        if not p28.state.current:idle() then
            p28:scheduleUpdate()
        end
    end
end
function v_u_5.setGoal(p30, p31, p32) -- name: setGoal
    if p32 then
        if p32.spring then
            return p30:spring(p31, p32.spring)
        end
        if p32.tween then
            return p30:tween(p31, p32.tween)
        end
    end
    p30.state.current:setGoal(p31)
    if not p30.state.current:idle() then
        p30:scheduleUpdate()
    end
end
function v_u_5.spring(p33, p34, p35) -- name: spring
    p33:prepareSpring()
    p33.state.spring:setGoal(p34, p35)
    if not p33.state.spring:idle() then
        p33:scheduleUpdate()
    end
end
function v_u_5.tween(p36, p37, p38) -- name: tween
    p36:prepareTween()
    p36.state.tween:setGoal(p37, p38)
    if not p36.state.tween:idle() then
        p36:scheduleUpdate()
    end
end
function v_u_5.onChange(p39, p40) -- name: onChange
    return p39.state.onChange(p40)
end
function v_u_5.onComplete(p41, p42) -- name: onComplete
    return p41.state.onComplete(p42)
end
function v_u_5.destroy(p43) -- name: destroy
    p43:stop()
end
return {
    ["scheduler"] = v_u_10,
    ["createMotion"] = function(p44, p45) -- name: createMotion
        -- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5
        local v46 = p45 or {}
        local v47 = v_u_3.createSpring
        local v48 = v46.spring
        if v48 ~= nil and v48.start == true then
            v48 = table.clone(v48)
            v48.start = nil
        end
        local v_u_49 = v47(p44, v48)
        local v50 = v_u_4.createTween
        local v51 = v46.tween
        if v51 ~= nil and v51.start == true then
            v51 = table.clone(v51)
            v51.start = nil
        end
        local v_u_52 = v50(p44, v51)
        local v53
        if v46.tween then
            v53 = v_u_52
        else
            v53 = v_u_49
        end
        local v54, v_u_55 = v_u_2()
        local v56, v57 = v_u_2()
        local v_u_58 = {
            ["spring"] = nil,
            ["tween"] = nil,
            ["current"] = nil,
            ["started"] = false,
            ["complete"] = true,
            ["onChange"] = nil,
            ["onComplete"] = nil,
            ["fireComplete"] = nil,
            ["spring"] = v_u_49,
            ["tween"] = v_u_52,
            ["current"] = v53,
            ["onChange"] = v54,
            ["onComplete"] = v56,
            ["fireComplete"] = v57
        }
        local v59 = v_u_5
        local v60 = setmetatable({
            ["state"] = v_u_58
        }, v59)
        if v46.start then
            v60:start()
        end
        v_u_49:onChange(function(p61, p62)
            -- upvalues: (copy) v_u_58, (copy) v_u_49, (copy) v_u_55
            if v_u_58.current == v_u_49 then
                v_u_55(p61, p62)
            end
        end)
        v_u_52:onChange(function(p63, p64)
            -- upvalues: (copy) v_u_58, (copy) v_u_52, (copy) v_u_55
            if v_u_58.current == v_u_52 then
                v_u_55(p63, p64)
            end
        end)
        return v60
    end
}
