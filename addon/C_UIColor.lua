C_UIColor = {}

---https://warcraft.wiki.gg/wiki/API_C_UIColor.GetColors
function C_UIColor.GetColors()
    --return _G['GlobalColor']
    local DBColors = {}
    for key, dbColor in ipairs(_G['GlobalColor']) do
        if _G[dbColor.baseTag] == nil then
            --print(('Color %s not found'):format(dbColor.baseTag))
        else
            DBColors[key] = { ['color'] = _G[dbColor.baseTag], ['baseTag'] = dbColor.baseTag }
        end

    end
    return DBColors
end

