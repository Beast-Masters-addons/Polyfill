---GetCurrentRegion
---https://warcraft.wiki.gg/wiki/API_GetCurrentRegion
function _G.GetCurrentRegion()
    return 3 --Retail EU
end

local GetNetStatsOriginal = _G.GetNetStats
function _G.GetNetStats()
    local dl, up, latencyHome, latencyWorld = GetNetStatsOriginal()
    return dl, up, latencyHome, latencyWorld or latencyHome
end

function IsOnGlueScreen()
    return true
end

local GetChannelListOriginal = _G.GetChannelList
function GetChannelList()
    local channels_out = {}
    local i_out = 1
    local channels = { GetChannelListOriginal() }
    for i = 1, #channels, 2 do
        channels_out[i_out] = channels[i] --Id
        channels_out[i_out + 1] = channels[i + 1] --Name
        channels_out[i_out + 2] = false --Disabled
        i_out = i_out + 3
    end
    return unpack(channels_out)
end

function GetMaxLevelForLatestExpansion()
    return 80
end

