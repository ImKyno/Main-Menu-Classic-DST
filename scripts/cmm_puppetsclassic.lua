--[[------------------------------------------------------

    [ Modded Puppets Public Mod API ]
    [ This file is meant to be required by other Mods ]

    * Import the Modded Puppets API
        require("cmm_puppetsclassic")

    * Manually add custom Character
        GLOBAL.CMMRegisterPuppetCharacter("character_prefab")

--]]------------------------------------------------------

-- Modded characters can olny appear while Mods in Menu Mod is enabled.
local function IsModsInMenuEnabled()
    return KnownModIndex:IsModEnabled("workshop-2415978456")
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

    return IsModsInMenuEnabled()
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