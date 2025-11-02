_G.C_ChatInfo = {}
_G.C_ChatInfo.SendAddonMessage = _G.SendAddonMessage

if _G.RegisterAddonMessagePrefix == nil then
    function _G.C_ChatInfo.RegisterAddonMessagePrefix(prefix)
        return 0
    end
else
    _G.C_ChatInfo.RegisterAddonMessagePrefix = _G.RegisterAddonMessagePrefix
end
