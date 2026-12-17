local CURSED_CONFRONTATION_2 =
{
    image =
    {
        atlas   = "images/cmm_updatesclassic.xml",
        tex     = "cursed_confrontation_2.tex",
        x       = 0,
        y       = 175,
        scale_x = 1,
        scale_y = 1,
    },

    event       = STRINGS.UI.SANDBOXMENU.SPECIAL_EVENTS.HALLOWED_NIGHTS,

    title_y     = 30,
    subtitle_y  = 7,
    event_y     = -18,

    bg_scale_x  = 1.25,
    bg_scale_y  = 1.50,
}

local WINTERS_FEAST_2026 =
{
    image =
    {
        atlas   = "images/cmm_updatesclassic.xml",
        tex     = "winters_feast_2026.tex",
        x       = 0,
        y       = 175,
        scale_x = 1,
        scale_y = 1,
    },

    event       = STRINGS.UI.SANDBOXMENU.SPECIAL_EVENTS.WINTERS_FEAST,

    title_y     = 30,
    subtitle_y  = 7,
    event_y     = -18,

    bg_scale_x  = 1.25,
    bg_scale_y  = 1.50,
}

return
{
    CURSED_CONFRONTATION_2 = CURSED_CONFRONTATION_2,
    WINTERS_FEAST_2026     = WINTERS_FEAST_2026,
}