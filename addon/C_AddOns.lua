_G.C_AddOns = {}

function _G.C_AddOns.DisableAddOn(name, character)
    return DisableAddOn(name, character)
end

function _G.C_AddOns.DisableAllAddOns(character)
    return DisableAllAddOns(character)
end

function _G.C_AddOns.DoesAddOnExist(name_arg)
    local name = GetAddOnInfo(name_arg)
    return name ~= nil
end

function _G.C_AddOns.EnableAddOn(name, character)
    return EnableAddOn(name, character)
end

function _G.C_AddOns.EnableAllAddOns(character)
    return EnableAllAddOns(character)
end

function _G.C_AddOns.GetAddOnDependencies(name)
    return GetAddOnDependencies(name)
end

function _G.C_AddOns.GetAddOnEnableState(name, character)
    local _, title, notes, loadable, reason, security = GetAddOnInfo(name)
    if reason == "DISABLED" or reason == nil then
        --print(("%s is disabled"):format(name))
        return 0
    elseif reason == 1 then
        --print(("%s is nil"):format(name))
        return 2
    else
        print(("%s has reason %s"):format(name, reason))
        return 2
    end
end

function _G.C_AddOns.GetAddOnInfo(name)
    return GetAddOnInfo(name)
end

function _G.C_AddOns.GetAddOnMetadata(name, variable)
    return GetAddOnMetadata(name, variable)
end

function _G.C_AddOns.GetAddOnOptionalDependencies(name)
    if _G.GetAddOnOptionalDependencies then
        return GetAddOnOptionalDependencies(name)
    end
end
function _G.C_AddOns.GetNumAddOns()
    return GetNumAddOns()
end

--[[
function _G.C_AddOns.IsAddOnLoadOnDemand(name)
end

function _G.C_AddOns.IsAddOnLoadable(name, character, demandLoaded)
end]]

function _G.C_AddOns.IsAddOnLoaded(name)
    return IsAddOnLoaded(name)
end

function _G.C_AddOns.IsAddonVersionCheckEnabled()
    if _G.IsAddonVersionCheckEnabled then
        return IsAddonVersionCheckEnabled()
    else
        return false
    end
end
function _G.C_AddOns.LoadAddOn(name)
    return LoadAddOn(name)
end

function _G.C_AddOns.ResetAddOns()
    return ResetAddOns()
end

function _G.C_AddOns.ResetDisabledAddOns()
    return ResetDisabledAddOns()
end

function _G.C_AddOns.SaveAddOns()
    return SaveAddOns()
end

function _G.C_AddOns.SetAddonVersionCheck(enabled)
    return SetAddonVersionCheck(enabled)
end
