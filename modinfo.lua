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

󰀌 Mod Version: 1.1-A
󰀧 Update: Custom Characters
]],
        pt  =
[[
󰀂 Recria o estilo clássico do Menu Principal de 2016!

󰀔 Encontrou um Bug? Tem uma sugestão? Entre em nosso Discord!

󰀌 Versão do Mod: 1.1-A
󰀧 Update: Personagens Customizáveis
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
                "Choose if characters can play new idle animations.",
                pt  = "Escolha se personagens podem tocar novas animações.",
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

        REDUX_ITEMS =
        {
            NAME =
            {
                "New Equipments - Character",
                pt  = "Novos Equipamentos - Personagem",
            },

            HOVER =
            {
                "Choose if characters can use new equipments.",
                pt  = "Escolha se personagens podem usar novos equipamentos.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Characters can only use classic equipment.",
                    pt  = "Personagens só podem usar equipamentos clássicos.",
                },

                ENABLED =
                {
                    "Characters can use new equipments alongside the classic ones.",
                    pt  = "Personagens podem usar novos equipamentos além dos clássicos.",
                },
            },
        },

        REDUX_AMOUNT =
        {
            NAME =
            {
                "Display Amount - Character",
                pt  = "Quantidade - Personagem",
            },

            HOVER =
            {
                "Choose how many characters to be displayed, up to 18 characters.",
                pt  = "Escolha quantos personagens exibir, até 18 personagens.",
            },

            HOVER_OPTIONS =
            {
                " Characters will displayed.",
                pt = " Personagens serão exibidos.",
            },
        },

        REDUX_PUPPETS =
        {
            NAME =
            {
                "Custom Mode - Character",
                pt = "Modo Personalizado - Personagem",
            },

            HOVER =
            {
                "Choose to replace the regular Characters with Customizable Characters.",
                pt = "Escolha substituir os Personagens regulares por Personagens Customizáveis.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Regular Characters will be displayed.",
                    pt  = "Personagens Regulares serão exibidos.",
                },

                ENABLED =
                {
                    "Regular Characters will be replaced with Customizable Characters.",
                    pt  = "Personagens Regulares serão substituídos por Personagens Customizáveis.",
                },
            },
        },

        MISC_PORTAL_STYLE =
        {
            NAME =
            {
                "Portal Style - Misc",
                pt  = "Estilo do Portal - Misc",
            },

            HOVER =
            {
                "Choose the Portal style to be displayed.",
                pt  = "Escolha o estilo do Portal a ser exibido.",
            },

            HOVER_OPTIONS =
            {
                MAXWELL =
                {
                    "Jury-Rigged",
                    pt  = "Jury-Rigged",

                    DESCRIPTION =
                    {
                        "Portal style will be set to Jury-Rigged.",
                        pt = "A aparência do portal será a do Jury-Rigged.",
                    },
                },

                CHARLIE =
                {
                    "Florid Postern",
                    pt  = "Florid Postern",

                    DESCRIPTION =
                    {
                        "Portal style will be set to Florid Postern.",
                        pt = "A aparência do portal será a do Florid Postern.",
                    },
                },
            },
        },

        MISC_PORTAL_SOUND =
        {
            NAME =
            {
                "Portal Volume - Misc",
                pt  = "Volume do Portal - Misc",
            },

            HOVER =
            {
                "Choose the volume when Characters appear through the Portal.",
                pt  = "Escolha o volume quando Personagens aparecem pelo Portal.",
            },

            HOVER_OPTIONS =
            {
                "Portal volume will be set to ",
                pt = "O volume do portal será colocado em ",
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
                "Choose if the Message of the Day should be displayed.",
                pt  = "Escolha se a Mensagem do Dia deve ser exibida.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Message of the Day will not be displayed.",
                    pt  = "A Mensagem do Dia não será exibida.",
                },

                ENABLED =
                {
                    "Message of the Day will be displayed.",
                    pt  = "A Mensagem do Dia será exibida.",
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
                "Choose if the Current Update Card should be displayed.",
                pt  = "Escolha se a Atualização Atual deve ser exibida.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Current Update Card will not be displayed.",
                    pt  = "A Atualização Atual não será exibida.",
                },

                ENABLED =
                {
                    "Current Update Card will be displayed.",
                    pt  = "A Atualização Atual será exibida.",
                },
            },
        },

        MISC_SHOW_SUBMENU =
        {
            NAME =
            {
                "Show Submenu - Misc",
                pt  = "Mostrar Submenu - Misc",
            },

            HOVER =
            {
                "Choose if the Submenu at the bottom right corner should be displayed.",
                pt  = "Escolha se o Submenu no canto inferior direito deve ser exibido.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Submenu will not be displayed.",
                    pt  = "O Submenu não será exibido.",
                },

                ENABLED =
                {
                    "Submenu will be displayed.",
                    pt  = "O Submenu será exibido.",
                },
            },
        },

        MISC_SHOW_RELEASE =
        {
            NAME =
            {
                "Show Version Code - Misc",
                pt  = "Mostrar Código da Versão - Misc",
            },

            HOVER =
            {
                "Choose if the Version Code at the bottom left corner should be displayed.",
                pt  = "Escolha se o Código da Versão no canto inferior esquerdo deve ser exibido.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "Version Code will not be displayed.",
                    pt  = "O Código da Versão não será exibido.",
                },

                ENABLED =
                {
                    "Version Code will be displayed.",
                    pt  = "O Código da Versão será exibido.",
                },
            },
        },

        MISC_SHOW_DEBUG =
        {
            NAME =
            {
                "Debug Mode - Misc",
                pt  = "Modo de Depuração - Misc",
            },

            HOVER =
            {
                "Choose if the console should print a lot of debug stuff.\nOnly enable this if you know what you are doing.",
                pt  = "Escolha se o console deve printar várias coisas de depuração.\nSomente habilite isso se você souber o que está fazendo.",
            },

            HOVER_OPTIONS =
            {
                DISABLED =
                {
                    "The console will not print anything related to debug.",
                    pt  = "O console não irá printar nada relacionado a depuração.",
                },

                ENABLED =
                {
                    "The console will print useful stuff for debug purposes.",
                    pt  = "O console irá printar várias coises úteis para depuração.",
                },
            },
        },
    },
}

