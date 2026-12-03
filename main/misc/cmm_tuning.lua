local _G       = GLOBAL
local require  = _G.require

TUNING.CMM_OPTIONS =
{
    REDUX_AMOUNT      = GetModConfigData("REDUX_AMOUNT") or 2,
    REDUX_PUPPETS     = GetModConfigData("REDUX_PUPPETS"),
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
        "swap_ruins_bat",

        {
            build         = "swap_ham_bat",
            prefabname    = "hambat",
        },
        {
            build         = "swap_staffs",
            symbol        = "swap_redstaff",
            prefabname    = "firestaff",
        },
    },

    TORSO_LIST =
    {
        "",
        "",
        "",
        "",

        {
            build         = "armor_wood",
            prefabname    = "armorwood",
        },
        {
            build         = "armor_sweatervest",
            prefabname    = "sweatervest",
        },
        {
            build         = "armor_trunkvest_winter",
            prefabname    = "trunkvest_winter",
        },
        {
            build         = "armor_ruins",
            prefabname    = "armorruins",
        },
        {
            build         = "torso_dragonfly",
            prefabname    = "armordragonfly",
        },
        {
            build         = "torso_hawaiian",
            prefabname    = "hawaiianshirt",
        },
        {
            build         = "torso_amulets",
            symbols       = { "blueamulet", "purpleamulet" },
            prefabname    = { "blueamulet", "purpleamulet" },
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
        "hat_winter",
        "hat_spider",
        "hat_catcoon",
        "hat_ice",
        "hat_watermelon",

        {
            build         = "hat_mole",
            opentop_skins =
            {
                molehat_goggles = true
            },
        },
        {
            build         = "hat_football",
            opentop_skins =
            {
                footballhat_adventure = true
            },
        },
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
        "swap_multitool_axe_pickaxe",
        "swap_saddlehorn",
        "swap_thurible",
        "swap_whip",
        "swap_blowdart_pipe",
        "swap_bootleg",
        "swap_bugnet",
        "swap_glasscutter",
        "swap_boomerang",
        "swap_pitchfork",
     -- "swap_diviningrod",
        "swap_compass",
        "swap_oar_monkey",
        "swap_rabbitkingspear",
        "swap_waterballoon",
        "swap_goldenpitchfork",

        {
            build         = "swap_wateringcan",
            prefabname    = "wateringcan",
            namekey       = "WATERINGCAN_NOT_EMPTY",
        },
        {
            build         = "swap_premiumwateringcan",
            prefabname    = "premiumwateringcan",
            namekey       = "PREMIUMWATERINGCAN_NOT_EMPTY",
        },
        {
            build         = "swap_chum_pouch",
            prefabname    = "chum",
        },
        {
            build         = "swap_parasol",
            prefabname    = "grass_umbrella",
        },
        {
            build         = "swap_nightmaresword",
            prefabname    = "nightsword",
        },
        {
            build         = "swap_glassaxe",
            prefabname    = "moonglassaxe",
        },
        {
            build         = "swap_fishingrod_ocean",
            prefabname    = "oceanfishingrod",
        },
        {
            build         = "swap_tornado_stick",
            prefabname    = "staff_tornado",
        },
        {
            build         = "swap_barnacle_burr",
            prefabname    = "waterplant_bomb",
        },
        {
            build         = "swap_blowdart",
            prefabname    = "blowdart_sleep",
            namekey       = "BLOWDART_PIPE",
        },
        {
            build         = "swap_beefalobrush",
            prefabname    = "brush",
        },
        {
            build         = "swap_spike",
            prefabname    = "tentaclespike",
        },
        {
            build         = "swap_goldenhoe",
            prefabname    = "golden_farm_hoe",
        },
        {
            build         = "swap_staffs",
            symbols       = { "swap_greenstaff", "swap_bluestaff", "swap_bluestaff2", "swap_bluestaff3", "swap_opalstaff", "swap_orangestaff", "swap_purplestaff", "swap_yellowstaff" },
            prefabname    = { "greenstaff", "icestaff", "icestaff2", "icestaff3", "opalstaff", "orangestaff", "telestaff", "yellowstaff" },
        },
        {
            build         = "cutless",
            symbol        = "swap_cutless",
        },
        {
            build         = "fence_rotator",
            symbol        = "swap_fence_rotator",
        },
        {
            build         = "swap_lantern",
            symbol        = "swap_lantern",
            render        = "swap_lantern",
            overlay       = "lantern_overlay",
        },
        {
            build         = "swap_eye_shield",
            symbol        = "swap_shield",
            render        = "swap_shield",
            prefabname    = "shieldofterror",
        },
        {
            build         = "swap_houndstooth_blowpipe",
            symbol        = "swap_blowdart_pipe",
            prefabname    = "houndstooth_blowpipe",
        },
        {
            build         = "gnarwail_horn",
            symbol        = "swap_gnarwailhorn",
        },
        {
            build         = "swap_bullkelproot",
            symbol        = "swap_whip",
            prefabname    = "bullkelp_root",
        },
        {
            build         = "thulecitebugnet",
            symbol        = "swap_object",
        },
        {
            build         = "vault_compass",
            symbol        = "swap_compass",
        },
        {
            build         = "pumpkin_bomb",
            symbol        = "swap_pumpkin_bomb",
            condition     = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
        },
        {
            build         = "witchbroom",
            symbol        = "swap_witchbroom",
            condition     = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
        },
        {
            build         = "witchbroom_living_build",
            symbol        = "swap_witchbroom",
            condition     = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
            prefabname    = "witchbroom",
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
            build         = "fumaroleaxe",
            symbols       = { "swap_fumaroleaxe_1", "swap_fumaroleaxe_2", "swap_fumaroleaxe_3", "swap_fumaroleaxe_4" },
            prefabname    = { "fumaroleaxe", "fumaroleaxe_2", "fumaroleaxe_3", "fumaroleaxe_4" },
            namekey       = "FUMAROLEAXE",
            altsymbols    = true,
        },
        {
            build         = "fumarolepickaxe",
            symbols       = { "swap_fumarolepickaxe_1", "swap_fumarolepickaxe_2", "swap_fumarolepickaxe_3", "swap_fumarolepickaxe_4" },
            prefabname    = { "fumarolepickaxe", "fumarolepickaxe_2", "fumarolepickaxe_3", "fumarolepickaxe_4" },
            namekey       = "FUMAROLEPICKAXE",
            altsymbols    = true,
        },
        {
            build         = "fumaroleshovel",
            symbols       = { "swap_fumaroleshovel_1", "swap_fumaroleshovel_2", "swap_fumaroleshovel_3", "swap_fumaroleshovel_4" },
            prefabname    = { "fumaroleshovel", "fumaroleshovel_2", "fumaroleshovel_3", "fumaroleshovel_4" },
            namekey       = "FUMAROLESHOVEL",
            altsymbols    = true,
        },
        {
            build         = "fumarolehammer",
            symbols       = { "swap_fumarolehammer_1", "swap_fumarolehammer_2", "swap_fumarolehammer_3", "swap_fumarolehammer_4" },
            prefabname    = { "fumarolehammer", "fumarolehammer_2", "fumarolehammer_3", "fumarolehammer_4" },
            namekey       = "FUMAROLEHAMMER",
            altsymbols    = true,
        },
        {
            build         = "fumarolehoe",
            symbols       = { "swap_fumarolehoe_1", "swap_fumarolehoe_2", "swap_fumarolehoe_3", "swap_fumarolehoe_4" },
            prefabname    = { "fumarole_farm_hoe", "fumarole_farm_hoe_2", "fumarole_farm_hoe_3", "fumarole_farm_hoe_4" },
            namekey       = "FUMAROLE_FARM_HOE",
            altsymbols    = true,
        },
        {
            build         = "swap_lighter",
            symbol        = "swap_lighter",
            characters    = { "willow" },
        },
        {
            build         = "swap_dumbbell",
            symbol        = "swap_dumbbell",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell",
        },
        {
            build         = "swap_dumbbell_golden",
            symbol        = "swap_dumbbell_golden",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_golden",
        },
        {
            build         = "swap_dumbbell_heat",
            symbol        = "swap_dumbbell_heat",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_heat",
        },
        {
            build         = "swap_dumbbell_heat1",
            symbol        = "swap_dumbbell_heat",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_heat1",
            namekey       = "DUMBBELL_HEAT",
        },
        {
            build         = "swap_dumbbell_heat2",
            symbol        = "swap_dumbbell_heat",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_heat2",
            namekey       = "DUMBBELL_HEAT",
        },
        {
            build         = "swap_dumbbell_heat4",
            symbol        = "swap_dumbbell_heat",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_heat4",
            namekey       = "DUMBBELL_HEAT",
        },
        {
            build         = "swap_dumbbell_heat5",
            symbol        = "swap_dumbbell_heat",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_heat5",
            namekey       = "DUMBBELL_HEAT",
        },
        {
            build         = "swap_dumbbell_marble",
            symbol        = "swap_dumbbell_marble",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_marble",
        },
        {
            build         = "swap_dumbbell_bluegem",
            symbol        = "swap_dumbbell_bluegem",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_bluegem",
        },
        {
            build         = "swap_dumbbell_redgem",
            symbol        = "swap_dumbbell_redgem",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_redgem",
        },
        {
            build         = "swap_dumbbell_gem",
            symbol        = "swap_dumbbell_gem",
            characters    = { "wolfgang" },
            prefabname    = "dumbbell_gem",
        },
        {
            build         = "swap_wx78_drone_zap_remote",
            symbol        = "swap_drone_zap_remote",
            characters    = { "wx78" },
        },
        {
            build         = "swap_lucy_axe",
            symbol        = "swap_lucy_axe",
            characters    = { "woodie" },
            prefabname    = "lucy",
        },
        {
            build         = "walking_stick",
            symbol        = "swap_walking_stick",
            characters    = { "woodie" },
        },
        {
            build         = "spear_wathgrithr_lightning",
            symbol        = "swap_spear_wathgrithr_lightning",
            characters    = { "wathgrithr" },
        },
        {
            build         = "swap_spear_wathgrithr",
            symbol        = "swap_spear_wathgrithr",
            characters    = { "wathgrithr" },
        },
        {
            build         = "swap_wathgrithr_shield",
            symbol        = "swap_shield",
            render        = "wathgrithr_shield",
            characters    = { "wathgrithr" },
        },
        {
            build         = "swap_wortox_nabbag",
            symbols       = { "swap_wortox_nabbag_empty", "swap_wortox_nabbag_medium", "swap_wortox_nabbag_full" },
            characters    = { "wortox" },
            prefabname    = { "wortox_nabbag", "wortox_nabbag_medium", "wortox_nabbag_full" },
            namekey       = "WORTOX_NABBAG",
            altsymbols    = true,
        },
        {
            build         = "swap_wurt_swampbomb",
            symbols       = { "swap_lunar", "swap_shadow" },
            characters    = { "wurt" },
            prefabname    = { "wurt_swampitem_lunar", "wurt_swampitem_shadow" },
            altsymbols    = true,
        },
        {
            build         = "swap_mosquitobomb",
            symbol        = "swap_mosquitobomb",
            characters    = { "wurt" },
        },
    },

    REDUX_TORSO_LIST =
    {
        "armor_sanity",
        "armor_carrotlure",
        "armor_rocky",
        "swap_backpack",
        "swap_icepack",
        "swap_krampus_sack",
        "swap_piggyback",
        "seedpouch",

        {
            build         = "armor_grass",
            prefabname    = "armorgrass",
        },
        {
            build         = "armor_slurper",
            prefabname    = "armorslurper",
        },
        {
            build         = "armor_trunkvest_summer",
            prefabname    = "trunkvest_summer",
        },
        {
            build         = "armor_dreadstone",
            prefabname    = "armordreadstone",
        },
        {
            build         = "armor_marble",
            prefabname    = "armormarble",
        },
        {
            build         = "armor_onemanband",
            symbol        = "swap_body_tall",
            render        = "swap_body_tall",
            prefabname    = "onemanband",
        },
        {
            build         = "armor_skeleton",
            prefabname    = "armorskeleton",
        },
        {
            build         = "armor_slurtleshell",
            symbol        = "swap_body_tall",
            render        = "swap_body_tall",
            prefabname    = "armorsnurtleshell",
        },
        {
            build         = "torso_rain",
            prefabname    = "raincoat",
        },
        {
            build         = "torso_reflective",
            prefabname    = "reflectivevest",
        },
        {
            build         = "torso_amulets",
            symbols       = { "redamulet", "greenamulet", "orangeamulet", "yellowamulet" },
            prefabname    = { "amulet", "greenamulet", "orangeamulet", "yellowamulet" },
        },
        {
            build         = "candybag",
            condition     = _G.IsSpecialEventActive(_G.SPECIAL_EVENTS.HALLOWED_NIGHTS),
        },
        {
            build         = "balloonvest",
            characters    = { "wes" },
        },
        {
            build         = "armor_bramble",
            characters    = { "wormwood" },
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
            build        = "hat_scrap_monocle",
            opentop      = true,
        },
        {
            build        = "hat_earmuffs",
            opentop      = true,
        },
        {
            build        = "hat_flower",
            opentop      = true,
        },
        {
            build        = "hat_ruins",
            opentop      = true,
        },
        {
            build        = "hat_eyebrella",
            opentop      = true,
        },
        {
            build        = "hat_goggles",
            opentop      = true,
        },
        {
            build         = "hat_ghostflower",
            opentop       = true,
            characters    = { "wendy" },
        },
        {
            build         = "hat_woodcarved",
            characters    = { "woodie" },
        },
        {
            build         = "hat_balloon",
            characters    = { "wes" },
        },
        {
            build         = "hat_wathgrithr",
            characters    = { "wathgrithr" },
            opentop_skins =
            {
                wathgrithrhat_flower   = true,
                wathgrithrhat_lunar    = true,
                wathgrithrhat_valkyrie = true,

            },
        },
        {
            build         = "hat_wathgrithr_improved",
            characters    = { "wathgrithr" },
            opentop_skins =
            {
                wathgrithr_improvedhat_flower   = true,
                wathgrithr_improvedhat_lunar    = true,
                wathgrithr_improvedhat_valkyrie = true,
            },
        },
        {
            build         = "hat_roseglasses",
            opentop       = true,
            characters    = { "winona" },
        },
        {
            build         = "hat_walter",
            characters    = { "walter" },
            prefabname    = "walterhat",
        },
    },

    -- Sorted list by me, only used in custom puppets just so it looks pretty.
    SORT_LIST =
    {
        -- Hat Items.

        -- Torso Items.

        -- Tool Items.
    },

    -- Extra builds needed for some characters like Wes.
    BUILD_LIST =
    {
        "player_mime",
        "player_mime2",
    },
}