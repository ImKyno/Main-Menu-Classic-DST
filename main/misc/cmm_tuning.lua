local _G       = GLOBAL
local require  = _G.require

TUNING.CMM_OPTIONS =
{
    REDUX_ANIMS       = GetModConfigData("REDUX_ANIMS"),
    MISC_PORTAL_STYLE = GetModConfigData("MISC_PORTAL_STYLE"),
    MISC_SHOW_MOTD    = GetModConfigData("MISC_SHOW_MOTD"),
    MISC_SHOW_UPDATE  = GetModConfigData("MISC_SHOW_UPDATE"),
}

TUNING.CMM_MAINSCREEN =
{
    TOOL_LIST =
    {
        "swap_axe",
        "swap_spear",
        "swap_pickaxe",
        "swap_shovel",
        "swap_staffs",
        "swap_cane",
        "swap_fishingrod",
        "swap_hammer",
        "swap_batbat",
        "swap_ham_bat",
    },

    TORSO_LIST =
    {
        "",
        "",
        "",
        "",
        "armor_wood",
        "armor_sweatervest",
        "torso_amulets",
        "armor_trunkvest_winter",
        "armor_ruins",
        "torso_dragonfly",
        "torso_hawaiian",
    },

    HAT_LIST =
    {
        "",
        "",
        "",
        "",
        "hat_top",
        "hat_beefalo",
        "hat_football",
        "hat_winter",
        "hat_spider",
        "hat_catcoon",
        "hat_mole",
        "hat_ice",
        "hat_watermelon",
    },

    -- New equipment for puppets.
    REDUX_TOOL_LIST =
    {

    },

    REDUX_TORSO_LIST =
    {
        
    },

    REDUX_HAT_LIST =
    {

    },
}