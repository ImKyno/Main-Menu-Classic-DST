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