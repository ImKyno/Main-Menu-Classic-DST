local function ChooseTranslationTable(tbl)
    return tbl[locale] or tbl[1]
end

local STRINGS =
{
    NAME =
    {
        "Classic Main Menu",
        pt  = "Menu Principal Clássico",
    },

    DESCRIPTION =
    {
[[
󰀏 Recreates the classic Main Menu look from 2016!

󰀔 Found a bug? Got a suggestion? Head to our Discord!

󰀌 Mod Version: 1.0-A
󰀧 Update: Mod Launch
]],
        pt  =
[[
󰀂 Recria o estilo clássico do Menu Principal de 2016!

󰀔 Encontrou um Bug? Tem uma sugestão? Entre em nosso Discord!

󰀌 Versão do Mod: 1.0-A
󰀧 Update: Lançamento do Mod
]],
    },

    SETTINGS =
    {
        DISABLED =
        {
            "Disabled",
            pt  = "Desativado",
        },

        ENABLED =
        {
            "Enabled",
            pt  = "Ativado",
        },

        GENERAL =
        {
            NAME =
            {
                "General Options",
                pt  = "Opções Gerais",
            },

            HOVER =
            {
                "General Options for the entire Mod.",
                pt  = "Opções Gerais para o Mod inteiro.",
            },
        },

        LANGUAGE =
        {
            NAME =
            {
                "Language",
                pt  = "Idioma",
            },

            HOVER =
            {
                "Choose the language for the mod.\nYou can submit your translation in our Discord.",
                pt  = "Escolha o idioma do Mod.\nVocê pode enviar sua tradução em nosso Discord.",
            },

            HOVER_OPTIONS =
            {
                en  = "English",
                pt  = "Português",

                DESCRIPTION =
                {
                    en  = "Default Localization",
                    pt  = "Autor: Eventide",
                },
            },
        },

        REDUX_ANIMS =
        {
            NAME =
            {
                "New Animations - Character",
                pt  = "Novas Animações - Personagem",
            },

            HOVER =
            {
                "Choose if the characters can play new idle animations.",
                pt  = "Escolha se os personagens podem tocar novas animações.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Characters can only play classic animations.",
                    pt  = "Personagens só podem tocar animações clássicas.",
                },

                ENABLED =
                {
                    "Characters can play new animations alongside the classic ones.",
                    pt  = "Personagens podem tocar animações novas além das clássicas.",
                },
            },
        },

        MISC_SHOW_MOTD =
        {
            NAME =
            {
                "Show MOTD - Misc",
                pt  = "Mostrar MDD - Misc",
            },

            HOVER =
            {
                "Choose if the Message of the Day (MOTD) should be shown.",
                pt  = "Escolha se a Mensagem do Dia (MDD) deve ser mostrada.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Message of the Day (MOTD) will not be shown.",
                    pt  = "A Mensagem do Dia (MDD) não será mostrada.",
                },

                ENABLED =
                {
                    "Message of the Day (MOTD) will be shown.",
                    pt  = "A Mensagem do Dia (MDD) será mostrada.",
                },
            },
        },

        MISC_SHOW_UPDATE =
        {
            NAME =
            {
                "Show Current Update - Misc",
                pt  = "Mostrar Atualização Atual - Misc",
            },

            HOVER =
            {
                "Choose if the Current Update should be shown.",
                pt  = "Escolha se a Atualização Atual deve ser mostrada.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Current Update will not be shown.",
                    pt  = "A Atualização Atual não será mostrada.",
                },

                ENABLED =
                {
                    "Current Update will be shown.",
                    pt  = "A Atualização Atual será mostrada.",
                },
            },
        },
    },
}

name                         = ChooseTranslationTable(STRINGS.NAME)
version                      = "1.0-A"

description                  = ChooseTranslationTable(STRINGS.DESCRIPTION)

author                       = "Kyno 󰀃"
api_version                  = 10

