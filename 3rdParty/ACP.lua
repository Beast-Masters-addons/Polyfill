---@type Frame
GameMenuFrame:SetSize(195, 250)
local frame = CreateFrame("Button", "GameMenuButtonAddons", GameMenuFrame, "GameMenuButtonTemplate", "GameMenuButtonAddons")
frame:SetText(_G["ADDONS"])
frame:SetPoint("TOP", "GameMenuButtonQuit", "BOTTOM", 0, -1)
---@type Frame
GameMenuButtonContinue:SetPoint("TOP", "GameMenuButtonAddons", "BOTTOM", 0, -1)