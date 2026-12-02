local FilterBar          = require("widgets/redux/filterbar")
local Image              = require("widgets/image")
local ImageButton        = require("widgets/imagebutton")
local ItemExplorer       = require("widgets/redux/itemexplorer")
local ItemImage          = require("widgets/redux/itemimage")
local Screen             = require("widgets/screen")
local SkinsPuppetClassic = require("widgets/skinspuppetclassic")
local Text               = require("widgets/text")
local Widget             = require("widgets/widget")
local TEMPLATES          = require("widgets/redux/templates")

require("clothing")

local SKIN_FIELDS =
{
    base = "base_skin",
    body = "body_skin",
    hand = "hand_skin",
    legs = "legs_skin",
    feet = "feet_skin",
}

-- Trying to use in-game strings for these, so I don't need to make localizations.
-- Unfortunately, there are some missing strings D:
local SKIN_CATEGORIES =
{
    { key = "base", label = STRINGS.UI.WARDROBESCREEN.BASE },
    { key = "body", label = STRINGS.UI.WARDROBESCREEN.BODY },
    { key = "hand", label = STRINGS.UI.WARDROBESCREEN.HAND },
    { key = "legs", label = STRINGS.UI.WARDROBESCREEN.LEGS },
    { key = "feet", label = STRINGS.UI.WARDROBESCREEN.FEET },
}

local EQUIPMENT_CATEGORIES =
{
    { key = "hat",   list = "HAT_LIST",   redux_list = "REDUX_HAT_LIST",   description = "Equip a hat item",  slot_icon = "equip_slot_head_hud" },
    { key = "torso", list = "TORSO_LIST", redux_list = "REDUX_TORSO_LIST", description = "Equip a body item", slot_icon = "equip_slot_body_hud" },
    { key = "tool",  list = "TOOL_LIST",  redux_list = "REDUX_TOOL_LIST",  description = "Equip a tool item", slot_icon = "equip_slot_hud" },
}

local LABELS =
{
    TOOL         = STRINGS.SCRAPBOOK.SUBCATS.TOOL,
    TORSO        = STRINGS.SKIN_TAG_CATEGORIES.CLOTHINGTYPE.CLOTHING_BODY,
    HAT          = STRINGS.SCRAPBOOK.SUBCATS.HAT,
    NAME         = STRINGS.UI.WARDROBESCREEN.SORT_NAME,
    NONE         = STRINGS.UI.OPTIONS.DEFAULT,
    SKINS        = STRINGS.UI.LOBBYSCREEN.SKINS,
    EQUIPMENT    = STRINGS.SCRAPBOOK.CATS.ITEMS,
    UNDO_CHANGES = STRINGS.UI.WARDROBESCREEN.RESET,
}

local FILTER_SEARCH_WIDTH = 180
local SORT_MODES = { "SORT_RELEASE", "SORT_NAME", "SORT_RARITY" }

local function CopyTable(source)
    local copy = {}

    for key, value in pairs(source or {}) do
        copy[key] = value
    end

    return copy
end

local function CopyPuppetData(source)
    local copy = {}

    for key, value in pairs(source) do
        copy[key] = value
    end

    copy.skin = CopyTable(source.skin)
    copy.items = CopyTable(source.items)

    return copy
end

local function GetLabels()
    return LABELS
end

local function CreateArrowButton(direction, on_click)
    local texture = "arrow2_"..direction
    local button = ImageButton(
        "images/global_redux.xml",
        texture..".tex",
        texture.."_over.tex",
        nil,
        texture.."_down.tex",
        texture.."_down.tex")

    button:SetOnClick(on_click)
    button:SetScale(0.7)

    return button
end

for _, category in ipairs(EQUIPMENT_CATEGORIES) do
    category.label = GetLabels()[string.upper(category.key)]
end

local function GetEquipmentCategory(category_key)
    for _, category in ipairs(EQUIPMENT_CATEGORIES) do
        if category.key == category_key then
            return category
        end
    end
end

local function GetEquipmentPrefabName(item, index)
    if item == nil then
        return nil
    end

    local prefabname = type(item) == "table" and item.prefabname or nil
    if type(prefabname) == "table" then
        return prefabname[index or 1]
    elseif prefabname ~= nil then
        return prefabname
    end

    local build = type(item) == "string" and item or item.build
    if type(build) ~= "string" or build == "" then
        return nil
    end

    if string.sub(build, 1, 5) == "swap_" then
        return string.sub(build, 6)
    elseif string.sub(build, 1, 4) == "hat_" then
        return string.sub(build, 5).."hat"
    end

    return build
end

