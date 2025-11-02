_G.C_Spell = {}

function _G.C_Spell.GetSpellInfo(index, bookType)
    local name, rank, icon, castTime, minRange, maxRange, spellID, originalIcon = GetSpellInfo(index, bookType)
    return {
        name = name,
        iconID = icon,
        originalIconID = originalIcon,
        castTime = castTime,
        minRange = minRange,
        maxRange = maxRange,
        spellID = spellID
    }

end

function _G.C_Spell.IsSpellUsable(spellID)
    return IsUsableSpell(spellID)
end