name                         = ChooseTranslationTable(STRINGS.NAME)
version                      = "1.1-A"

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
    local NONE_OPTIONS                    = GetNoneOptions()

    local SEPARATOR_LABEL                 = "- - - - - - - - - - - - - -"
    local SEPARATOR_HOVER                 = "- - - - - - - - - - - - - -"

    local REDUX_AMOUNT_LABEL              = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_AMOUNT.NAME)
    local REDUX_AMOUNT_HOVER              = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_AMOUNT.HOVER)
    local REDUX_AMOUNT_OPTIONS            = {}
    local REDUX_AMOUNT_DESCRIPTION        = { "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18" }
    local REDUX_AMOUNT_HOVER_OPTIONS      = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_AMOUNT.HOVER_OPTIONS)

    for index = 1, 17 do
        local count = index + 1

        REDUX_AMOUNT_OPTIONS[index]       =
        {
            description                   = REDUX_AMOUNT_DESCRIPTION[index],
            hover                         = REDUX_AMOUNT_DESCRIPTION[index]..REDUX_AMOUNT_HOVER_OPTIONS,
            data                          = count,
        }
    end

    local REDUX_PUPPETS_LABEL             = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_PUPPETS.NAME)
    local REDUX_PUPPETS_HOVER             = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_PUPPETS.HOVER)
    local REDUX_PUPPETS_OPTIONS           =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_PUPPETS.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_PUPPETS.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    local REDUX_ANIMS_LABEL               = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.NAME)
    local REDUX_ANIMS_HOVER               = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.HOVER)
    local REDUX_ANIMS_OPTIONS             =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ANIMS.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    local REDUX_ITEMS_LABEL               = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ITEMS.NAME)
    local REDUX_ITEMS_HOVER               = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ITEMS.HOVER)
    local REDUX_ITEMS_OPTIONS             =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ITEMS.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.REDUX_ITEMS.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    local MISC_PORTAL_STYLE_LABEL         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_STYLE.NAME)
    local MISC_PORTAL_STYLE_HOVER         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_STYLE.HOVER)
    local MISC_PORTAL_STYLE_OPTIONS       =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_STYLE.HOVER_OPTIONS.MAXWELL),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_STYLE.HOVER_OPTIONS.MAXWELL.DESCRIPTION),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_STYLE.HOVER_OPTIONS.CHARLIE),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_STYLE.HOVER_OPTIONS.CHARLIE.DESCRIPTION),
            data                          = true
        },
    }

    local MISC_PORTAL_SOUND_LABEL         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_SOUND.NAME)
    local MISC_PORTAL_SOUND_HOVER         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_SOUND.HOVER)
    local MISC_PORTAL_SOUND_OPTIONS       = {}
    local MISC_PORTAL_SOUND_DESCRIPTION   = { "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }
    local MISC_PORTAL_SOUND_HOVER_OPTIONS = ChooseTranslationTable(STRINGS.SETTINGS.MISC_PORTAL_SOUND.HOVER_OPTIONS)

    for index = 1, 11 do
        local volume = (index - 1) * 0.10

        MISC_PORTAL_SOUND_OPTIONS[index]  =
        {
            description                   = MISC_PORTAL_SOUND_DESCRIPTION[index],
            hover                         = MISC_PORTAL_SOUND_HOVER_OPTIONS..MISC_PORTAL_SOUND_DESCRIPTION[index]..".",
            data                          = volume,
        }
    end

    local MISC_SHOW_MOTD_LABEL            = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.NAME)
    local MISC_SHOW_MOTD_HOVER            = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.HOVER)
    local MISC_SHOW_MOTD_OPTIONS          =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_MOTD.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    local MISC_SHOW_UPDATE_LABEL          = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.NAME)
    local MISC_SHOW_UPDATE_HOVER          = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.HOVER)
    local MISC_SHOW_UPDATE_OPTIONS        =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_UPDATE.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    local MISC_SHOW_SUBMENU_LABEL         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_SUBMENU.NAME)
    local MISC_SHOW_SUBMENU_HOVER         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_SUBMENU.HOVER)
    local MISC_SHOW_SUBMENU_OPTIONS       =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_SUBMENU.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_SUBMENU.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    local MISC_SHOW_RELEASE_LABEL         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_RELEASE.NAME)
    local MISC_SHOW_RELEASE_HOVER         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_RELEASE.HOVER)
    local MISC_SHOW_RELEASE_OPTIONS       =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_RELEASE.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_RELEASE.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    local MISC_SHOW_DEBUG_LABEL           = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_DEBUG.NAME)
    local MISC_SHOW_DEBUG_HOVER           = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_DEBUG.HOVER)
    local MISC_SHOW_DEBUG_OPTIONS         =
    {
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_DEBUG.HOVER_OPTIONS.DISABLED),
            data                          = false
        },
        {
            description                   = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
            hover                         = ChooseTranslationTable(STRINGS.SETTINGS.MISC_SHOW_DEBUG.HOVER_OPTIONS.ENABLED),
            data                          = true
        }
    }

    return
    {
        {
            name                          = "REDUX_AMOUNT",
            label                         = REDUX_AMOUNT_LABEL,
            hover                         = REDUX_AMOUNT_HOVER,
            options                       = REDUX_AMOUNT_OPTIONS,
            default                       = 2
        },
        {
            name                          = "REDUX_PUPPETS",
            label                         = REDUX_PUPPETS_LABEL,
            hover                         = REDUX_PUPPETS_HOVER,
            options                       = REDUX_PUPPETS_OPTIONS,
            default                       = false
        },
        {
            name                          = "REDUX_ANIMS",
            label                         = REDUX_ANIMS_LABEL,
            hover                         = REDUX_ANIMS_HOVER,
            options                       = REDUX_ANIMS_OPTIONS,
            default                       = true
        },
        {
            name                          = "REDUX_ITEMS",
            label                         = REDUX_ITEMS_LABEL,
            hover                         = REDUX_ITEMS_HOVER,
            options                       = REDUX_ITEMS_OPTIONS,
            default                       = true
        },
        {
            name                          = "SEPARATOR",
            label                         = SEPARATOR_LABEL,
            hover                         = SEPARATOR_HOVER,
            options                       = NONE_OPTIONS,
            default                       = false
        },
        {
            name                          = "MISC_PORTAL_STYLE",
            label                         = MISC_PORTAL_STYLE_LABEL,
            hover                         = MISC_PORTAL_STYLE_HOVER,
            options                       = MISC_PORTAL_STYLE_OPTIONS,
            default                       = true
        },
        {
            name                          = "MISC_PORTAL_SOUND",
            label                         = MISC_PORTAL_SOUND_LABEL,
            hover                         = MISC_PORTAL_SOUND_HOVER,
            options                       = MISC_PORTAL_SOUND_OPTIONS,
            default                       = 1.00
        },
        {
            name                          = "MISC_SHOW_MOTD",
            label                         = MISC_SHOW_MOTD_LABEL,
            hover                         = MISC_SHOW_MOTD_HOVER,
            options                       = MISC_SHOW_MOTD_OPTIONS,
            default                       = true
        },
        {
            name                          = "MISC_SHOW_UPDATE",
            label                         = MISC_SHOW_UPDATE_LABEL,
            hover                         = MISC_SHOW_UPDATE_HOVER,
            options                       = MISC_SHOW_UPDATE_OPTIONS,
            default                       = true
        },
        {
            name                          = "MISC_SHOW_SUBMENU",
            label                         = MISC_SHOW_SUBMENU_LABEL,
            hover                         = MISC_SHOW_SUBMENU_HOVER,
            options                       = MISC_SHOW_SUBMENU_OPTIONS,
            default                       = true
        },
        {
            name                          = "MISC_SHOW_RELEASE",
            label                         = MISC_SHOW_RELEASE_LABEL,
            hover                         = MISC_SHOW_RELEASE_HOVER,
            options                       = MISC_SHOW_RELEASE_OPTIONS,
            default                       = true
        },
        {
            name                          = "SEPARATOR",
            label                         = SEPARATOR_LABEL,
            hover                         = SEPARATOR_HOVER,
            options                       = NONE_OPTIONS,
            default                       = false
        },
        {
            name                          = "MISC_SHOW_DEBUG",
            label                         = MISC_SHOW_DEBUG_LABEL,
            hover                         = MISC_SHOW_DEBUG_HOVER,
            options                       = MISC_SHOW_DEBUG_OPTIONS,
            default                       = false
        },
    }
end

configuration_options = {}

AddConfigurationOptions(configuration_options, GetGeneralOptions())