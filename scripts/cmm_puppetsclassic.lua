--[[------------------------------------------------------

    [ Modded Puppets Public Mod API ]
    [ This file is meant to be required by other Mods ]

    * Import the Modded Puppets API
        require("cmm_puppetsclassic")

    * Manually add custom Character
        GLOBAL.CMMRegisterPuppetCharacter("character_prefab")

--]]------------------------------------------------------

local MODS_IN_MENU_MOD = "workshop-2415978456"
local MODDED_SKINS_MOD = "workshop-2812783478"

-- Modded characters can only appear while both Mods in Menu and Modded Skins Mod are enabled.
local function IsModdedCharactersAllowed()
    if not KnownModIndex:IsModEnabled(MODS_IN_MENU_MOD) then
        return false
    end

    local modded_skins_enabled = KnownModIndex:IsModEnabledAny(MODDED_SKINS_MOD)
    or type(KnownModIndex.IsMiMEnabled) == "function" and KnownModIndex:IsMiMEnabled(MODDED_SKINS_MOD)

    -- They save mods in here, can't use "KnownModIndex:IsModEnabled" for Modded Skins since it's server-side.
    local mim_enabled_mods = rawget(_G, "MiM_Enabled_Mods")

    if not modded_skins_enabled and type(mim_enabled_mods) == "table" then
        modded_skins_enabled = mim_enabled_mods[MODDED_SKINS_MOD] ~= nil
    end

    return modded_skins_enabled == true
end

global("CMMPuppetCharacters")
CMMPuppetCharacters = CMMPuppetCharacters or {}

if type(CMMPuppetCharacters) ~= "table" then
    error("CMMPuppetCharacters must be a table!")
end

global("CMMRegisterPuppetCharacter")
function CMMRegisterPuppetCharacter(prefab)
    if type(prefab) ~= "string" or prefab == "" then
        error("CMMRegisterPuppetCharacter expects a non-empty prefab name.")
    end

    CMMPuppetCharacters[prefab] = true

    return true
end

global("CMMIsPuppetCharacterAllowed")
function CMMIsPuppetCharacterAllowed(prefab)
    if type(prefab) ~= "string" or prefab == "" then
        return false
    end

    for _, base_prefab in ipairs(DST_CHARACTERLIST or {}) do
        if base_prefab == prefab then
            return true
        end
    end

    return IsModdedCharactersAllowed()
end

global("CMMGetPuppetCharacters")
function CMMGetPuppetCharacters()
    local characters = {}
    local seen = {}

    local function add_character(prefab)
        if CMMIsPuppetCharacterAllowed(prefab) and not seen[prefab] then
            seen[prefab] = true

            table.insert(characters, prefab)
        end
    end

    local function add_list(list)
        if type(list) == "table" then
            for _, prefab in ipairs(list) do
                add_character(prefab)
            end
        end
    end

    add_list(DST_CHARACTERLIST)
    add_list(MODCHARACTERLIST)

    if type(GetFEVisibleCharacterList) == "function" then
        add_list(GetFEVisibleCharacterList())
    end

    for prefab, enabled in pairs(CMMPuppetCharacters) do
        if enabled then
            add_character(prefab)
        end
    end

    return characters
end