_G._G.C_Timer = {}

local ace_timer, minor = _G.LibStub("AceTimer-3.0")
print(('Ace timer minor %d'):format(minor))


--function _G.C_Timer.NewTimer(seconds, callback)
--
--end

--function _G.C_Timer.NewTicker(seconds, iterations)
--
--end

function _G.C_Timer.After(seconds, callback)
    --print(('Schedule %s after %d seconds'):format(tostring(callback), seconds))
    ace_timer:ScheduleTimer(callback, seconds)
end

_G.C_Timer.NewTimer = _G.C_Timer.After