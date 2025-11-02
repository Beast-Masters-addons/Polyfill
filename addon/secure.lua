--https://warcraft.wiki.gg/wiki/API_secureexecuterange
local function secureexecutenext(tbl, prev, func, ...)
    local key, value = next(tbl, prev)

    if key ~= nil then
        pcall(func, key, value, ...)  -- Errors are silently discarded!
    end

    return key
end

function _G.secureexecuterange(tbl, func, ...)
    local key = nil

    repeat
        secureexecutenext(tbl, key, func, ...)
    until key == nil
end

function _G.SecureCapsuleGet(arg)
    return _G[arg]
end