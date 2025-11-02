EXPANSION_NAME0 = "Classic"
EXPANSION_NAME1 = "The Burning Crusade"
EXPANSION_NAME2 = "Wrath of the Lich King"
EXPANSION_NAME3 = "Cataclysm"
EXPANSION_NAME4 = "Mists of Pandaria"
EXPANSION_NAME5 = "Warlords of Draenor"
EXPANSION_NAME6 = "Legion"
EXPANSION_NAME7 = "Battle for Azeroth"
EXPANSION_NAME8 = "Shadowlands"
EXPANSION_NAME9 = "Dragonflight"

ZONE = "Zone"

--https://warcraft.wiki.gg/wiki/WOW_PROJECT_ID
_G.WOW_PROJECT_MAINLINE = 1
_G.WOW_PROJECT_CLASSIC = 2
_G.WOW_PROJECT_BURNING_CRUSADE_CLASSIC = 5
_G.WOW_PROJECT_WRATH_CLASSIC = 11
_G.WOW_PROJECT_CATACLYSM_CLASSIC = 14

_G.WOW_PROJECT_ID = _G.WOW_PROJECT_WRATH_CLASSIC

STAT_AVERAGE_ITEM_LEVEL_EQUIPPED = {
}

function STAT_AVERAGE_ITEM_LEVEL_EQUIPPED:sub(x, y)
    return {}
end

LE_ITEM_QUALITY_ARTIFACT = 6
LE_ITEM_QUALITY_COMMON = 1
LE_ITEM_QUALITY_EPIC = 4
LE_ITEM_QUALITY_HEIRLOOM = 7
LE_ITEM_QUALITY_LEGENDARY = 5
LE_ITEM_QUALITY_POOR = 0
LE_ITEM_QUALITY_RARE = 3
LE_ITEM_QUALITY_UNCOMMON = 2
LE_ITEM_QUALITY_WOW_TOKEN = 8

BAG_ITEM_QUALITY_COLORS = {
    [LE_ITEM_QUALITY_COMMON] = { r = 0.65882, g = 0.65882, b = 0.65882 },
    [LE_ITEM_QUALITY_UNCOMMON] = { r = 0.08235, g = 0.70196, b = 0 },
    [LE_ITEM_QUALITY_RARE] = { r = 0, g = 0.56863, b = 0.94902 },
    [LE_ITEM_QUALITY_EPIC] = { r = 0.78431, g = 0.27059, b = 0.98039 },
    [LE_ITEM_QUALITY_LEGENDARY] = { r = 1, g = 0.50196, b = 0 },
    [LE_ITEM_QUALITY_ARTIFACT] = { r = 0.90196, g = 0.8, b = 0.50196 },
    [LE_ITEM_QUALITY_HEIRLOOM] = { r = 0, g = 0.8, b = 1 },
    [LE_ITEM_QUALITY_WOW_TOKEN] = { r = 0, g = 0.8, b = 1 },
}


PVP_ITEM_LEVEL_TOOLTIP = "Equip: Increases item level to a minimum of %d in Arenas and Battlegrounds.";

_G.Enum = {
    UIMapType = {
        Cosmic = 0,
        World = 1,
        Continent = 2,
        Zone = 3,
        Dungeon = 4,
        Micro = 5,
        Orphan = 6,
    },
    BagIndex = {
        Bankbag = -4,
        Reagentbank = -3,
        Keyring = -2,
        Bank = -1,
        Backpack = 0,
        Bag_1 = 1,
        Bag_2 = 2,
        Bag_3 = 3,
        Bag_4 = 4,
        ReagentBag = 5,
        BankBag_1 = 6,
        BankBag_2 = 7,
        BankBag_3 = 8,
        BankBag_4 = 9,
        BankBag_5 = 10,
        BankBag_6 = 11,
        BankBag_7 = 12,
    }
}
