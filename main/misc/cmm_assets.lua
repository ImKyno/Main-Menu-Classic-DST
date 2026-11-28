local _G              = GLOBAL
local resolvefilepath = _G.resolvefilepath

Assets =
{
    Asset("ANIM",  "anim/cmm_portal_scene_classic.zip"),

    Asset("IMAGE", "images/cmm_motdclassic.tex"),
    Asset("ATLAS", "images/cmm_motdclassic.xml"),

    Asset("IMAGE", "images/cmm_updatesclassic.tex"),
    Asset("ATLAS", "images/cmm_updatesclassic.xml"),
}

local loaded_builds = {}

local function AddItemBuildAssets(items)
    for _, item in ipairs(items) do
        local build
        local active = true

        if type(item) == "string" then
            build = item
        else
            build = item.build
            active = item.condition == nil or item.condition
        end

        if active and build ~= nil and build ~= "" and not loaded_builds[build] then
            table.insert(Assets, Asset("ANIM", "anim/"..build..".zip"))
            loaded_builds[build] = true
        end
    end
end

AddItemBuildAssets(TUNING.CMM_MAINSCREEN.TOOL_LIST)
AddItemBuildAssets(TUNING.CMM_MAINSCREEN.TORSO_LIST)
AddItemBuildAssets(TUNING.CMM_MAINSCREEN.HAT_LIST)
AddItemBuildAssets(TUNING.CMM_MAINSCREEN.BUILD_LIST)

if TUNING.CMM_OPTIONS.REDUX_ITEMS then
    AddItemBuildAssets(TUNING.CMM_MAINSCREEN.REDUX_TOOL_LIST)
    AddItemBuildAssets(TUNING.CMM_MAINSCREEN.REDUX_TORSO_LIST)
    AddItemBuildAssets(TUNING.CMM_MAINSCREEN.REDUX_HAT_LIST)
end