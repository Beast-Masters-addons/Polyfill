local UnitRaceOriginal = _G.UnitRace

local UnitRace = function(name)
    local localizedRaceName, englishRaceName = UnitRaceOriginal(name)
    --print(('Unit race polyfill %s'):format(englishRaceName))
    local races = {
        ["Human"] = 1,
        ["Orc"] = 2,
        ["Dwarf"] = 3,
        ["NightElf"] = 4,
        ["Undead"] = 5,
        ["Tauren"] = 6,
        ["Gnome"] = 7,
        ["Troll"] = 8,
        ["Goblin"] = 9,
        ["BloodElf"] = 10,
        ["Draenei"] = 11,
    }
    return localizedRaceName, englishRaceName, races[englishRaceName]
end

_G.UnitRace = UnitRace

local UnitClassOriginal = _G.UnitClass

local UnitClass = function(unit)
    local className, classFilename = UnitClassOriginal(unit)

    local classes = {
        ["Warrior"] = 1,
        ["Paladin"] = 2,
        ["Hunter"] = 3,
        ["Rogue"] = 4,
        ["Priest"] = 5,
        ["Death Knight"] = 6,
        ["Shaman"] = 7,
        ["Mage"] = 8,
        ["Warlock"] = 9,
        ["Monk"] = 10,
        ["Druid"] = 11,
        ["Demon Hunter"] = 12,
        ["Evoker"] = 13,
    }

    return className, classFilename, classes[className]
end
_G.UnitClass = UnitClass

function UnitInAnyGroup()
    return UnitClass("Party1") ~= nil
end
