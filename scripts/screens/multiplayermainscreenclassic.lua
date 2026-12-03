local SkinGifts                 = require("skin_gifts")
local UpdatesClassic            = require("cmm_updatesclassic")
local MOTDsClassic              = require("cmm_motdsclassic")
local ModPuppetsClassic         = require("cmm_puppetsclassic")
local CustomPuppetScreenClassic = require("screens/custompuppetscreenclassic")
local PopupDialogScreen         = require("screens/redux/popupdialog")
local FestivalEventScreen       = require("screens/redux/festivaleventscreen")
local ModsScreen                = require("screens/redux/modsscreen")
local OptionsScreen             = require("screens/redux/optionsscreen")
local CompendiumScreen          = require("screens/redux/compendiumscreen")
local PlayerSummaryScreen       = require("screens/redux/playersummaryscreen")
local QuickJoinScreen           = require("screens/redux/quickjoinscreen")
local ServerListingScreen       = require("screens/redux/serverlistingscreen")
local ServerSlotScreen          = require("screens/redux/serverslotscreen")
local ThankYouPopup             = require("screens/thankyoupopup")
local ItemBoxOpenerPopup        = require("screens/redux/itemboxopenerpopup")
local PurchasePackScreen        = require("screens/redux/purchasepackscreen")
local EmailSignupScreen         = require("screens/emailsignupscreen")
local CreditsScreen             = require("screens/creditsscreen")
local MovieDialog               = require("screens/moviedialog")
local RedeemDialog              = require("screens/redeemdialog")
local Screen                    = require("widgets/screen")
local Button                    = require("widgets/button")
local Menu                      = require("widgets/menu")
local ShadowedText              = require("widgets/redux/shadowedtext")
local Image                     = require("widgets/image")
local Widget                    = require("widgets/widget")
local FriendsManager            = require("widgets/friendsmanager")
local OnlineStatus              = require("widgets/onlinestatus")
local CountdownBetaClassic      = require("widgets/countdownbetaclassic")
local SkinsPuppetClassic        = require("widgets/skinspuppetclassic")
local MOTDClassic               = require("widgets/motdclassic")
local TEMPLATES_CLASSIC         = require("widgets/templates")
local TEMPLATES                 = require("widgets/redux/templates")

local SHOW_DST_DEBUG_HOST_JOIN  = BRANCH == "dev"
local SHOW_QUICKJOIN            = false
local IS_DEV_BUILD              = BRANCH == "dev"

local CUSTOM_PUPPETS_SAVE_KEY   = "cmm_custom_puppets"
local MAX_PUPPET_COUNT          = 18 -- Only increase this if Klei ever add new characters!
local TEST_PUPPETS_ENABLED      = false

-- Testing Puppets!
-- Skin fields use registered skin IDs. Items accept build strings or { build = build, symbol = symbol }.
local TEST_PUPPETS =
{
    {
        prefab        = "willow",
        name          = "Willow",

        skin          =
        {
            base_skin = nil,
            body_skin = nil,
            hand_skin = nil,
            legs_skin = nil,
            feet_skin = nil,
        },

        items         =
        {
            tool      = nil,
            torso     = nil,
            hat       = nil,
        },
    },
    {
        prefab        = "wilson",
        name          = "Wilson",

        skin          =
        {
            base_skin = nil,
            body_skin = nil,
            hand_skin = nil,
            legs_skin = nil,
            feet_skin = nil,
        },

        items         =
        {
            tool      = nil,
            torso     = nil,
            hat       = nil,
        },
    },
}

local function OnMovieDone()
    TheFrontEnd:GetSound():PlaySound(FE_MUSIC, "FEMusic")
    TheFrontEnd:GetSound():PlaySound("dontstarve/together_FE/portal_idle_vines", "FEPortalSFX")
    TheFrontEnd:Fade(FADE_IN, 2)
end

