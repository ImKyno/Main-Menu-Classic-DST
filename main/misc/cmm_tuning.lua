local _G       = GLOBAL
local require  = _G.require

TUNING.CMM_OPTIONS =
{
    REDUX_AMOUNT      = GetModConfigData("REDUX_AMOUNT") or 2,
    REDUX_ANIMS       = GetModConfigData("REDUX_ANIMS"),
    REDUX_ITEMS       = GetModConfigData("REDUX_ITEMS"),
    MISC_PORTAL_STYLE = GetModConfigData("MISC_PORTAL_STYLE"),
    MISC_SHOW_MOTD    = GetModConfigData("MISC_SHOW_MOTD"),
    MISC_SHOW_UPDATE  = GetModConfigData("MISC_SHOW_UPDATE"),
    MISC_SHOW_SUBMENU = GetModConfigData("MISC_SHOW_SUBMENU"),
    MISC_SHOW_RELEASE = GetModConfigData("MISC_SHOW_RELEASE"),
    MISC_SHOW_DEBUG   = GetModConfigData("MISC_SHOW_DEBUG"),
}

TUNING.CMM_MAINSCREEN =
{
    TOOL_LIST =
    {
        "swap_axe",
        "swap_spear",
        "swap_pickaxe",
        "swap_shovel",
        "swap_cane",
        "swap_fishingrod",
        "swap_hammer",
        "swap_batbat",
        "swap_ham_bat",
        "swap_ruins_bat",

        {
            build     = "swap_staffs",
            symbol    = "swap_redstaff",
        },
    },

    TORSO_LIST =
    {
        "",
        "",
        "",
        "",
        "armor_wood",
        "armor_sweatervest",
        "armor_trunkvest_winter",
        "armor_ruins",
        "torso_dragonfly",
        "torso_hawaiian",

        {
            build      = "torso_amulets",
            symbols    = { "blueamulet", "purpleamulet" },
        },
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

    -- New clothing and items.
    REDUX_TOOL_LIST =
    {
        "swap_trident",
        "swap_umbrella",
        "swap_oar",
        "swap_ruins_bat",
        "swap_sleepbomb",
        "swap_goldenpickaxe",
        "swap_goldenshovel",
        "swap_malbatross_beak",
        "swap_nightstick",
        "swap_oar_driftwood",
        "swap_reskin_tool",
        "swap_goldenaxe",
        "swap_goldenhoe",
        "swap_multitool_axe_pickaxe",
        "swap_saddlehorn",
        "swap_spike",
        "swap_thurible",
        "swap_whip",
        "swap_beefalobrush",
        "swap_blowdart",
        "swap_blowdart_pipe",
        "swap_bootleg",
        "swap_bugnet",
        "swap_glasscutter",
        "swap_barnacle_burr",
        "swap_boomerang",
        "swap_wateringcan",
        "swap_pitchfork",
        "swap_premiumwateringcan",
     -- "swap_diviningrod",
        "swap_tornado_stick",
        "swap_fishingrod_ocean",
        "swap_glassaxe",
        "swap_compass",
        "swap_oar_monkey",
        "swap_nightmaresword",
        "swap_parasol",
        "swap_rabbitkingspear",
        "swap_waterballoon",
        "swap_chum_pouch",
        "swap_goldenpitchfork",
        {
            build      = "swap_staffs",
            symbols    = { "swap_greenstaff", "swap_bluestaff", "swap_bluestaff2", "swap_bluestaff3", "swap_opalstaff", "swap_orangestaff", "swap_purplestaff", "swap_yellowstaff" },
        },
        {
            build      = "cutless",
            symbol     = "swap_cutless",
        },
        {
            build      = "fence_rotator",
            symbol     = "swap_fence_rotator",
        },
        {
            build      = "swap_lantern",
            symbol     = "swap_lantern",
            render     = "swap_lantern",
            overlay    = "lantern_overlay",
        },
        {
            build      = "swap_eye_shield",
            symbol     = "swap_shield",
            render     = "swap_shield",
        },
        {
            build      = "swap_houndstooth_blowpipe",
            symbol     = "swap_blowdart_pipe",
        },
        {
            build      = "gnarwail_horn",
            symbol     = "swap_gnarwailhorn",
        },
        {
            build      = "swap_bullkelproot",
            symbol     = "swap_whip",
        },
        {
            build      = "thulecitebugnet",
            symbol     = "swap_object",
        },
        {
            build      = "vault_compass",
            symbol     = "swap_compass",
        },
        {
            build      = "pumpkin_bomb",
            symbol     = "swap_pumpkin_bomb",
            condition  = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
        },
        {
            build      = "witchbroom",
            symbol     = "swap_witchbroom",
            condition  = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
        },
        {
            build      = "witchbroom_living_build",
            symbol     = "swap_witchbroom",
            condition  = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
        },
        --[[
        {
            build      = "queen_torch",
            symbol     = "swap_queen_torch",
        },
        {
            build      = "king_cane",
            symbol     = "swap_king_cane_art",
        },
        ]]--
        {
            build      = "fumaroleaxe",
            symbols    = { "swap_fumaroleaxe_1", "swap_fumaroleaxe_2", "swap_fumaroleaxe_3", "swap_fumaroleaxe_4" },
        },
        {
            build      = "fumarolepickaxe",
            symbols    = { "swap_fumarolepickaxe_1", "swap_fumarolepickaxe_2", "swap_fumarolepickaxe_3", "swap_fumarolepickaxe_4" },
        },
        {
            build      = "fumaroleshovel",
            symbols    = { "swap_fumaroleshovel_1", "swap_fumaroleshovel_2", "swap_fumaroleshovel_3", "swap_fumaroleshovel_4" },
        },
        {
            build      = "fumarolehammer",
            symbols    = { "swap_fumarolehammer_1", "swap_fumarolehammer_2", "swap_fumarolehammer_3", "swap_fumarolehammer_4" },
        },
        {
            build      = "fumarolehoe",
            symbols    = { "swap_fumarolehoe_1", "swap_fumarolehoe_2", "swap_fumarolehoe_3", "swap_fumarolehoe_4" },
        },
        {
            build      = "swap_lighter",
            symbol     = "swap_lighter",
            characters = { "willow" },
        },
        {
            build      = "swap_dumbbell",
            symbol     = "swap_dumbbell",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_golden",
            symbol     = "swap_dumbbell_golden",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_heat",
            symbol     = "swap_dumbbell_heat",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_heat1",
            symbol     = "swap_dumbbell_heat",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_heat2",
            symbol     = "swap_dumbbell_heat",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_heat3",
            symbol     = "swap_dumbbell_heat",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_heat4",
            symbol     = "swap_dumbbell_heat",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_heat5",
            symbol     = "swap_dumbbell_heat",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_marble",
            symbol     = "swap_dumbbell_marble",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_bluegem",
            symbol     = "swap_dumbbell_bluegem",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_redgem",
            symbol     = "swap_dumbbell_redgem",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_dumbbell_gem",
            symbol     = "swap_dumbbell_gem",
            characters = { "wolfgang" },
        },
        {
            build      = "swap_wx78_drone_zap_remote",
            symbol     = "swap_drone_zap_remote",
            characters = { "wx78" },
        },
        {
            build      = "swap_lucy_axe",
            symbol     = "swap_lucy_axe",
            characters = { "woodie" },
        },
        {
            build      = "walking_stick",
            symbol     = "swap_walking_stick",
            characters = { "woodie" },
        },
        {
            build      = "spear_wathgrithr_lightning",
            symbol     = "swap_spear_wathgrithr_lightning",
            characters = { "wathgrithr" },
        },
        {
            build      = "swap_spear_wathgrithr",
            symbol     = "swap_spear_wathgrithr",
            characters = { "wathgrithr" },
        },
        {
            build      = "swap_wathgrithr_shield",
            symbol     = "swap_shield",
            render     = "wathgrithr_shield",
            characters = { "wathgrithr" },
        },
        {
            build      = "swap_wortox_nabbag",
            symbols    = { "swap_wortox_nabbag_empty", "swap_wortox_nabbag_medium", "swap_wortox_nabbag_full" },
            characters = { "wortox" },
        },
        {
            build      = "swap_wurt_swampbomb",
            symbols    = { "swap_lunar", "swap_shadow" },
            characters = { "wurt" },
        },
        {
            build      = "swap_mosquitobomb",
            symbol     = "swap_mosquitobomb",
            characters = { "wurt" },
        },
        {
            build      = "swap_mosquitobomb",
            symbol     = "swap_mosquitobomb",
            characters = { "wurt" },
        },
    },

    REDUX_TORSO_LIST =
    {
        "armor_grass",
        "armor_sanity",
        "armor_slurper",
        "armor_trunkvest_summer",
        "armor_carrotlure",
        "armor_dreadstone",
        "armor_marble",
        "armor_onemanband",
        "armor_skeleton",
        "armor_rocky",
        "armor_slurtleshell",
        "swap_backpack",
        "swap_icepack",
        "swap_krampus_sack",
        "swap_piggyback",
        "seedpouch",
        "torso_rain",
        "torso_reflective",

        {
            build      = "torso_amulets",
            symbols    = { "greenamulet", "orangeamulet", "redamulet", "yellowamulet" },
        },
        {
            build      = "candybag",
            condition  = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
        },
        {
            build      = "balloonvest",
            characters = { "wes" },
        },
        {
            build      = "armor_bramble",
            characters = { "wormwood" },
        },
    },

    REDUX_HAT_LIST =
    {
        "hat_straw",
        "hat_feather",
        "hat_bee",
        "hat_miner",
        "hat_bush",
        "hat_walrus",
        "hat_slurtle",
        "hat_rain",
        "hat_red_mushroom",
        "hat_green_mushroom",
        "hat_blue_mushroom",
        "hat_hive",
        "hat_desert",
        "hat_moonstorm_goggles",
        "hat_skeleton",
        "hat_kelp",
        "hat_cookiecutter",
        "hat_nutrientsgoggles",
        "hat_plantregistry",
        "hat_eyemask",
        "hat_antlion",
     -- "hat_mask_doll",
     -- "hat_mask_dollbroken",
     -- "hat_mask_dollrepaired",
     -- "hat_mask_blacksmith",
     -- "hat_mask_mirror",
     -- "hat_mask_queen",
     -- "hat_mask_king",
     -- "hat_mask_tree",
     -- "hat_mask_fool",
        "hat_mask_sage",
        "hat_mask_halfwit",
        "hat_mask_toady",
        "hat_mask_ancient_handmaid",
        "hat_mask_ancient_architect",
        "hat_mask_ancient_mason",
        "hat_monkey_medium",
        "hat_monkey_small",
        "hat_polly_rogers",
        "hat_salty_dog",
        "hat_dreadstone",
        "hat_moon_mushroom",
        "hat_scrap",
     -- "hat_bat_bosscorpse",
        "hat_mask_charlie_boss",

        {
            build     = "hat_scrap_monocle",
            opentop   = true,
        },
        {
            build     = "hat_earmuffs",
            opentop   = true,
        },
        {
            build     = "hat_flower",
            opentop   = true,
        },
        {
            build     = "hat_ruins",
            opentop   = true,
        },
        {
            build     = "hat_eyebrella",
            opentop   = true,
        },
        {
            build     = "hat_goggles",
            opentop   = true,
        },
        {
            build      = "hat_ghostflower",
            opentop    = true,
            characters = { "wendy" },
        },
        {
            build      = "hat_woodcarved",
            characters = { "woodie" },
        },
        {
            build      = "hat_balloon",
            characters = { "wes" },
        },
        {
            build      = "hat_wathgrithr",
            characters = { "wathgrithr" },
        },
        {
            build      = "hat_wathgrithr_improved",
            characters = { "wathgrithr" },
        },
        {
            build      = "hat_inspectacles",
            characters = { "winona" },
        },
        {
            build      = "hat_roseglasses",
            opentop    = true,
            characters = { "winona" },
        },
        {
            build      = "hat_walter",
            characters = { "walter" },
        },
    },

    -- Extra builds needed for some characters like Wes.
    BUILD_LIST =
    {
        "player_mime",
        "player_mime2",
    },
}