dst_compatible               = true
all_clients_require_mod      = false
client_only_mod              = true

icon                         = "ModiconCMM.tex"
icon_atlas                   = "ModiconCMM.xml"

-- What the fuck ipairs is not available in here (?)
local function AddConfigurationOptions(target, options)
    local i = 1
    local count = #target

    while options[i] ~= nil do
        count = count + 1
        target[count] = options[i]
        i = i + 1
    end
end

local function GetNoneOptions()
    return
    {
        {
            description = "",
            data        = false,
        }
    }
end

local function GetYesNoOptions()
    return
    {
        {
            description = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            data        = false,
        },
        {
            description = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            data        = true,
        },
    }
end

local function GetGeneralOptions()
    local NONE_OPTIONS                  = GetNoneOptions()

    local SEPARATOR_LABEL               = "- - - - - - - - - - - - - -"
    local SEPARATOR_HOVER               = "- - - - - - - - - - - - - -"

    local GENERAL_LABEL                 = ChooseTranslationTable(STRINGS.SETTINGS.GENERAL.NAME)
    local GENERAL_HOVER                 = ChooseTranslationTable(STRINGS.SETTINGS.GENERAL.HOVER)

    local REDUX_ANIMS_LABEL             = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.NAME)
    local REDUX_ANIMS_HOVER             = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.HOVER)
    local REDUX_ANIMS_OPTIONS           =
    {
        {
            description                 = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                       = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.HOVER_OPTIONS.DISABLED),
            data                        = false
        },
        {
            description                 = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                       = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.HOVER_OPTIONS.ENABLED),
            data                        = true
        }
    }

    local MISC_SHOW_MOTD_LABEL          = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.NAME)
    local MISC_SHOW_MOTD_HOVER          = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.HOVER)
    local MISC_SHOW_MOTD_OPTIONS        =
    {
        {
            description                 = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                       = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.HOVER_OPTIONS.DISABLED),
            data                        = false
        },
        {
            description                 = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                       = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.HOVER_OPTIONS.ENABLED),
            data                        = true
        }
    }

    local MISC_SHOW_UPDATE_LABEL        = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.NAME)
    local MISC_SHOW_UPDATE_HOVER        = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.HOVER)
    local MISC_SHOW_UPDATE_OPTIONS      =
    {
        {
            description                 = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                       = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.HOVER_OPTIONS.DISABLED),
            data                        = false
        },
        {
            description                 = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                       = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.HOVER_OPTIONS.ENABLED),
            data                        = true
        }
    }

    return
    {
        --[[
        {
            name                        = "GENERAL",
            label                       = GENERAL_LABEL,
            hover                       = GENERAL_HOVER,
            options                     = NONE_OPTIONS,
            default                     = false
        },
        ]]--

        {
            name                        = "REDUX_ANIMS",
            label                       = REDUX_ANIMS_LABEL,
            hover                       = REDUX_ANIMS_HOVER,
            options                     = REDUX_ANIMS_OPTIONS,
            default                     = true
        },
        {
            name                        = "SEPARATOR",
            label                       = SEPARATOR_LABEL,
            hover                       = SEPARATOR_HOVER,
            options                     = NONE_OPTIONS,
            default                     = false
        },
        {
            name                        = "MISC_SHOW_MOTD",
            label                       = MISC_SHOW_MOTD_LABEL,
            hover                       = MISC_SHOW_MOTD_HOVER,
            options                     = MISC_SHOW_MOTD_OPTIONS,
            default                     = true
        },
        {
            name                        = "MISC_SHOW_UPDATE",
            label                       = MISC_SHOW_UPDATE_LABEL,
            hover                       = MISC_SHOW_UPDATE_HOVER,
            options                     = MISC_SHOW_UPDATE_OPTIONS,
            default                     = true
        },
    }
end

configuration_options = {}

AddConfigurationOptions(configuration_options, GetGeneralOptions())