-- Taken from adai's mod to show more than 2 puppets at once.
-- https://steamcommunity.com/sharedfiles/filedetails/?id=1131497597
local function PickN(choices, count)
    local candidates = {}

    for _, choice in ipairs(choices) do
        table.insert(candidates, choice)
    end

    local selected = {}

    for i = 1, math.min(count, #candidates) do
        selected[i] = table.remove(candidates, math.random(#candidates))
    end

    return selected
end

local function GetPuppetData(count)
    local puppet_data = {}

    if count == 2 then
        return
        {
            { endpos = { x = 95, y = -260 }, endscale = .52 },
            { flip = true, endpos = { x = -30, y = -275 }, endscale = .6 },
        }
    end

    local sequence_x = { 6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12 }
    local sequence_y = { 1, 1, 6, 6, 12, 12, 16, 16, 23, 19, 28, 24 }

    local original_row_limit = 12
    local original_row_count = math.min(count, original_row_limit)

    local width = 70 * (1 + .75 * (original_row_limit - original_row_count) / (original_row_limit - 3))
    local offset = original_row_count % 2 == 1 and width / 2 or 0

    for i = 1, original_row_count do
        puppet_data[i] =
        {
            flip = i % 2 == 0,

            endpos =
            {
                x = width * (sequence_x[i] - original_row_limit / 2 - .25) + offset,
                y = -238 - sequence_y[i],
            },

            endscale = .45,
        }
    end

    local front_row_count = count - original_row_count

    for i = 1, front_row_count do
        puppet_data[original_row_count + i] =
        {
            flip = i % 2 == 0,

            endpos =
            {
                x = (i - (front_row_count + 1) / 2) * 140,
                y = -286 - (i % 2) * 4,
            },

            endscale = .42,
        }
    end

    return puppet_data
end

local function GetCustomPuppetCount()
    local requested_count = math.floor(tonumber(TUNING.CMM_OPTIONS.REDUX_AMOUNT) or 2)

    return math.min(MAX_PUPPET_COUNT, math.max(2, requested_count))
end

local function GetDefaultCustomPuppetCharacters()
    local characters = {}

    for _, prefab in ipairs(DST_CHARACTERLIST or {}) do
        if type(prefab) == "string" and prefab ~= "" and Prefabs[prefab] ~= nil then
            table.insert(characters, prefab)
        end
    end

    if #characters == 0 then
        for _, prefab in ipairs(CMMGetPuppetCharacters()) do
            table.insert(characters, prefab)
        end
    end

    return characters
end

local function CopyCustomPuppetValue(value)
    if type(value) ~= "table" then
        return value
    end

    local copy = {}

    for key, entry in pairs(value) do
        copy[key] = CopyCustomPuppetValue(entry)
    end

    return copy
end

local function CustomPuppetValuesEqual(left, right)
    if left == right then
        return true
    elseif type(left) ~= type(right) or type(left) ~= "table" then
        return false
    end

    for key, value in pairs(left) do
        if not CustomPuppetValuesEqual(value, right[key]) then
            return false
        end
    end

    for key, value in pairs(right) do
        if left[key] == nil and value ~= nil then
            return false
        end
    end

    return true
end

local function CreateDefaultCustomPuppets(existing_puppets)
    local characters      = GetDefaultCustomPuppetCharacters()
    local puppets         = {}
    local used_characters = {}
    local puppet_count    = GetCustomPuppetCount()

    for index = 1, puppet_count do
        local existing = existing_puppets ~= nil and existing_puppets[index] or nil

        if existing ~= nil then
            puppets[index] = existing
            used_characters[existing.prefab] = true
        else
            local prefab

            for _, character in ipairs(characters) do
                if not used_characters[character] then
                    prefab = character
                    break
                end
            end

            if prefab == nil and #characters > 0 then
                prefab = characters[(index - 1) % #characters + 1]
            end

            assert(prefab ~= nil, "No characters are available for Custom Puppets.")

            puppets[index] =
            {
                prefab = prefab,
                name   = "",
                skin   = {},
                items  = {},
            }

            used_characters[prefab] = true
        end
    end

    return puppets
end

local function ValidateCustomPuppets(data)
    if type(data) ~= "table" or #data == 0 then
        return nil, nil, nil, "Expected a non-empty puppet list."
    end

    local puppets = CreateDefaultCustomPuppets()

    local unavailable_puppets  = {}
    local unavailable_defaults = {}
    local available_characters = {}

    for _, prefab in ipairs(CMMGetPuppetCharacters()) do
        available_characters[prefab] = true
    end

    for index = 1, math.min(#data, GetCustomPuppetCount()) do
        local puppet = data[index]

        if type(puppet) ~= "table" or type(puppet.prefab) ~= "string" or puppet.prefab == "" then
            return nil, nil, nil, "Invalid puppet record at index "..tostring(index).."."
        end

        local normalized =
        {
            prefab   = puppet.prefab,
            name     = type(puppet.name)     == "string" and puppet.name     or "",
            skin     = type(puppet.skin)     == "table"  and puppet.skin     or {},
            items    = type(puppet.items)    == "table"  and puppet.items    or {},
            skinmode = type(puppet.skinmode) == "string" and puppet.skinmode or nil,
        }

        if available_characters[puppet.prefab] then
            puppets[index] = normalized
            CMMRegisterPuppetCharacter(puppet.prefab)
        else
            unavailable_puppets[index]  = normalized
            unavailable_defaults[index] = CopyCustomPuppetValue(puppets[index])
        end
    end

    puppets = CreateDefaultCustomPuppets(puppets)

    return puppets, unavailable_puppets, unavailable_defaults
end

local function GetAvailableItems(items, character)
    local available = {}

    for _, item in ipairs(items) do
        if type(item) == "string" or ((item.condition == nil or item.condition)
        and (item.characters == nil or table.contains(item.characters, character))) then
            table.insert(available, item)
        end
    end

    return available
end

local function PickUniqueItem(items, used_items)
    local available = {}

    for _, item in ipairs(items) do
        if item == "" or not used_items[item] then
            table.insert(available, item) -- Empty strings represent no equipment and can be shared.
        end
    end

    if #available == 0 then
        return nil
    end

    local item = available[math.random(#available)]

    if item ~= "" then
        used_items[item] = true
    end

    return item
end

local MultiplayerMainScreen = Class(Screen, function(self, prev_screen, profile, offline, session_data)
    Screen._ctor(self, "MultiplayerMainScreen")

    PostProcessor:SetColourCubeData(0, "images/colour_cubes/day05_cc.tex", "images/colour_cubes/dusk03_cc.tex")
    PostProcessor:SetColourCubeLerp(0, 0.05)

    TheSim:SetVisualAmbientColour(0.6, 0.6, 0.6)

    self.profile = profile

    self.offline = offline
    self.session_data = session_data

    self.log = true

    self.custom_puppets_loaded = not TUNING.CMM_OPTIONS.REDUX_PUPPETS
    self.custom_puppets_load_started = false

    self.prev_screen = prev_screen

    self:DoInit()

    self.default_focus = self.menu
    self.entitlements_checked = false

    TheGenericKV:ApplyOnlineProfileData()
end)

function MultiplayerMainScreen:GotoShop( filter_info )
    if (TheFrontEnd:GetIsOfflineMode() or not TheNet:IsOnlineMode()) then
        local error_message

        if TheInventory:HasSupportForOfflineSkins() then
            error_message = STRINGS.UI.MAINSCREEN.STORE_DISABLE
        else
            error_message = STRINGS.UI.MAINSCREEN.ITEMCOLLECTION_DISABLE
        end

        TheFrontEnd:PushScreen(PopupDialogScreen(STRINGS.UI.MAINSCREEN.OFFLINE, error_message,
        {
            {
                text = STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_LOGIN, cb = function()
                    SimReset()
                end
            },
            {
                text = STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_BACK, cb = function()
                    TheFrontEnd:PopScreen()
                end
            },
        }))
    else
        self:StopMusic()
        self:_FadeToScreen(PurchasePackScreen, { Profile, filter_info })
    end
end

function MultiplayerMainScreen:DoInit()
    self.portal_root = self:AddChild(Widget("portal_root"))

    self.bg = self.portal_root:AddChild(TEMPLATES_CLASSIC.AnimatedPortalBackground())
    self.fg = self.portal_root:AddChild(TEMPLATES_CLASSIC.AnimatedPortalForeground())

    if not TUNING.CMM_OPTIONS.MISC_PORTAL_STYLE then
        self.bg.anim_root.portal:GetAnimState():SetBank("portal_scene_classic")
        self.bg.anim_root.portal:GetAnimState():SetBuild("portal_scene_classic")
    end

    self.fixed_root = self:AddChild(Widget("root"))

    self.fixed_root:SetVAnchor(ANCHOR_MIDDLE)
    self.fixed_root:SetHAnchor(ANCHOR_MIDDLE)
    self.fixed_root:SetScaleMode(SCALEMODE_PROPORTIONAL)

    self.menu_bg = self.fixed_root:AddChild(TEMPLATES_CLASSIC.LeftGradient())

    if TUNING.CMM_OPTIONS.MISC_SHOW_RELEASE then
        self.build_number = TEMPLATES.AddBuildString(self.fixed_root,
        {
            x      = -RESOLUTION_X * .5 + 180,
            y      = -RESOLUTION_Y * .5 + 40,
            size   = 18,
            align  = ANCHOR_LEFT,
            w      = 250,
            h      = 45,
            colour = UICOLOURS.GOLD_UNIMPORTANT
        })
    end

    if IsFestivalEventActive(FESTIVAL_EVENTS.LAVAARENA) then
        self.logo = self.fixed_root:AddChild(Image("images/lavaarena_frontend.xml", "title.tex"))
        self.logo:SetScale(.6)
        self.logo:SetPosition(-RESOLUTION_X / 2 + 180, 5)
    else
        self.logo = self.fixed_root:AddChild(Image("images/frontscreen.xml", "title.tex"))
        self.logo:SetScale(.32)
        self.logo:SetPosition(-RESOLUTION_X / 2 + 165, 195)
        self.logo:SetTint(unpack(FRONTEND_TITLE_COLOUR))
    end

    if TUNING.CMM_OPTIONS.MISC_SHOW_MOTD then
        self.motd = self.fixed_root:AddChild(MOTDClassic(self, MOTDsClassic.KLEI_SHOP))

        self.motd:SetScale(.75, .75)
        self.motd:SetPosition(-RESOLUTION_X / 2 + 1098, 200)
    end

    if TUNING.CMM_OPTIONS.MISC_SHOW_UPDATE then
        self.beta_countdown = self.fixed_root:AddChild(CountdownBetaClassic(self, UpdatesClassic.CURSED_CONFRONTATION_2))

        self.beta_countdown:SetScale(.9)
        self.beta_countdown:SetPosition(-RESOLUTION_X / 2 + 1100, -230)
    end

    if TUNING.CMM_OPTIONS.MISC_SHOW_MOTD or TUNING.CMM_OPTIONS.MISC_SHOW_UPDATE then
        self.right_gradient = self.fixed_root:AddChild(TEMPLATES_CLASSIC.RightGradient())
        self.right_gradient:MoveToBack()
    end

    self:MakeMainMenu()
    self:MakeSubMenu()

    self.onlinestatus = self.fixed_root:AddChild(OnlineStatus(true))

    if IsAnyFestivalEventActive() then
        if TheInventory:HasSupportForOfflineSkins() or not TheFrontEnd:GetIsOfflineMode() then
            self.userprogress = self.fixed_root:AddChild(TEMPLATES.UserProgress(function()
                self:OnPlayerSummaryButton()
            end))
        end
    end

    if IsSpecialEventActive(SPECIAL_EVENTS.WINTERS_FEAST) then
        self.snowfall = self:AddChild(TEMPLATES_CLASSIC.Snowfall(-.97 * RESOLUTION_Y, .15, 5, 20))
        self.snowfall:SetVAnchor(ANCHOR_TOP)
        self.snowfall:SetHAnchor(ANCHOR_MIDDLE)
        self.snowfall:SetScaleMode(SCALEMODE_PROPORTIONAL)

        if self.fg ~= nil then
            self.fg.snowfall = self.snowfall
        end
    end

    local characters
    local puppet_count

    if TUNING.CMM_OPTIONS.REDUX_PUPPETS then
        if self.custom_puppets == nil then
            self.custom_puppets = CreateDefaultCustomPuppets()
        end

        characters = {}

        for _, custom_puppet in ipairs(self.custom_puppets) do
            CMMRegisterPuppetCharacter(custom_puppet.prefab)
            table.insert(characters, custom_puppet.prefab)
        end

        puppet_count = #characters
    elseif TEST_PUPPETS_ENABLED then
        assert(#TEST_PUPPETS > 0 and #TEST_PUPPETS <= MAX_PUPPET_COUNT, "TEST_PUPPETS must contain between one and the maximum puppet count.")

        characters = {}

        local active_test_puppets = {}
        local test_prefabs = {}

        for _, test_puppet in ipairs(TEST_PUPPETS) do
            assert(type(test_puppet.prefab) == "string" and test_puppet.prefab ~= "", "Each test puppet must define a prefab.")
            assert(not test_prefabs[test_puppet.prefab], "TEST_PUPPETS cannot contain duplicate prefabs.")

            test_prefabs[test_puppet.prefab] = true
            CMMRegisterPuppetCharacter(test_puppet.prefab)

            if CMMIsPuppetCharacterAllowed(test_puppet.prefab) then
                table.insert(active_test_puppets, test_puppet)
                table.insert(characters, test_puppet.prefab)
            end
        end

        if #active_test_puppets > 0 then
            self.test_puppets = active_test_puppets
            puppet_count = #characters
        else
            local available_characters = CMMGetPuppetCharacters()
            local requested_count = math.floor(tonumber(TUNING.CMM_OPTIONS.REDUX_AMOUNT) or 2)

            puppet_count = math.min(MAX_PUPPET_COUNT, math.max(2, requested_count), #available_characters)
            characters = PickN(available_characters, puppet_count)
        end
    else
        local available_characters = CMMGetPuppetCharacters()
        local requested_count = math.floor(tonumber(TUNING.CMM_OPTIONS.REDUX_AMOUNT) or 2)

        puppet_count = math.min(MAX_PUPPET_COUNT, math.max(2, requested_count), #available_characters)
        characters = PickN(available_characters, puppet_count)
    end

    local puppet_data = GetPuppetData(puppet_count)

    self.puppets = {}

    for i, data in ipairs(puppet_data) do
        local scale = data.endscale
        local puppet_index = i

        self.puppets[i] = self.fg.character_root:AddChild(SkinsPuppetClassic(characters[i], FRONTEND_CHARACTER_FAR_COLOUR,
        { (data.flip and -1 or 1) * scale, scale, scale }, self.custom_puppets ~= nil and function()
            self:OpenCustomPuppetEditor(puppet_index)
        end or nil))

        self.puppets[i].allow_equipment_on_skin = self.custom_puppets ~= nil

        self.puppets[i]:StartAnimUpdate()
        self.puppets[i]:SetPosition(data.endpos.x, data.endpos.y, 0)

        self.puppets[i].name:SetPosition(0, puppet_count > 2 and 190 or -35)

        self.puppets[i].shadow = self.puppets[i]:AddChild(Image("images/frontend.xml", "char_shadow.tex"))

        self.puppets[i].shadow:SetPosition(0, -5)
        self.puppets[i].shadow:SetScale(.3)
        self.puppets[i].shadow:MoveToBack()
    end

    self:DoFocusHookups()
    self.menu:SetFocus(#self.menu.items)

    -- This is so the first time we become active will trigger OnShow to UpdatePuppets.
    self:Hide()

    if TUNING.CMM_OPTIONS.REDUX_PUPPETS then
        self:LoadCustomPuppets()
    end
end

function MultiplayerMainScreen:LoadCustomPuppets()
    if self.custom_puppets_load_started then
        return
    end

    self.custom_puppets_load_started = true

    TheSim:GetPersistentString(CUSTOM_PUPPETS_SAVE_KEY, function(load_success, data)
        if load_success and data ~= nil and data ~= "" then
            local decode_success, decoded = pcall(json.decode, data)

            if decode_success then
                local puppets, unavailable_puppets, unavailable_defaults, validation_error = ValidateCustomPuppets(decoded)

                if puppets ~= nil then
                    self.custom_puppets = puppets
                    self.unavailable_custom_puppets = unavailable_puppets
                    self.unavailable_custom_puppet_defaults = unavailable_defaults
                else
                    print("Classic Main Menu Mod - Invalid saved Custom Puppets data. Using default puppets. "..tostring(validation_error))
                end
            else
                print("Classic Main Menu Mod - Could not decode saved Custom Puppets data.")
            end
        end

        self.custom_puppets_loaded = true

        self:UpdatePuppets()

        local pending_index = self.pending_custom_puppet_index

        self.pending_custom_puppet_index = nil

        if pending_index ~= nil then
            self:OpenCustomPuppetEditor(pending_index)
        end
    end)
end

function MultiplayerMainScreen:SaveCustomPuppets()
    local puppets_to_save = {}

    for index, puppet in ipairs(self.custom_puppets) do
        local unavailable = self.unavailable_custom_puppets ~= nil and self.unavailable_custom_puppets[index] or nil
        local unavailable_default = self.unavailable_custom_puppet_defaults ~= nil and self.unavailable_custom_puppet_defaults[index] or nil

        if unavailable ~= nil and CustomPuppetValuesEqual(puppet, unavailable_default) then
            puppets_to_save[index] = unavailable
        else
            puppets_to_save[index] = puppet

            if self.unavailable_custom_puppets ~= nil then
                self.unavailable_custom_puppets[index] = nil
            end

            if self.unavailable_custom_puppet_defaults ~= nil then
                self.unavailable_custom_puppet_defaults[index] = nil
            end
        end
    end

    local encode_success, data = pcall(json.encode, puppets_to_save)

    if not encode_success then
        print("Classic Main Menu Mod - Could not encode Custom Puppets data.")

        return
    end

    TheSim:SetPersistentString(CUSTOM_PUPPETS_SAVE_KEY, data, false, function(save_success)
        if not save_success then
            print("Classic Main Menu Mod - Could not save Custom Puppets data.")
        end
    end)
end

function MultiplayerMainScreen:OpenCustomPuppetEditor(index)
    if not self.custom_puppets_loaded then
        self.pending_custom_puppet_index = index

        return
    end

    local custom_puppet = self.custom_puppets and self.custom_puppets[index]
    assert(custom_puppet ~= nil, "We prob did something wrong? Custom Puppet Editor opened without a puppet!")

    TheFrontEnd:PushScreen(CustomPuppetScreenClassic(custom_puppet, function(edited_puppet)
        self.custom_puppets[index] = edited_puppet

        self:SaveCustomPuppets()
        self:UpdatePuppets()
    end))
end

function MultiplayerMainScreen:DoFocusHookups()
    if self.submenu ~= nil then
        self.submenu:SetFocusChangeDir(MOVE_UP, self.menu.items[1])

        self.menu:SetFocusChangeDir(MOVE_DOWN, self.submenu)
        self.menu:SetFocusChangeDir(MOVE_RIGHT, self.submenu)

        self.submenu:SetFocusChangeDir(MOVE_LEFT, self.menu)
    end

    if self.debug_menu then
        self.menu:SetFocusChangeDir(MOVE_UP, self.debug_menu, -1)
        self.menu:SetFocusChangeDir(MOVE_RIGHT, self.debug_menu, -1)

        self.debug_menu:SetFocusChangeDir(MOVE_LEFT, self.menu)
    end
end

function MultiplayerMainScreen:OnControl(control, down)
    if MultiplayerMainScreen._base.OnControl(self, control, down) then
        return true
    end

    return false
end

function MultiplayerMainScreen:UpdatePuppets()
    self.player_history = {}

    if PlayerHistory ~= nil and PlayerHistory.seen_players ~= nil then
        self.player_history = PlayerHistory:GetRows()
    end

    local tools  = {}
    local torsos = {}
    local hats   = {}

    for _, item in ipairs(TUNING.CMM_MAINSCREEN.TOOL_LIST) do
        table.insert(tools, item)
    end

    for _, item in ipairs(TUNING.CMM_MAINSCREEN.TORSO_LIST) do
        table.insert(torsos, item)
    end

    for _, item in ipairs(TUNING.CMM_MAINSCREEN.HAT_LIST) do
        table.insert(hats, item)
    end

    if TUNING.CMM_OPTIONS.REDUX_ITEMS then
        for _, item in ipairs(TUNING.CMM_MAINSCREEN.REDUX_TOOL_LIST) do
            table.insert(tools, item)
        end

        for _, item in ipairs(TUNING.CMM_MAINSCREEN.REDUX_TORSO_LIST) do
            table.insert(torsos, item)
        end

        for _, item in ipairs(TUNING.CMM_MAINSCREEN.REDUX_HAT_LIST) do
            table.insert(hats, item)
        end
    end

    local used_tools  = {}
    local used_torsos = {}
    local used_hats   = {}

    local total_characters = self.player_history or {}

    local players           = {}
    local used_prefabs      = {}
    local available_players = {}

    local puppet_characters = CMMGetPuppetCharacters()

    for _, player in ipairs(total_characters) do
        if player.prefab ~= nil
            and table.contains(puppet_characters, player.prefab)
            and not used_prefabs[player.prefab] then

            table.insert(available_players, player)
            used_prefabs[player.prefab] = true
        end
    end

    used_prefabs = {}

    -- Randomly select distinct characters from player history for the available puppet slots.
    while #players < #self.puppets and #available_players > 0 do
        local index = math.random(#available_players)
        local player = table.remove(available_players, index)

        table.insert(players, player)

        used_prefabs[player.prefab] = true
    end

    local halloween_baseskins =
    {
        wilson       = "wilson_pigguard",
        willow       = "willow_dragonfly",
        wolfgang     = "wolfgang_walrus",
        wendy        = "wendy_lureplant",
        wx78         = "wx78_rhinorook",
        wickerbottom = "wickerbottom_lightninggoat",
        woodie       = "woodie_treeguard",
        waxwell      = "waxwell_krampus",
        wes          = "wes_mandrake",
        wathgrithr   = "wathgrithr_deerclops",
        webber       = "webber_bat",
        winona       = "winona_grassgecko",
        wortox       = "wortox_noeyeddeer",
        wormwood     = "wormwood_saladmander",
        warly        = "warly_carrat",
        wurt         = "wurt_toadstool",
        walter       = "walter_bee",
        wanda        = "wanda_bishop",
    }

    local puppet_prefabs = used_prefabs
    local hallowed_nights = IsSpecialEventActive(SPECIAL_EVENTS.HALLOWED_NIGHTS)

    if self.test_puppets == nil and not hallowed_nights then
        local available_characters = {}

        for _, prefab in ipairs(puppet_characters) do
            if not used_prefabs[prefab] then
                table.insert(available_characters, prefab)
            end
        end

        for i = 1, #self.puppets do
            if players[i] == nil then
                if #available_characters > 0 then
                    local prefab = table.remove(available_characters, math.random(#available_characters))

                    players[i] = { prefab = prefab, name = "" }
                    used_prefabs[prefab] = true
                end
            end
        end
    end

    for i, puppet in ipairs(self.puppets) do
        local test_puppet = self.test_puppets ~= nil and self.test_puppets[i] or nil

        puppet:Hide()

        if self.custom_puppets ~= nil then
            local custom_puppet = self.custom_puppets[i]
            local skin = custom_puppet.skin or {}
            local items = custom_puppet.items or {}

            puppet:InitSkins(
            {
                prefab    = custom_puppet.prefab,
                name      = custom_puppet.name,
                base_skin = skin.base_skin,
                body_skin = skin.body_skin,
                hand_skin = skin.hand_skin,
                legs_skin = skin.legs_skin,
                feet_skin = skin.feet_skin,
            })

            local skinmodes = GetSkinModes(custom_puppet.prefab)
            local skinmode

            for _, mode in ipairs(skinmodes) do
                if (mode.type or "normal_skin") == custom_puppet.skinmode then
                    skinmode = mode
                    break
                end
            end

            local clothing =
            {
                body = skin.body_skin,
                hand = skin.hand_skin,
                legs = skin.legs_skin,
                feet = skin.feet_skin,
            }

            puppet:SetSkins(custom_puppet.prefab, skin.base_skin, clothing, true, skinmode or skinmodes[1])
            puppet:SetTool(items.tool,   items.tool_skin)
            puppet:SetTorso(items.torso, items.torso_skin)
            puppet:SetHat(items.hat,     items.hat_skin)
        elseif self.test_puppets ~= nil then
            assert(test_puppet ~= nil, "TEST_PUPPETS must contain an entry for each puppet")

            local skin  = test_puppet.skin  or {}
            local items = test_puppet.items or {}

            puppet:InitSkins(
            {
                prefab    = test_puppet.prefab,
                name      = test_puppet.name,
                base_skin = skin.base_skin,
                body_skin = skin.body_skin,
                hand_skin = skin.hand_skin,
                legs_skin = skin.legs_skin,
                feet_skin = skin.feet_skin,
            })

            puppet:SetTool(items.tool)
            puppet:SetTorso(items.torso)
            puppet:SetHat(items.hat)
        else
            local player = players[i]
            local use_halloween_skin = hallowed_nights and player ~= nil
            and halloween_baseskins[player.prefab] ~= nil and math.random() < 0.30

            if player ~= nil and not use_halloween_skin then
                puppet:InitSkins(player)
            elseif hallowed_nights then
                local data

                if player ~= nil then
                    data = { prefab = player.prefab, name = player.name, netid = player.netid }
                else
                    -- If there is no valid player, choose a character not used by the other puppet.
                    local available_characters = {}

                    for _, prefab in ipairs(DST_CHARACTERLIST) do
                        if not puppet_prefabs[prefab] and halloween_baseskins[prefab] ~= nil then
                            table.insert(available_characters, prefab)
                        end
                    end

                    if #available_characters == 0 then
                        for prefab in pairs(halloween_baseskins) do
                            table.insert(available_characters, prefab)
                        end
                    end

                    data = { prefab = available_characters[math.random(#available_characters)], name = "" }
                end

                puppet_prefabs[data.prefab] = true

                data.base_skin = halloween_baseskins[data.prefab]
                if data.base_skin ~= nil then
                    data.body_skin = nil
                    data.hand_skin = nil
                    data.legs_skin = nil
                    data.feet_skin = nil

                    puppet:InitSkins(data)
                    puppet.is_halloween_costume = true
                elseif player ~= nil then
                    puppet:InitSkins(player)
                end
            end

            local character = puppet.character

            local available_tools  = GetAvailableItems(tools, character)
            local available_torsos = GetAvailableItems(torsos, character)
            local available_hats   = GetAvailableItems(hats, character)

            if math.random() < 0.50 then
                puppet:SetTool(PickUniqueItem(available_tools, used_tools))
            end

            if math.random() < 0.50 then
                puppet:SetTorso(PickUniqueItem(available_torsos, used_torsos))
            end

            if not puppet.is_halloween_costume and math.random() < 0.50 then
                puppet:SetHat(PickUniqueItem(available_hats, used_hats))
            end
        end

        local alpha = -30 * FRAMES - (i - 1) * 45 * FRAMES
        local last_alpha = alpha

        puppet.animstate:SetMultColour(0, 0, 0, 1)

        if puppet.fadetask ~= nil then
            puppet.fadetask:Cancel()
        end

        puppet.fadetask = puppet.inst:DoPeriodicTask(0, function()
            alpha = alpha + FRAMES

            if alpha > -15 * FRAMES and last_alpha <= -15 * FRAMES then
                self.bg.anim_root.portal:GetAnimState():PlayAnimation("portal_spawnplayer", false)
                self.bg.anim_root.portal:GetAnimState():PushAnimation("portal_idle", true)
            end

            if alpha > -8 * FRAMES and last_alpha <= -8 * FRAMES then
                TheFrontEnd:GetSound():PlaySound("dontstarve/common/spawn/spawnportal_open", nil, TUNING.CMM_OPTIONS.MISC_PORTAL_SOUND)
            end

            if alpha > 0 and last_alpha <= 0 then
                puppet:Show()
            end

            last_alpha = alpha

            if alpha < 1 then
                puppet.animstate:SetMultColour(alpha * alpha, alpha * alpha, alpha * alpha, 1)
            else
                puppet.animstate:SetMultColour(1, 1, 1, 1)

                puppet.fadetask:Cancel()
                puppet.fadetask = nil
            end
        end)
    end
end

function MultiplayerMainScreen:OnShow()
    self._base.OnShow(self)

    self.fg.character_root:SetCanFadeAlpha(false)
    self.fg.character_root:Show()

    self:UpdatePuppets()

    if self.snowfall ~= nil then
        self.snowfall:StartSnowfall()
    end

    if not self.portal_sound_playing then
        TheFrontEnd:GetSound():PlaySound("dontstarve/together_FE/portal_idle_vines", "FEPortalSFX")

        self.portal_sound_playing = true
    end

    TheSim:PauseFileExistsAsync(false)
end

function MultiplayerMainScreen:OnHide()
    self._base.OnHide(self)

    self.fg.character_root:SetCanFadeAlpha(true)
    self.fg.character_root:Hide()

    for _, puppet in ipairs(self.puppets) do
        if puppet.fadetask ~= nil then
            puppet.fadetask:Cancel()
            puppet.fadetask = nil
        end

        puppet:Hide()
    end

    if self.snowfall ~= nil then
        self.snowfall:StopSnowfall()
    end
end

function MultiplayerMainScreen:OnDestroy()
    self:OnHide()

    TheFrontEnd:GetSound():KillSound("FEPortalSFX")

    self.fg.character_root:KillAllChildren()

    self._base.OnDestroy(self)
end

function MultiplayerMainScreen:OnRawKey(key, down)

end

function MultiplayerMainScreen:_FadeToScreen(screen_ctor, data)
    self.last_focus_widget = TheFrontEnd:GetFocusWidget()

    self.menu:Disable()

    self.leaving = true -- What is this even used for?!?

    TheFrontEnd:FadeToScreen( self, function()
        return screen_ctor(self, unpack(data))
    end, nil)
end

-- Currently only "screens with their own music" transitions use these music helpers
function MultiplayerMainScreen:StopMusic()
    if not self.musicstopped then
        self.musicstopped = true

        TheFrontEnd:GetSound():KillSound("FEMusic")
        -- TheFrontEnd:GetSound():KillSound("FEPortalSFX")
    elseif self.musictask ~= nil then
        self.musictask:Cancel()
        self.musictask = nil
    end
end

local function OnStartMusic(inst, self)
    self.musictask = nil
    self.musicstopped = false

    TheFrontEnd:GetSound():PlaySound(FE_MUSIC, "FEMusic")
    -- TheFrontEnd:GetSound():PlaySound("dontstarve/together_FE/portal_idle_vines", "FEPortalSFX")
end

function MultiplayerMainScreen:StartMusic()
    TheFrontEnd:GetSound():SetParameter("FEMusic", "fade", 0)

    if self.musicstopped and self.musictask == nil then
        self.musictask = self.inst:DoTaskInTime(1.25, OnStartMusic, self)
    end
end

function MultiplayerMainScreen:_GoToFestfivalEventScreen(fadeout_cb)
    if GetFestivalEventInfo().FEMUSIC ~= nil then
        self:StopMusic() -- Only stop the main menu music if we have something for the next screen.
    end

    self.last_focus_widget = TheFrontEnd:GetFocusWidget()

    self.menu:Disable()

    self.leaving = true

    TheFrontEnd:Fade(FADE_OUT, SCREEN_FADE_TIME, function()
        if fadeout_cb ~= nil then
            fadeout_cb()
        end

        TheFrontEnd:PushScreen(FestivalEventScreen(self, self.session_data))
        TheFrontEnd:Fade(FADE_IN, SCREEN_FADE_TIME)

        self:Hide()
    end)
end

function MultiplayerMainScreen:OnFestivalEventButton()
    if not TheInventory:HasSupportForOfflineSkins() and (TheFrontEnd:GetIsOfflineMode() or not TheNet:IsOnlineMode()) then
        TheFrontEnd:PushScreen(PopupDialogScreen(STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_TITLE, STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_BODY[WORLD_FESTIVAL_EVENT],
        {
            {
                text = STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_LOGIN, cb = function()
                    SimReset()
                end
            },
            {
                text = STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_BACK, cb = function()
                    TheFrontEnd:PopScreen()
                end
            },
        }))
    else
        if AreAnyModsEnabled() and not KnownModIndex:GetIsSpecialEventModWarningDisabled() then
            local popup_body = subfmt(STRINGS.UI.FESTIVALEVENTSCREEN.MODS_POPUP_BODY, {event=STRINGS.UI.GAMEMODES[string.upper(GetFestivalEventInfo().GAME_MODE)]})
            TheFrontEnd:PushScreen(PopupDialogScreen(STRINGS.UI.FESTIVALEVENTSCREEN.MODS_POPUP_TITLE, popup_body,
            {
                {
                    text = STRINGS.UI.FESTIVALEVENTSCREEN.MODS_POPUP_DISABLE_MODS, cb = function()
                        self:Disable()

                        KnownModIndex:DisableAllMods()

                        ForceAssetReset()

                        KnownModIndex:SetDisableSpecialEventModWarning()
                        KnownModIndex:Save(function()
                            SimReset()
                        end)
                    end
                },
                {
                    text = STRINGS.UI.FESTIVALEVENTSCREEN.MODS_POPUP_CONTINUE, cb = function()
                        KnownModIndex:SetDisableSpecialEventModWarning()
                        KnownModIndex:Save(function()
                            self:_GoToFestfivalEventScreen(function() TheFrontEnd:PopScreen() end)
                        end)
                    end
                },
                {
                    text = STRINGS.UI.FESTIVALEVENTSCREEN.MODS_POPUP_CANCEL, cb = function()
                        TheFrontEnd:PopScreen()
                    end
                },
            }))
        else
            self:_GoToFestfivalEventScreen()
        end
    end
end

function MultiplayerMainScreen:OnCreateServerButton()
    self:_GoToOnlineScreen(ServerSlotScreen, {})
end

function MultiplayerMainScreen:_GoToOnlineScreen(screen_ctor, data)
    self.last_focus_widget = TheFrontEnd:GetFocusWidget()

    self.menu:Disable()

    self.leaving = true

    TheFrontEnd:Fade(FADE_OUT, SCREEN_FADE_TIME, function()
        Profile:ShowedNewUserPopup()
        Profile:Save(function()
            TheFrontEnd:PushScreen(screen_ctor(self, unpack(data)))
            TheFrontEnd:Fade(FADE_IN, SCREEN_FADE_TIME)

            self:Hide()
        end)
    end)
end

function MultiplayerMainScreen:OnBrowseServersButton()
    if self:CheckNewUser(self.OnBrowseServersButton, STRINGS.UI.MAINSCREEN.NEWUSER_NO) then
        return
    end

    local function cb(filters)
        self.filter_settings = filters
    end

    if not self.filter_settings then
        self.filter_settings = Profile:GetSavedFilters()
    end

    if self.filter_settings and #self.filter_settings > 0 then
        for i,v in pairs(self.filter_settings) do
            if v.name == "SHOWLAN" then
                v.data = self.offline
            end
        end
    else
        self.filter_settings = {}

        table.insert(self.filter_settings, { name = "SHOWLAN", data = self.offline })
    end

    self:_GoToOnlineScreen(ServerListingScreen, { self.filter_settings, cb, self.offline, self.session_data })
end

function MultiplayerMainScreen:OnPlayerSummaryButton()
    if not TheInventory:HasSupportForOfflineSkins() and (TheFrontEnd:GetIsOfflineMode() or not TheNet:IsOnlineMode()) then
        TheFrontEnd:PushScreen(PopupDialogScreen(STRINGS.UI.MAINSCREEN.OFFLINE, STRINGS.UI.MAINSCREEN.ITEMCOLLECTION_DISABLE,
        {
            {
                text = STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_LOGIN, cb = function()
                    SimReset()
                end
            },
            {
                text = STRINGS.UI.FESTIVALEVENTSCREEN.OFFLINE_POPUP_BACK, cb = function()
                    TheFrontEnd:PopScreen()
                end
            },
        }))
    else
        self:StopMusic()
        self:_FadeToScreen(PlayerSummaryScreen, { Profile })
    end
end

function MultiplayerMainScreen:OnCompendiumButton()
    self:_FadeToScreen(CompendiumScreen, { self })
end

function MultiplayerMainScreen:OnQuickJoinServersButton()
    if self:CheckNewUser(self.OnQuickJoinServersButton, STRINGS.UI.MAINSCREEN.NEWUSER_NO_QUICKJOIN) then
        return
    end

    self.last_focus_widget = TheFrontEnd:GetFocusWidget()
    self.menu:Disable()
    self.leaving = true

    -- QuickJoin is a popup, so don't fade to it.
    TheFrontEnd:PushScreen(QuickJoinScreen(self, self.offline, self.session_data, "", CalcQuickJoinServerScore, function()
        self:OnCreateServerButton()
    end, function()
        self:OnBrowseServersButton()
    end))
end


function MultiplayerMainScreen:Settings(default_section)
    self:_FadeToScreen(OptionsScreen, { default_section })
end

function MultiplayerMainScreen:OnModsButton()
    self:_FadeToScreen(ModsScreen, {})
end

function MultiplayerMainScreen:Quit()
    self.last_focus_widget = TheFrontEnd:GetFocusWidget()

    TheFrontEnd:PushScreen(PopupDialogScreen(STRINGS.UI.MAINSCREEN.ASKQUIT, TheGenericKV:GetKV("charlie_defeated") == "1"
    and STRINGS.UI.MAINSCREEN.ASKQUITDESC_NOCHARLIE or STRINGS.UI.MAINSCREEN.ASKQUITDESC,
    {
        {
            text = STRINGS.UI.MAINSCREEN.YES, cb = function()
                RequestShutdown()
            end
        },
        {
            text = STRINGS.UI.MAINSCREEN.NO, cb = function()
                TheFrontEnd:PopScreen()
            end
        },
    }))
end

function MultiplayerMainScreen:OnMovieButton()
    self.last_focus_widget = TheFrontEnd:GetFocusWidget()

    TheFrontEnd:GetSound():KillSound("FEMusic")
    TheFrontEnd:GetSound():KillSound("FEPortalSFX")

    self.menu:Disable()

    if self.debug_menu ~= nil then
        self.debug_menu:Disable()
    end

    TheFrontEnd:Fade(FADE_OUT, SCREEN_FADE_TIME, function()
        TheFrontEnd:PushScreen(MovieDialog("movies/intro.ogv", OnMovieDone))
        TheFrontEnd:Fade(FADE_IN, SCREEN_FADE_TIME)

        self:Hide()
    end)
end

function MultiplayerMainScreen:OnNewsletterButton()
    self.last_focus_widget = TheFrontEnd:GetFocusWidget()

    TheFrontEnd:PushScreen(EmailSignupScreen())
end

function MultiplayerMainScreen:OnCreditsButton()
    self.last_focus_widget = TheFrontEnd:GetFocusWidget()

    TheFrontEnd:GetSound():KillSound("FEMusic")
    TheFrontEnd:GetSound():KillSound("FEPortalSFX")

    self.menu:Disable()

    if self.debug_menu then
        self.debug_menu:Disable()
    end

    TheFrontEnd:Fade(FADE_OUT, SCREEN_FADE_TIME, function()
        TheFrontEnd:PushScreen(CreditsScreen())
        TheFrontEnd:Fade(FADE_IN, SCREEN_FADE_TIME)

        self:Hide()
    end)
end

function MultiplayerMainScreen:OnRedeemButton()
    self.last_focus_widget = TheFrontEnd:GetFocusWidget()
    TheFrontEnd:PushScreen(RedeemDialog())
end

function MultiplayerMainScreen:OnHostButton()
    ShardSaveGameIndex:LoadSlotEnabledServerMods()

    KnownModIndex:Save()

    local start_in_online_mode = false
    local slot = 1

    if TheNet:StartServer(start_in_online_mode, slot, ShardSaveGameIndex:GetSlotServerData(slot)) then
        DisableAllDLC()

        local shift_down = TheInput:IsKeyDown(KEY_SHIFT)

        if shift_down or TheInput:IsKeyDown(KEY_CTRL) then
            ShardSaveGameIndex:DeleteSlot(slot, function()
                if TheSim:EnsureShardIndexPathExists(slot) then
                    StartNextInstance({ reset_action = RESET_ACTION.LOAD_SLOT, save_slot = slot })
                end
            end, shift_down) -- true causes worldgen options to be preserved, false causes worldgen options to be wiped!
        else
            StartNextInstance({ reset_action = RESET_ACTION.LOAD_SLOT, save_slot = slot })
        end
    end
end

function MultiplayerMainScreen:OnJoinButton()
    local start_worked = TheNet:StartClient(DEFAULT_JOIN_IP)

    if start_worked then
        DisableAllDLC()
    end

    ShowLoading()
end

function MultiplayerMainScreen:MakeMainMenu()
    self.menu_root = self.fixed_root:AddChild(Widget("menu_root"))

    self.menu_root:SetPosition(-RESOLUTION_X / 2 + 230, -230) -- X 170 Y 260

    self.tooltip = self.fixed_root:AddChild(ShadowedText(NEWFONT, 30))
    self.tooltip:SetHAlign(ANCHOR_LEFT)
    self.tooltip:SetRegionSize(800, 45)
    self.tooltip:SetPosition(-RESOLUTION_X / 2 + 457, -RESOLUTION_Y / 2 + 83, 0)

    local function MakeMainMenuButton(text, onclick, tooltip)
        local btn = Button()

        btn:SetFont(BUTTONFONT)
        btn:SetDisabledFont(BUTTONFONT)
        btn:SetTextColour(unpack(GOLD))
        btn:SetTextFocusColour(1, 1, 1, 1)
        btn:SetText(text, true)

        btn.text:SetRegionSize(260, 40)
        btn.text:SetHAlign(ANCHOR_LEFT)

        btn.text_shadow:SetRegionSize(260, 40)
        btn.text_shadow:SetHAlign(ANCHOR_LEFT)

        btn:SetTextSize(35)

        btn.image = btn:AddChild(Image("images/frontscreen.xml", "highlight_hover.tex"))
        btn.image:MoveToBack()
        btn.image:SetScale(.6)
        btn.image:SetPosition(-60, 3)
        btn.image:SetClickable(false)
        btn.image:Hide()

        -- REMINDER: Invisible image behind main buttons for better hovering.
        btn.bg = btn:AddChild(Image("images/ui.xml", "blank.tex"))

        local w, h = btn.text:GetRegionSize()

        btn.bg:ScaleToSize(190, h + 10)
        btn.bg:SetPosition(-70, 0)
        btn.bg:SetTint(1, 1, 1, 0.5)

        btn.OnGainFocus = function()
            btn.text:SetColour(btn.textfocuscolour[1], btn.textfocuscolour[2], btn.textfocuscolour[3], btn.textfocuscolour[4])

            TheFrontEnd:GetSound():PlaySound("dontstarve/HUD/click_mouseover", nil, ClickMouseoverSoundReduction())

            btn.image:Show()

            self.tooltip:SetString(tooltip or "")
        end

        btn.OnLoseFocus = function()
            if btn:IsEnabled() and not btn.selected then
                btn.text:SetColour(btn.textcolour)
            end

            btn.image:Hide()

            if not self.menu.focus then
                self.tooltip:SetString("")
            end
        end

        btn:SetOnClick(onclick)

        return btn
    end

    local browse_button     = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.BROWSE,         function() self:OnBrowseServersButton() end, STRINGS.UI.MAINSCREEN.TOOLTIP_BROWSE)
    local host_button       = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.CREATE,         function() self:OnCreateServerButton()  end, STRINGS.UI.MAINSCREEN.TOOLTIP_HOST)
    local summary_button    = MakeMainMenuButton(STRINGS.UI.PLAYERSUMMARYSCREEN.TITLE, function() self:OnPlayerSummaryButton() end, STRINGS.UI.MAINSCREEN.TOOLTIP_PLAYERSUMMARY)
    local compendium_button = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.COMPENDIUM,     function() self:OnCompendiumButton()    end, STRINGS.UI.MAINSCREEN.TOOLTIP_COMPENDIUM)
    local options_button    = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.OPTIONS,        function() self:Settings()              end, STRINGS.UI.MAINSCREEN.TOOLTIP_OPTIONS)
    local quit_button       = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.QUIT,           function() self:Quit()                  end, STRINGS.UI.MAINSCREEN.TOOLTIP_QUIT)

    local menu_items =
    {
        { widget = quit_button       },
        { widget = options_button    },
        { widget = compendium_button },
        { widget = summary_button    },
        { widget = host_button       },
        { widget = browse_button     },
    }

    if IsConsole() then
        local shop_button = MakeMainMenuButton(STRINGS.UI.PLAYERSUMMARYSCREEN.PURCHASE, function() self:GotoShop() end, STRINGS.UI.PLAYERSUMMARYSCREEN.TOOLTIP_PURCHASE)
        table.insert(menu_items, 2, { widget = shop_button })
    end

    if MODS_ENABLED then
        local mods_button = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.MODS, function() self:OnModsButton() end, STRINGS.UI.MAINSCREEN.TOOLTIP_MODS)
        table.insert(menu_items, 2, { widget = mods_button })
    end

    if SHOW_QUICKJOIN and not TheFrontEnd:GetIsOfflineMode() and not IsAnyFestivalEventActive() then
        local quickjoin_button = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.QUICKJOIN, function() self:OnQuickJoinServersButton() end, STRINGS.UI.MAINSCREEN.TOOLTIP_QUICKJOIN)
        table.insert(menu_items, { widget = quickjoin_button })
    end

    if IsAnyFestivalEventActive() then
        local festival_button = MakeMainMenuButton(STRINGS.UI.MAINSCREEN.FESTIVALEVENT[string.upper(WORLD_FESTIVAL_EVENT)], function() self:OnFestivalEventButton() end, STRINGS.UI.MAINSCREEN.TOOLTIP_FESTIVALEVENT[string.upper(WORLD_FESTIVAL_EVENT)])
        table.insert(menu_items, { widget = festival_button })
    end

    self.menu = self.menu_root:AddChild(Menu(menu_items, 43, nil, nil, true))

    if SHOW_DST_DEBUG_HOST_JOIN then
        local debug_menu_items = {}

        table.insert(debug_menu_items, { text = STRINGS.UI.MAINSCREEN.JOIN, cb = function() self:OnJoinButton() end })
        table.insert(debug_menu_items, { text = STRINGS.UI.MAINSCREEN.HOST, cb = function() self:OnHostButton() end })

        self.debug_menu = self.fixed_root:AddChild(Menu(debug_menu_items, 74))
        self.debug_menu:SetPosition(-450, 250)
        self.debug_menu:SetScale(.8)
    end
end

function MultiplayerMainScreen:MakeSubMenu()
    if TUNING.CMM_OPTIONS.MISC_SHOW_SUBMENU then
        local submenuitems = {}

        if IsSteam() or IsRail() then
            if not IsLinux() and not IsSteamDeck() then
                table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "folder.tex", STRINGS.UI.MAINSCREEN.SAVE_LOCATION, false, true, function() TheSim:OpenDocumentsFolder() end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })
            end

            if TheFrontEnd:GetAccountManager():HasSteamTicket() then
                local online = TheNet:IsOnlineMode() and not TheFrontEnd:GetIsOfflineMode()

                if online then
                    table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "redeem.tex", STRINGS.UI.MAINSCREEN.REDEEM, false, true, function() self:OnRedeemButton() end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })
                end

                table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "profile.tex", STRINGS.UI.SERVERCREATIONSCREEN.MANAGE_ACCOUNT, false, true, function() TheFrontEnd:GetAccountManager():VisitAccountPage() end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })
            end

            table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "movie.tex", STRINGS.UI.MAINSCREEN.MOVIE, false, true, function() self:OnMovieButton() end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })

            if not IsRail() then
                table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "credits.tex",    STRINGS.UI.MAINSCREEN.CREDITS,   false, true, function() self:OnCreditsButton()                                                                   end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })
                table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "forums.tex",     STRINGS.UI.MAINSCREEN.FORUM,     false, true, function() VisitURL("https://kleiforums.com/forums/forum/73-dont-starve-together/", false)          end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })
                table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "more_games.tex", STRINGS.UI.MAINSCREEN.MOREGAMES, false, true, function() VisitURL("https://store.steampowered.com/search/?developer=Klei%20Entertainment", false) end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })
            end

            table.insert(submenuitems, { widget = TEMPLATES_CLASSIC.IconButton("images/button_icons.xml", "newsletter.tex", STRINGS.UI.MAINSCREEN.NOTIFY, false, true, function() self:OnNewsletterButton() end, { font = NEWFONT_OUTLINE, focus_colour = { 1, 1, 1, 1 } }) })
        end

        self.submenu = self.fixed_root:AddChild(Menu(submenuitems, 75, true))

        if TheInput:ControllerAttached() then
            self.submenu:SetPosition(RESOLUTION_X * .5 - (#submenuitems * 52), -(RESOLUTION_Y * .53) + 80, 0)
        else
            self.submenu:SetPosition(RESOLUTION_X * .5 - (#submenuitems * 52), -(RESOLUTION_Y * .53) + 77, 0)
        end

        self.submenu:SetScale(.7)
    end
end

function MultiplayerMainScreen:OnBecomeActive()
    MultiplayerMainScreen._base.OnBecomeActive(self)

    ValidateItemsInProfile(Profile)

    -- Maybe have returned from collection with new icon or from game with more xp.
    if self.leaving and self.userprogress then
        self.userprogress:UpdateProgress()
    end

    if not self.shown then
        self:Show()
    end

    local friendsmanager = self:AddChild(FriendsManager())

    friendsmanager:SetHAnchor(ANCHOR_RIGHT)
    friendsmanager:SetVAnchor(ANCHOR_BOTTOM)
    friendsmanager:SetScaleMode(SCALEMODE_PROPORTIONAL)

    if self.last_focus_widget then
        self.menu:RestoreFocusTo(self.last_focus_widget)
    end

    if self.debug_menu then self.debug_menu:Enable() end

    self.leaving = nil

    self:StartMusic()

    -- Start a new query everytime we go back to the mainmenu.
    if TheSim:IsLoggedOn() then
        TheSim:StartWorkshopQuery()
    end

    -- Delay for a frame to allow the screen to finish building, then check the entity count for leaks.
    if IS_DEV_BUILD then
        self.inst:DoTaskInTime(0, function()
            if self.cached_entity_count ~= nil and self.cached_entity_count ~= TheSim:GetNumberOfEntities() then
                print("### Error: Leaked entities in the frontend.", self.cached_entity_count, TheSim:GetNumberOfEntities())

                for k, v in pairs(Ents) do
                    if v.widget and not v.widget.global_widget and (not v:IsValid() or v.widget.parent == nil) then
                        print(k, v.widget.name, v:IsValid(), v.widget.parent ~= nil, v)
                    end
                end
            end

            self.cached_entity_count = TheSim:GetNumberOfEntities()
        end)
    end
end

function MultiplayerMainScreen:OnBecomeInactive()
    MultiplayerMainScreen._base.OnBecomeInactive(self)
end

function MultiplayerMainScreen:FinishedFadeIn()
    if not TheFrontEnd:GetAccountManager():HasAuthToken() then
        return -- We should not try doing any inventory actions without a logged in player.
    end

    if HasNewSkinDLCEntitlements() then
        if IsSteam() or IsRail() then
            local popup_screen = PopupDialogScreen(STRINGS.UI.PURCHASEPACKSCREEN.GIFT_RECEIVED_TITLE, STRINGS.UI.PURCHASEPACKSCREEN.GIFT_RECEIVED_BODY,
            {
                {
                    text = STRINGS.UI.PURCHASEPACKSCREEN.OK, cb = function()
                        TheFrontEnd:PopScreen()
                            MakeSkinDLCPopup(function()
                                self:FinishedFadeIn()
                            end)
                        end
                    },
                }
            )

            TheFrontEnd:PushScreen(popup_screen)
        else
            MakeSkinDLCPopup(function()
                self:FinishedFadeIn()
            end)
        end
    else
        local box_item = TheInventory:GetAutoBoxItem()

        if box_item ~= nil then
            local box_item_type = box_item.item_type
            local box_item_id = box_item.item_id

            if GetTypeForItem(box_item_type) ~= "mysterybox" then
                TheInventory:SetItemOpened(box_item_id) -- This isn't a mysterybox, so just set it as opened.

                self:FinishedFadeIn()

                return
            end

            local options =
            {
                message      = box_item.box_message,
                allow_cancel = false,
                box_build    = box_item.box_build_override or GetBoxBuildForItem(box_item_type),
            }

            local box_popup = ItemBoxOpenerPopup(options, function(success_cb)
                TheItems:OpenBox(box_item_id, function(success, item_types)
                    if not success or #item_types == 0 then
                        local body_txt = (not success) and STRINGS.UI.BOX_POPUP.SERVER_ERROR_BODY or STRINGS.UI.BOX_POPUP.SERVER_NO_ITEM_BODY
                        local box_error = PopupDialogScreen(STRINGS.UI.BOX_POPUP.SERVER_ERROR_TITLE, body_txt,
                        {
                            {
                                text = STRINGS.UI.BOX_POPUP.OK, cb = function()
                                    SimReset()
                                end
                            }
                        })

                        TheFrontEnd:PushScreen(box_error)
                    else
                        success_cb(item_types)
                    end
                end)
            end, function()
                self:FinishedFadeIn()
            end)

            TheFrontEnd:PushScreen(box_popup)
        else -- Do new entitlement items.
            local items = {}
            local entitlement_items = TheInventory:GetUnopenedEntitlementItems()

            for _,item in pairs(entitlement_items) do
                table.insert(items, { item = item.item_type, item_id = item.item_id, gifttype = SkinGifts.types[item.item_type] or "DEFAULT" })
            end

            local daily_gift = GetDailyGiftItem()

            if daily_gift then
                table.insert(items, { item = daily_gift, item_id = 0, gifttype = "DAILY_GIFT" })
            end

            if #items > 0 then
                local thankyou_popup = ThankYouPopup(items)
                TheFrontEnd:PushScreen(thankyou_popup)
            else -- Make sure we only do one mainscreen popup at a time, do language assistance popups.
                if IsSteam() then
                    local interface_lang = TheNet:GetLanguageCode()

                    if interface_lang ~= "english" then
                        if Profile:GetValue("steam_language_asked") ~= true then
                            local popup_screen = PopupDialogScreen( STRINGS.UI.OPTIONS.LANG_TITLE, STRINGS.UI.OPTIONS.LANG_BODY_STEAM,
                            {
                                {
                                    text = STRINGS.UI.OPTIONS.YES, cb = function()
                                        TheFrontEnd:PopScreen()
                                        self:Settings("LANG")
                                    end
                                },
                                {
                                    text = STRINGS.UI.OPTIONS.NO, cb = function()
                                        TheFrontEnd:PopScreen()
                                    end
                                }
                            })

                            TheFrontEnd:PushScreen(popup_screen)

                            Profile:SetValue("steam_language_asked", true)
                            Profile:Save()
                        end
                    end
                end
            end
        end
    end
end

function MultiplayerMainScreen:HandleNewControlSchemePopup()
    if TheInput:ControllerAttached() and not self.profile:SawControlSchemePopup() then
        local function PopupClose()
            self.profile:ShowedControlSchemePopup()
            self.profile:Save()

            TheFrontEnd:PopScreen()
        end

        local title, body

        if IsXB1() then
            title, body = STRINGS.UI.NEW_CONTROLSCHEME_POPUP.XB1_TITLE, STRINGS.UI.NEW_CONTROLSCHEME_POPUP.XB1_BODY
        else
            title, body = STRINGS.UI.NEW_CONTROLSCHEME_POPUP.TITLE, STRINGS.UI.NEW_CONTROLSCHEME_POPUP.BODY
        end

        TheFrontEnd:PushScreen(PopupDialogScreen(title, body,
        {
            {
                text = STRINGS.UI.NEW_CONTROLSCHEME_POPUP.YES, cb = function()
                    self:Settings("CONTROLSCHEME")
                    PopupClose()
                end
            },
            {
                text = STRINGS.UI.NEW_CONTROLSCHEME_POPUP.NO, cb = function()
                    PopupClose()
                end
            }
        }))
    end
end

function MultiplayerMainScreen:OnUpdate(dt)
    self:HandleNewControlSchemePopup()

    local portal = self.bg.anim_root.portal:GetAnimState()

    if portal:AnimDone() and not self.leaving then
        portal:PlayAnimation(math.random() < .33 and "portal_idle_eyescratch" or "portal_idle", false)
    end

    if not self.entitlements_checked then
        self:CheckEntitlements()
    end
end

function MultiplayerMainScreen:CheckNewUser(onnofn, no_button_text)
    if Profile:SawNewUserPopup() then
        return false
    end

    local popup = PopupDialogScreen(STRINGS.UI.MAINSCREEN.NEWUSER_DETECTED_HEADER, STRINGS.UI.MAINSCREEN.NEWUSER_DETECTED_BODY,
    {
        {
            text = STRINGS.UI.MAINSCREEN.NEWUSER_YES, cb = function()
                TheFrontEnd:PopScreen()
                Profile:ShowedNewUserPopup()
                self:OnCreateServerButton()
            end,
        },
        {
            text = no_button_text, cb = function()
                TheFrontEnd:PopScreen()
                Profile:ShowedNewUserPopup()
                onnofn(self)
            end,
        },
    })

    TheFrontEnd:PushScreen(popup)

    return true
end

function MultiplayerMainScreen:GetHelpText()
    return ""
end

function MultiplayerMainScreen:CheckEntitlements()
    local ready, dlcs_owned = TheItems:GetOwnedEntitlements() -- Get entitlements if they're ready.

    -- Check if TheGenericKV is synced with online data.
    if not TheGenericKV.synced then
        TheGenericKV:ApplyOnlineProfileData()
    end

    if ready and TheGenericKV.synced then
        local dlcs_seen = {}
        local dlcs_json = TheGenericKV:GetKV("dlcs_seen")

        if dlcs_json then
            local status, dlcs_decoded = pcall(function()
                return json.decode(dlcs_json)
            end)

            if status and type(dlcs_decoded) == "table" then
                dlcs_seen = dlcs_decoded
            end
        end

        local to_present = {}

        for id, owned_count in pairs(dlcs_owned) do
            local seen_count = dlcs_seen[id] or 0
            local should_present = seen_count < owned_count

            print(id, owned_count, seen_count, should_present)

            if should_present then
                table.insert(to_present,
                {
                    id          = id,
                    seen_count  = seen_count,
                    owned_count = owned_count,
                })
            end
        end

        for _, v in ipairs(to_present) do
            local id, seen_count, owned_count = v.id, v.seen_count, v.owned_count
            local pack_type = GetPurchasePackFromEntitlement(id)

            if pack_type then
                local display_items = GetPurchasePackDisplayItems(pack_type)

                local options =
                {
                    allow_cancel = false,
                    box_build    = GetBoxBuildForItem(pack_type),
                }

                local function UpdateSeen()
                    dlcs_seen[id] = owned_count
                    TheGenericKV:SetKV("dlcs_seen", json.encode(dlcs_seen))
                end

                local box_popup = ItemBoxOpenerPopup(options, function(success_cb)
                    success_cb(display_items)
                end, UpdateSeen)

                TheFrontEnd:PushScreen(box_popup)
            else
                print("NO PACK TYPE FOR ENTITLEMENT: ", id)
            end
        end

        self.entitlements_checked = true
    end
end

return MultiplayerMainScreen