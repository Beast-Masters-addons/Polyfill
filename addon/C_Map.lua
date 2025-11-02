_G._G.C_Map = {}

function _G.UnitPosition(unitId)
    local x, y = GetPlayerMapPosition(unitId)
    return x, y
end

function _G.C_Map.GetBestMapForUnit(unitId)
    --https://warcraft.wiki.gg/wiki/API_GetCurrentMapAreaID
    --return GetCurrentMapAreaID()
    return GetZoneText()
end

function _G.C_Map.GetMapInfo()
    local mapFileName, textureHeight = GetMapInfo();
    local mapId, isContinent = GetCurrentMapAreaID()
    local mapType
    if isContinent then
        mapType = 2
    else
        mapType = 3
    end

    return {
        mapId = mapId,
        name = mapFileName,
        mapType = mapType,
    }
end

function _G.C_Map.GetMapChildrenInfo(uiMapID, mapType, allDescendants)
    return {}
end

function _G.C_Map.GetWorldPosFromMapPos(uiMapID, mapPosition)

end

function _G.C_Map.GetPlayerMapPosition(uiMapID, unitToken)
    local x, y = GetPlayerMapPosition(unitToken)
    return CreateVector2D(x, y)
end

--local tourist = _G.LibStub.libs["LibTourist-3.0"]
--[[local tourist = _G.LibStub("LibTourist-3.0")
--LibTourist-3.0

function tourist.GetLevelString(zone)
    print('GetLevelString', zone)
    local low, high = tourist:GetLevel(zone)
    print('GetLevelString', zone, low, high)

end]]
--Mixin(WorldMapFrame, MapCanvasMixin)