local function GetEquipmentVariants(item)
    if type(item) ~= "table" then
        return { item }
    end

    local prefabnames = type(item.prefabname) == "table" and item.prefabname or nil
    local symbol_count = item.symbols ~= nil and #item.symbols or 0
    local variant_count = prefabnames ~= nil and #prefabnames or 0

    if item.altsymbols == true or prefabnames ~= nil then
        variant_count = math.max(variant_count, symbol_count)
    else
        return { item }
    end

    if variant_count == 0 then
        return { item }
    end

    local variants = {}

    for index = 1, variant_count do
        local variant = CopyTable(item)

        if item.symbols ~= nil and item.symbols[index] ~= nil then
            variant.symbol = item.symbols[index]
        end

        variant.symbols = nil
        variant.prefabname = GetEquipmentPrefabName(item, index)
        variant.altsymbols = nil

        table.insert(variants, variant)
    end

    return variants
end

local function SetInventoryImage(image, prefabname, fallback_prefabname)
    if prefabname == nil then
        prefabname = fallback_prefabname
    end

    if prefabname == nil then
        return
    end

    local texture = prefabname..".tex"
    local atlas = "images/inventoryimages/"..prefabname..".xml"

    if softresolvefilepath(atlas) == nil then
        atlas = GetInventoryItemAtlas(texture)
    end

    image:SetTexture(atlas, texture, fallback_prefabname ~= nil and fallback_prefabname..".tex" or nil)
end

local function GetEquipmentIdentity(item)
    if type(item) == "string" then
        return item
    end

    local prefabname = item.prefabname
    if type(prefabname) == "table" then
        prefabname = table.concat(prefabname, ",")
    end

    return table.concat(
    {
        tostring(item.build),
        tostring(item.symbol),

        item.symbols ~= nil and table.concat(item.symbols, ",") or "",

        tostring(item.render),
        tostring(item.overlay),
        tostring(prefabname),
    }, ":")
end

local function EquipmentMatchesSelected(option, selected)
    if option == selected then
        return true
    end

    if type(option) ~= "table" or type(selected) ~= "table"
    or option.build ~= selected.build then
        return false
    end

    if selected.symbols ~= nil then
        for index, symbol in ipairs(selected.symbols) do
            local prefabname = GetEquipmentPrefabName(selected, index)
            if option.symbol == symbol
            and (prefabname == nil or option.prefabname == prefabname) then
                return true
            end
        end

        return false
    end

    if selected.symbol ~= nil and option.symbol ~= selected.symbol then
        return false
    end

    local prefabname = GetEquipmentPrefabName(selected)
    if prefabname ~= nil then
        return option.prefabname == prefabname
    end

    return GetEquipmentIdentity(option) == GetEquipmentIdentity(selected)
end

local function GetEquipmentLabel(item, labels)
    if item == nil or item == "" then
        return labels.NONE
    end

    local build = type(item) == "string" and item or item.build
    local symbol = type(item) == "table" and item.symbol or nil
    local name = build or symbol or tostring(item)
    local prefabname = GetEquipmentPrefabName(item)

    if type(prefabname) == "string" then
        local localized_name = STRINGS.NAMES[string.upper(prefabname)]
        if localized_name ~= nil then
            return localized_name
        end
    end

    if type(item) == "table" and item.symbols ~= nil and #item.symbols > 1 then
        name = name.." ("..table.concat(item.symbols, ", ")..")"
    end

    return name
end

local function SetEquipmentButtonText(button, item, labels)
    button:SetSecondaryText(GetEquipmentLabel(item, labels))
    button.secondary_text:SetColour(UICOLOURS.GREY)
    button.secondary_text:SetColour(
        GetColorForItem(type(item) == "string" and item or "body_default1"))
end

local function GetEquipmentOptions(category, labels)
    local options = { { value = nil, label = labels.NONE, identity = "__none" } }
    local seen    = { ["__none"] = true }
    local config  = TUNING.CMM_MAINSCREEN
    local lists   = { config[category.list] }

    if TUNING.CMM_OPTIONS.REDUX_ITEMS then
        table.insert(lists, config[category.redux_list])
    end

    for _, list in ipairs(lists) do
        for _, item in ipairs(list) do
            local enabled = type(item) == "string" or item.condition == nil or item.condition

            if enabled and item ~= "" then
                for _, variant in ipairs(GetEquipmentVariants(item)) do
                    local identity = GetEquipmentIdentity(variant)

                    if not seen[identity] then
                        seen[identity] = true

                        table.insert(options,
                        {
                            value      = variant,
                            label      = GetEquipmentLabel(variant, labels),
                            identity   = identity,
                            prefabname = GetEquipmentPrefabName(variant),
                        })
                    end
                end
            end
        end
    end

    return options
end

