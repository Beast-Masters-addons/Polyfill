local widget_versions = {
    BlizOptionsGroup = 10,
}

local gui = _G.LibStub.libs["AceGUI-3.0"]
function gui:GetWidgetVersion(widget)
    local version = gui.WidgetVersions[widget]
    print(debugstack())
    error("Call to GetWidgetVersion")
    --print("get version", widget, version)
end