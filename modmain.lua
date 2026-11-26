local _G            = GLOBAL
local require       = _G.require
local UpvalueHacker = _G.require("tools/ccm_upvaluehacker")

AddClassPostConstruct("screens/redux/mainscreen", function(self)
    local MultiplayerMainScreenClassic = require("screens/multiplayermainscreenclassic")
    local MultiplayerMainScreen = UpvalueHacker.GetUpvalue(self.OnLoginButton, "MultiplayerMainScreen")

    _G.assert(MultiplayerMainScreen ~= nil, "Could not locate MultiplayerMainScreen in MainScreen:OnLoginButton")

    UpvalueHacker.SetUpvalue(self.OnLoginButton, MultiplayerMainScreenClassic, "MultiplayerMainScreen")
end)