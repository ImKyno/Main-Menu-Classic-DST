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
󰀏 Reverts the Main Menu to its classic look from 2016!

󰀔 Found a bug? Got a suggestion? Head to our Discord!

󰀌 Mod Version: 1.0-A
󰀧 Update: Mod Launch
]],
        pt  =
[[
󰀂 Reverte o Menu Principal para seu estilo clássico de 2016!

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
                "Character - New Animations",
                pt  = "Personagem - Novas Animações",
            },

            HOVER =
            {
                "Choose if the characters can play new idle animations.",
                pt  = "Escolhe se os personagens podem tocar novas animações.",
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

local SEPARATOR_LABEL   = "- - - - - - - - - - - - - -"
local SEPARATOR_HOVER   = "- - - - - - - - - - - - - -"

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
    }
end

configuration_options = {}

AddConfigurationOptions(configuration_options, GetGeneralOptions())