local CustomPuppetSkinPanel = Class(Widget, function(self, owner, item_type)
    Widget._ctor(self, "CustomPuppetSkinPanel")

    self.owner = owner
    self.item_type = item_type

    local field = SKIN_FIELDS[item_type]

    local list_options =
    {
        scroll_context =
        {
            owner           = owner,
            input_receivers = { self },
            user_profile    = Profile,
            selection_type  = "single",
        },

        widget_width = 90,
        widget_height = 90,

        num_visible_rows = 3,
        num_columns = 5,

        scrollbar_offset = 20,

        activity_checker_fn = function(item_key)
            return owner.puppet_data.skin[field] == item_key
        end,

        activity_writer_fn = function() end,
    }

    local item_table = item_type == "base"
        and GetCharacterSkinBases(owner.puppet_data.prefab)
        or CLOTHING

    self.picker = self:AddChild(ItemExplorer("", item_type, item_table, list_options))
    self.picker:SetPosition(310, 130)

    -- Nice divider between skin name and description, yay.
    if self.picker.divider_top ~= nil then
        self.picker.divider_top:SetPosition(0, -25)
        self.picker.divider_top:ScaleToSize(475, 5)
    end

    if self.picker.description ~= nil then
        self.picker.description:SetPosition(0, -100)
    end

    self.picker._ApplyItemToCommerce = function(picker)
        picker.can_do_commerce = false
    end
    self.picker._ApplyItemToMarket = function(picker)
        picker.can_do_market = false
    end
    self.picker._UpdateItemSelectedInfo = function(picker)
        picker.can_show_steam = false
        picker.can_show_pack = false
        picker.should_show_set_info = false
        self:HideItemDetailsExtras()
    end
    self:HideItemDetailsExtras()

    self.filter_bar = self:AddChild(FilterBar(self.picker, "custompuppets"))

    if self.picker.scroll_list ~= nil then
        local hero_filter_button = self.filter_bar:AddFilter(
            STRINGS.UI.WARDROBESCREEN.SURVIVOR_FILTER_FMT,
            "survivor_filter_on.tex",
            "survivor_filter_off.tex",
            "heroFilter",
            GetAffinityFilterForHero(owner.puppet_data.prefab))
        self.picker.header:AddChild(hero_filter_button)

        local sort_button = self.filter_bar:AddSorter()
        self.picker.header:AddChild(sort_button)
        sort_button:SetOnClick(function()
            local current_mode = Profile:GetItemSortMode() or SORT_MODES[1]
            local current_index = 1

            for index, mode in ipairs(SORT_MODES) do
                if mode == current_mode then
                    current_index = index
                    break
                end
            end

            local next_mode = SORT_MODES[current_index % #SORT_MODES + 1]
            Profile:SetItemSortMode(next_mode)
            owner.sort_mode_changed = true
            sort_button:SetSortType(next_mode)
        end)

        local search_box
        if item_type == "base" then
            self.filter_bar:HideFilter("heroFilter")
            search_box = self.filter_bar:AddSearch()
        else
            search_box = self.filter_bar:AddSearch(true)
        end
        self.picker.header:AddChild(search_box)
        search_box.textbox_root.textbox_bg:ScaleToSize(FILTER_SEARCH_WIDTH, 40)
        search_box.textbox_root.textbox:SetRegionSize(FILTER_SEARCH_WIDTH - 30, 40)

        local update_positions = self.filter_bar._UpdatePositions
        self.filter_bar._UpdatePositions = function(filter_bar)
            update_positions(filter_bar)

            if filter_bar.search_box ~= nil then
                local width = filter_bar.picker.scroll_list:GetScrollRegionSize()
                local controls_right = -width / 2 + 10

                for _, filter in ipairs(filter_bar.filter_btns) do
                    if filter.widget:IsVisible() then
                        local position = filter.widget:GetPosition()
                        controls_right = math.max(
                            controls_right,
                            position.x + filter.widget.size_x / 2)
                    end
                end

                if filter_bar.sort_btn ~= nil then
                    local position = filter_bar.sort_btn:GetPosition()
                    controls_right = math.max(
                        controls_right,
                        position.x + filter_bar.sort_btn.size_x / 2)
                end

                filter_bar.search_box:SetPosition(
                    controls_right + 8 + FILTER_SEARCH_WIDTH / 2,
                    4)
            end
        end
        self.filter_bar:_UpdatePositions()
        self.filter_bar:RefreshFilterState()
        self.picker.header.focus_forward = self.filter_bar
        self.focus_forward = self.filter_bar:BuildFocusFinder()
    else
        self.filter_bar:Kill()
        self.filter_bar = nil
        self.focus_forward = self.picker
    end
end)

function CustomPuppetSkinPanel:HideItemDetailsExtras()
    local picker = self.picker

    if picker.progress ~= nil then
        picker.progress:Hide()
    end

    if picker.scroll_list ~= nil then
        for _, widget in ipairs(picker.scroll_list:GetListWidgets()) do
            if widget.owned_count ~= nil then
                widget.owned_count:Hide()
            end
        end
    end

    for _, widget in pairs(
    {
        picker.focus_rarity,
        picker.collection_title,
        picker.action_info,
        picker.divider_bottom,
        picker.store_btn,
        picker.interact_root,
    }) do
        if widget ~= nil then
            widget:Hide()
        end
    end
end

function CustomPuppetSkinPanel:OnClickedItem(item_data)
    if item_data.is_active or not item_data.is_owned then
        self.owner:SelectSkin(self.item_type, item_data.item_key)
    end

    if self.picker ~= nil then
        self:HideItemDetailsExtras()
    end
end

function CustomPuppetSkinPanel:OnShow()
    CustomPuppetSkinPanel._base.OnShow(self)
    if self.filter_bar ~= nil then
        self.filter_bar:RefreshFilterState()
    end
    self:HideItemDetailsExtras()
end

local CustomPuppetEquipmentPanel = Class(Widget, function(self, owner, category, labels)
    Widget._ctor(self, "CustomPuppetEquipmentPanel")

    self.owner = owner

    self.category = category
    self.labels = labels

    self.options = GetEquipmentOptions(category, labels)

    self.search_root = self:AddChild(TEMPLATES.StandardSingleLineTextEntry("", FILTER_SEARCH_WIDTH, 40, nil, nil, STRINGS.UI.WARDROBESCREEN.SEARCH))

    self.search_root:SetPosition(310, 300)
    self.search_root.textbox_bg:ScaleToSize(FILTER_SEARCH_WIDTH, 40)
    self.search_root.textbox:SetRegionSize(FILTER_SEARCH_WIDTH - 30, 40)
    self.search_root.textbox:SetHAlign(ANCHOR_MIDDLE)
    self.search_root.textbox.prompt:SetHAlign(ANCHOR_MIDDLE)
    self.search_root.textbox:SetTextLengthLimit(24)
    self.search_root.textbox:EnableWordWrap(false)

    self.search_root.textbox.OnTextInputted = function()
        self:RefreshItems()
    end

    self.scroll_list = self:AddChild(self:_BuildGrid())

    self.scroll_list:SetPosition(310, 115)
    self.search_root:SetFocusChangeDir(MOVE_DOWN, self.scroll_list)
    self.scroll_list:SetFocusChangeDir(MOVE_UP, self.search_root)

    self:RefreshItems()

    self.focus_forward = self.search_root
end)

function CustomPuppetEquipmentPanel:_BuildGrid()
    local function ItemCtor(context, index)
        local widget = ItemImage(Profile, self)
        widget:ScaleToSize(80)
        widget.owned_count:Hide()
        widget.warning = false
        widget.warn_marker:Hide()
        widget.data = nil

        widget.item_icon = widget.frame:AddChild(Image())
        widget.item_icon:SetPosition(0, 0)
        widget.item_icon:SetClickable(false)

        widget:SetOnClick(function()
            if widget.data ~= nil then
                self.owner:SelectEquipment(self.category.key, widget.data.value)
            end
        end)

        return widget
    end

    local function ApplyItem(context, widget, data)
        widget.data = data

        if data ~= nil then
            widget.frame:SetBlank()
            widget.frame:_SetRarity(GetRarityForItem("body_default1"))
            SetInventoryImage(widget.item_icon, data.prefabname, self.category.slot_icon)
            widget:SetInteractionState(data.selected, true, false, false, false)
            widget:Show()
        else
            widget:ClearFrame()
            widget.owned_count:SetString("")
            widget:Hide()
        end
    end

    return TEMPLATES.ScrollingGrid({},
    {
        scroll_context   = {},

        widget_width     = 90,
        widget_height    = 90,

        num_visible_rows = 3,
        num_columns      = 5,

        item_ctor_fn     = ItemCtor,
        apply_fn         = ApplyItem,

        scrollbar_offset = 20,
    })
end

function CustomPuppetEquipmentPanel:RefreshItems()
    local search   = string.lower(TrimString(self.search_root.textbox:GetString() or ""))
    local selected = self.owner.puppet_data.items[self.category.key]

    local items = {}

    for _, option in ipairs(self.options) do
        local label = string.lower(option.label)
        local build = option.value ~= nil and GetEquipmentIdentity(option.value) or ""

        if search == "" or string.find(label, search, 1, true) ~= nil
        or string.find(string.lower(build), search, 1, true) ~= nil then
            table.insert(items,
            {
                value      = option.value,
                label      = option.label,
                prefabname = option.prefabname,
                selected   = EquipmentMatchesSelected(option.value, selected),
            })
        end
    end

    self.scroll_list:SetItemsData(items)
end

local CustomPuppetScreenClassic = Class(Screen, function(self, puppet_data, on_accept)
    Screen._ctor(self, "CustomPuppetScreenClassic")

    self.puppet_data = CopyPuppetData(puppet_data)
    self.currentcharacter = self.puppet_data.prefab
    self.on_accept = on_accept
    self.original_item_sort_mode = Profile:GetItemSortMode()
    self.sort_count_suppressed = false
    self.sort_mode_changed = false

    self.labels = GetLabels()
    self.panels = {}
    self.active_category = "base"

    self.letterbox = self:AddChild(TEMPLATES.old.ForegroundLetterbox())

    self.root = self:AddChild(TEMPLATES.ScreenRoot())
    self.root:AddChild(TEMPLATES.BrightMenuBackground())

    self.preview_root = self.root:AddChild(Widget("preview_root"))
    self.preview_root:SetPosition(-100, -30)

    self.puppet_base_offset = { 0, -135 }
    self.glow_base_offset = { 0, -30 }

    self.puppet_root = self.preview_root:AddChild(Widget("puppet_root"))

    self.glow = self.puppet_root:AddChild(Image("images/lobbyscreen.xml", "glow.tex"))

    self.glow:SetPosition(self.glow_base_offset[1], self.glow_base_offset[2])
    self.glow:SetScale(1.8)
    self.glow:SetTint(1, 1, 1, 0.5)
    self.glow:SetClickable(false)

    self.puppet = self.puppet_root:AddChild(SkinsPuppetClassic(puppet_data.prefab, WHITE, { 1, 1, 1 }))
    self.puppet.allow_equipment_on_skin = true
    self.puppet:AddShadow()
    self.puppet_default_scale = 0.75
    self.puppet:SetPosition(self.puppet_base_offset[1], self.puppet_base_offset[2])
    self.puppet:SetScale(self.puppet_default_scale)
    self.puppet:SetClickable(false)
    self.puppet:StartAnimUpdate()

    self.skinmodes = GetSkinModes(self.currentcharacter)
    self.selected_skinmode = self.skinmodes[1]

    self.character_selector = self.root:AddChild(Widget("CustomPuppetCharacterSelector"))
    self.character_selector:SetPosition(-100, 265)

    self.character_previous = self.character_selector:AddChild(CreateArrowButton("left", function()
        self:ChangeCharacterBy(-1)
    end))
    self.character_previous:SetPosition(-145, 0)

    self.character_label = self.character_selector:AddChild(Text(HEADERFONT, 30, self:GetCharacterName()))
    self.character_label:SetRegionSize(220, 42)
    self.character_label:SetHAlign(ANCHOR_MIDDLE)

    self.character_next = self.character_selector:AddChild(CreateArrowButton("right", function()
        self:ChangeCharacterBy(1)
    end))
    self.character_next:SetPosition(145, 0)

    self.character_previous:SetFocusChangeDir(MOVE_RIGHT, self.character_next)
    self.character_next:SetFocusChangeDir(MOVE_LEFT, self.character_previous)

    self.name_root = self.root:AddChild(TEMPLATES.StandardSingleLineTextEntry(self.puppet_data.name or "",
    250, 40, nil, nil, self.labels.NAME))

    -- Do we limit the puppet name? idk.
    self.name_root:SetPosition(-100, -260)
    self.name_root.textbox:SetHAlign(ANCHOR_MIDDLE)
    self.name_root.textbox.prompt:SetHAlign(ANCHOR_MIDDLE)
    self.name_root.textbox:SetColour(UICOLOURS.BLACK)
    self.name_root.textbox:SetTextLengthLimit(25)
    self.name_root.textbox:EnableWordWrap(false)

    self.name_root.textbox.OnTextInputted = function()
        self.puppet_data.name = self.name_root.textbox:GetString()
        self:ApplyPreview()
    end

    self.undo_button = self.root:AddChild(TEMPLATES.StandardButton(function()
        self:ResetCustomization()
    end, self.labels.UNDO_CHANGES, { 240, 40 }))
    self.undo_button.image:ScaleToSize(180, 40)
    self.undo_button:SetPosition(-100, -310)

    self.skin_tooltip = self.root:AddChild(TEMPLATES.ScreenTooltip())
    -- Adjust this position independently to move the skin descriptions.
    self.skin_tooltip:SetPosition(-480, -213)

    self.equipment_tooltip = self.root:AddChild(TEMPLATES.ScreenTooltip())
    -- Adjust this position to move the "Equip a ... item" descriptions.
    self.equipment_tooltip:SetPosition(-480, -213)

    self.button_base = TEMPLATES.WardrobeButton(
        STRINGS.UI.WARDROBESCREEN.BASE,
        function() self:ShowCategory("base") end,
        STRINGS.UI.WARDROBESCREEN.TOOLTIP_BASE,
        self.skin_tooltip)
    self.button_body = TEMPLATES.WardrobeButton(
        STRINGS.UI.WARDROBESCREEN.BODY,
        function() self:ShowCategory("body") end,
        STRINGS.UI.WARDROBESCREEN.TOOLTIP_BODY,
        self.skin_tooltip)
    self.button_hand = TEMPLATES.WardrobeButton(
        STRINGS.UI.WARDROBESCREEN.HAND,
        function() self:ShowCategory("hand") end,
        STRINGS.UI.WARDROBESCREEN.TOOLTIP_HAND,
        self.skin_tooltip)
    self.button_legs = TEMPLATES.WardrobeButton(
        STRINGS.UI.WARDROBESCREEN.LEGS,
        function() self:ShowCategory("legs") end,
        STRINGS.UI.WARDROBESCREEN.TOOLTIP_LEGS,
        self.skin_tooltip)
    self.button_feet = TEMPLATES.WardrobeButton(
        STRINGS.UI.WARDROBESCREEN.FEET,
        function() self:ShowCategory("feet") end,
        STRINGS.UI.WARDROBESCREEN.TOOLTIP_FEET,
        self.skin_tooltip)

    self.button_tool = TEMPLATES.WardrobeButton(
        self.labels.TOOL,
        function() self:ShowCategory("tool") end,
        GetEquipmentCategory("tool").description,
        self.equipment_tooltip)
    self.button_torso = TEMPLATES.WardrobeButton(
        self.labels.TORSO,
        function() self:ShowCategory("torso") end,
        GetEquipmentCategory("torso").description,
        self.equipment_tooltip)
    self.button_hat = TEMPLATES.WardrobeButton(
        self.labels.HAT,
        function() self:ShowCategory("hat") end,
        GetEquipmentCategory("hat").description,
        self.equipment_tooltip)

    -- Apply only the rarity frame. SetItem would also draw the unwanted SWAP_ICON.
    for _, button in ipairs({ self.button_tool, self.button_torso, self.button_hat }) do
        button.icon:_SetRarity(GetRarityForItem("body_default1"))
        button.icon:SetScale(0.55)
    end

    for _, category in ipairs(EQUIPMENT_CATEGORIES) do
        local button = category.key == "tool" and self.button_tool
            or category.key == "torso" and self.button_torso
            or self.button_hat
        button.slot_icon = button.icon:AddChild(Image())
        button.slot_icon:SetPosition(0, 0)
        button.slot_icon:SetScale(1.2)
        button.slot_icon:SetClickable(false)
        SetInventoryImage(button.slot_icon, category.slot_icon)
    end

    self.category_buttons =
    {
        base = self.button_base,
        body = self.button_body,
        hand = self.button_hand,
        legs = self.button_legs,
        feet = self.button_feet,
        tool = self.button_tool,
        torso = self.button_torso,
        hat = self.button_hat,
    }

    self.menu = self.root:AddChild(TEMPLATES.StandardMenu(
    {
        { widget = self.button_feet },
        { widget = self.button_legs },
        { widget = self.button_hand },
        { widget = self.button_body },
        { widget = self.button_base },
    }, 65, nil, nil, false))

    local menu_position = self.menu:GetPosition()
    self.equipment_menu = self.root:AddChild(TEMPLATES.StandardMenu(
    {
        { widget = self.button_tool },
        { widget = self.button_torso },
        { widget = self.button_hat },
    }, 65, nil, nil, false))
    self.equipment_menu:SetPosition(menu_position.x, menu_position.y + 130)
    self.equipment_menu:Hide()

    self.category_selector = self.root:AddChild(Widget("CustomPuppetCategorySelector"))
    -- Change X to move the selector horizontally and the Y offset to move it vertically.
    self.category_selector:SetPosition(menu_position.x - 50, menu_position.y + 330)

    self.category_previous = self.category_selector:AddChild(CreateArrowButton("left", function()
        self:ToggleCategoryGroup()
    end))
    self.category_previous:SetScale(0.6)
    self.category_previous:SetPosition(-85, 0)

    self.category_label = self.category_selector:AddChild(Text(HEADERFONT, 22, self.labels.SKINS))
    self.category_label:SetRegionSize(150, 36)
    self.category_label:SetHAlign(ANCHOR_MIDDLE)

    self.category_next = self.category_selector:AddChild(CreateArrowButton("right", function()
        self:ToggleCategoryGroup()
    end))
    self.category_next:SetScale(0.6)
    self.category_next:SetPosition(85, 0)

    self.category_previous:SetFocusChangeDir(MOVE_RIGHT, self.category_next)
    self.category_next:SetFocusChangeDir(MOVE_LEFT, self.category_previous)

    self.back_button = self.root:AddChild(TEMPLATES.BackButton(function()
        self:Accept()
    end, STRINGS.UI.WARDROBESCREEN.ACCEPT))

    self:ApplyPreview()
    self:ShowCategory(self.active_category)

    self.default_focus = self.menu
end)

-- I think we could use STRINGS.CHARACTER_NAMES too...
-- But that displays their full name like Wilson P. Higgsbury LMAO
function CustomPuppetScreenClassic:GetCharacterName()
    return STRINGS.NAMES[string.upper(self.puppet_data.prefab)] or self.puppet_data.prefab
end

function CustomPuppetScreenClassic:ChangeCharacterBy(direction)
    local characters = CMMGetPuppetCharacters()
    local current_index

    for index, prefab in ipairs(characters) do
        if prefab == self.currentcharacter then
            current_index = index
            break
        end
    end

    assert(current_index ~= nil, "Current custom puppet character is not selectable.")

    local next_index = current_index + direction
    if next_index < 1 then
        next_index = #characters
    elseif next_index > #characters then
        next_index = 1
    end

    self:ChangeCharacter(characters[next_index])
end

function CustomPuppetScreenClassic:ShowCategoryGroup(group)
    if group == "equipment" then
        self:ShowCategory(self.last_equipment_category or "tool")
    else
        self:ShowCategory(self.last_skin_category or "base")
    end
end

function CustomPuppetScreenClassic:ToggleCategoryGroup()
    self:ShowCategoryGroup(self.category_group == "skins" and "equipment" or "skins")
end

function CustomPuppetScreenClassic:ShowCategory(category_key)
    if self.active_panel ~= nil then
        self.active_panel:Hide()
    end

    self.active_category = category_key

    local panel = self.panels[category_key]

    if panel == nil then
        local skin_field = SKIN_FIELDS[category_key]

        if skin_field ~= nil then
            if not self.sort_count_suppressed
            and self.original_item_sort_mode == "SORT_COUNT" then
                Profile:SetItemSortMode("SORT_RELEASE")
                self.sort_count_suppressed = true
            end

            panel = self.root:AddChild(CustomPuppetSkinPanel(self, category_key))
        else
            local category

            for _, item_category in ipairs(EQUIPMENT_CATEGORIES) do
                if item_category.key == category_key then
                    category = item_category
                    break
                end
            end

            assert(category ~= nil, "Unknown Custom Puppet category: "..tostring(category_key))
            panel = self.root:AddChild(CustomPuppetEquipmentPanel(self, category, self.labels))
        end

        self.panels[category_key] = panel
    end

    panel:Show()

    self.active_panel = panel

    self.menu:UnselectAll()
    self.equipment_menu:UnselectAll()
    self.category_buttons[category_key]:Select()
    local active_menu
    if SKIN_FIELDS[category_key] ~= nil then
        self.category_group = "skins"
        self.last_skin_category = category_key
        self.category_label:SetString(self.labels.SKINS)
        self.menu:Show()
        self.equipment_menu:Hide()
        active_menu = self.menu
    else
        self.category_group = "equipment"
        self.last_equipment_category = category_key
        self.category_label:SetString(self.labels.EQUIPMENT)
        self.menu:Hide()
        self.equipment_menu:Show()
        active_menu = self.equipment_menu
    end

    active_menu:SetFocusChangeDir(MOVE_RIGHT, panel)
    active_menu:SetFocusChangeDir(MOVE_UP, self.category_previous)
    panel:SetFocusChangeDir(MOVE_LEFT, active_menu)
    self.category_previous:SetFocusChangeDir(MOVE_DOWN, active_menu)
    self.category_next:SetFocusChangeDir(MOVE_DOWN, active_menu)

    self:_UpdateMenu()
end

function CustomPuppetScreenClassic:_UpdateMenu()
    local skin = self.puppet_data.skin
    self.button_base:SetItem(skin.base_skin or self.currentcharacter .. "_none")
    self.button_body:SetItem(skin.body_skin or "body_default1")
    self.button_hand:SetItem(skin.hand_skin or "hand_default1")
    self.button_legs:SetItem(skin.legs_skin or "legs_default1")
    self.button_feet:SetItem(skin.feet_skin or "feet_default1")

    local items = self.puppet_data.items
    SetEquipmentButtonText(self.button_tool, items.tool, self.labels)
    SetEquipmentButtonText(self.button_torso, items.torso, self.labels)
    SetEquipmentButtonText(self.button_hat, items.hat, self.labels)
end

function CustomPuppetScreenClassic:ChangeCharacter(prefab)
    if self.puppet_data.prefab == prefab then
        return
    end

    self.puppet_data.prefab = prefab
    self.currentcharacter = prefab
    self.puppet_data.skin.base_skin = prefab.."_none"
    self.character_label:SetString(self:GetCharacterName())

    self.skinmodes = GetSkinModes(prefab)
    self.selected_skinmode = self.skinmodes[1]

    for category_key, panel in pairs(self.panels) do
        if SKIN_FIELDS[category_key] ~= nil then
            self.root:RemoveChild(panel)

            panel:Kill()

            self.panels[category_key] = nil
        end
    end

    self.active_panel = nil

    self:ApplyPreview()
    self:ShowCategory(self.active_category)
end

function CustomPuppetScreenClassic:SelectSkin(item_type, item_key)
    self.puppet_data.skin[SKIN_FIELDS[item_type]] = item_key

    self:ApplyPreview()
    self:_UpdateMenu()
end

function CustomPuppetScreenClassic:SelectEquipment(item_type, item)
    self.puppet_data.items[item_type] = item

    self:ApplyPreview()
    self:_UpdateMenu()
    self.active_panel:RefreshItems()
end

function CustomPuppetScreenClassic:ResetCustomization()
    self.puppet_data.skin = { base_skin = self.currentcharacter.."_none" }
    self.puppet_data.items = {}

    self:ApplyPreview()
    self:_UpdateMenu()

    for _, panel in pairs(self.panels) do
        if panel.picker ~= nil then
            panel.picker.hidden_selected_item_data = nil
            panel.picker:ClearSelection()
        end

        if panel.filter_bar ~= nil then
            panel.filter_bar:RefreshFilterState()
        elseif panel.picker ~= nil then
            panel.picker:RefreshItems()
        elseif panel.RefreshItems ~= nil then
            panel:RefreshItems()
        end
    end
end

function CustomPuppetScreenClassic:ApplyPreview()
    local skin  = self.puppet_data.skin or {}
    local items = self.puppet_data.items or {}
    local clothing =
    {
        body = skin.body_skin,
        hand = skin.hand_skin,
        legs = skin.legs_skin,
        feet = skin.feet_skin,
    }

    self.puppet:InitSkins(
    {
        prefab    = self.puppet_data.prefab,
        name      = self.puppet_data.name,
        base_skin = skin.base_skin,
        body_skin = clothing.body,
        hand_skin = clothing.hand,
        legs_skin = clothing.legs,
        feet_skin = clothing.feet,
    })

    self.puppet:SetSkins(
        self.currentcharacter,
        skin.base_skin,
        clothing,
        true,
        self.selected_skinmode)

    self.puppet:SetTool(items.tool)
    self.puppet:SetTorso(items.torso)
    self.puppet:SetHat(items.hat)

    local skinmode = self.selected_skinmode

    self.puppet:SetScale((skinmode.scale or 1) * self.puppet_default_scale)

    local puppet_x = self.puppet_base_offset[1]
    local puppet_y = self.puppet_base_offset[2]

    local glow_x = self.glow_base_offset[1]
    local glow_y = self.glow_base_offset[2]

    if skinmode.offset ~= nil then
        puppet_x = puppet_x + (skinmode.offset[1] or 0)
        puppet_y = puppet_y + (skinmode.offset[2] or 0)
    end

    self.puppet:SetPosition(puppet_x, puppet_y)
    self.glow:SetPosition(glow_x, glow_y)

    -- REMINDER: Name below the puppet, not the namebox.
    if self.puppet.name ~= nil then
        self.puppet.name:SetPosition(0, -70)
        if self.puppet_data.name ~= nil and self.puppet_data.name ~= "" then
            self.puppet.name:Show()
        else
            self.puppet.name:Hide()
        end
    end
end

function CustomPuppetScreenClassic:Close()
    if self.sort_count_suppressed and not self.sort_mode_changed then
        Profile:SetItemSortMode(self.original_item_sort_mode)
    end

    TheFrontEnd:PopScreen()
end

function CustomPuppetScreenClassic:Accept()
    local edited_puppet = self.puppet_data
    local on_accept = self.on_accept

    self:Close()

    if on_accept ~= nil then
        on_accept(edited_puppet)
    end
end

function CustomPuppetScreenClassic:OnControl(control, down)
    if not down and control == CONTROL_CANCEL then
        self:Close()
        return true
    end

    if CustomPuppetScreenClassic._base.OnControl(self, control, down) then
        return true
    end

    return false
end

function CustomPuppetScreenClassic:OnBecomeActive()
    self._base.OnBecomeActive(self)

    for _, panel in pairs(self.panels) do
        if panel.filter_bar ~= nil then
            panel.filter_bar:RefreshFilterState()
        elseif panel.RefreshItems ~= nil then
            panel:RefreshItems()
        end
    end

end

function CustomPuppetScreenClassic:OnBecomeInactive()
    self._base.OnBecomeInactive(self)
end

return CustomPuppetScreenClassic