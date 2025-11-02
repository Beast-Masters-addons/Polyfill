local CreateColor = _G.CreateColor

for key, value in pairs(RAID_CLASS_COLORS) do
    RAID_CLASS_COLORS[key] = CreateColor(value.r, value.g, value.b)
end

for _, color in ipairs(GlobalColor) do
    if _G[color['baseTag']] == nil then
        _G[color['baseTag']] = CreateColor(color.r, color.g, color.b)
    --else
    --    print(("Color %s is defined"):format(color['baseTag']))
    end
end