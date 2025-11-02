--- Extract itemId from a link
--- @param itemLink string Item link
--- @return number Item ID
local function itemIdFromLink(itemLink)
    if itemLink == nil then
        return nil
    end
    return tonumber(string.match(itemLink, "item:(%d+)"))
end

_G.C_Container = {}

function _G.C_Container.GetContainerItemInfo(bagID, slot)
    local icon, itemCount, locked, quality, readable, lootable,
    itemLink, isFiltered, noValue, itemID, isBound = _G.GetContainerItemInfo(bagID, slot)
    if not itemID and itemLink then
        itemID = itemIdFromLink(itemLink)
    end
    --print(('Polyfill item bag %d slot %d'):format(bagID, slot), itemID)
    return {
        hasLoot = lootable,
        hyperlink = itemLink,
        iconFileID = icon,
        hasNoValue = noValue,
        isLocked = locked,
        itemID = itemID,
        isBound = isBound,
        stackCount = itemCount,
        isFiltered = isFiltered,
        isReadable = readable,
        quality = quality,
    }
end
_G.C_Container.GetContainerNumSlots = _G.GetContainerNumSlots
_G.C_Container.PickupContainerItem = _G.PickupContainerItem
_G.C_Container.GetContainerNumFreeSlots = _G.GetContainerNumFreeSlots
_G.C_Container.GetBagName = _G.GetBagName