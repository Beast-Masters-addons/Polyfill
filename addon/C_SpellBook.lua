_G.C_SpellBook = {}

function _G.C_SpellBook.IsSpellKnown(spellID, spellBank)
    local name = GetSpellInfo(spellID)
    local spellName = GetSpellName(name) --Only WoW 3.x or lower
    return spellName ~= nil
end

function IsPlayerSpell(spellID)
    return _G.C_SpellBook.IsSpellKnown(spellID)
end