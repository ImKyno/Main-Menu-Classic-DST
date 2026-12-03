-- Edited SkinsAndEquipmentPuppet to fit our needs with some new flavors.
-- But always trying to maintain original aspects of it!
local ModPuppetsClassic = require("cmm_puppetsclassic")
local Text              = require("widgets/text")
local Button            = require("widgets/button")
local SkinsPuppet       = require("widgets/skinspuppet")

require("clothing")

local anims =
{
    emoteXL_waving1    = 0.10,
    emoteXL_waving2    = 0.10,
    emoteXL_waving3    = 0.30,
    emoteXL_waving4    = 0.10,
    emoteXL_happycheer = 0.10,
    emoteXL_sad        = 0.20,
    emoteXL_angry      = 0.10,
    emoteXL_annoyed    = 0.20,
    emoteXL_facepalm   = 0.20,
}

local anims_redux =
{
    emoteXL_bonesaw    = 0.10,
    emoteXL_kiss       = 0.20,
    emote_strikepose   = 0.30,
    emote_fistshake    = 0.10,
    emote_flex         = 0.10,
    emote_impatient    = 0.50,
    emote_jumpcheer    = 0.40,
    emote_laugh        = 0.20,
    emote_shrug        = 0.20,
    emote_sleepy       = 0.30,
    emote_yawn         = 0.30,
    emote_slowclap     = 0.10,
    emote_swoon        = 0.20,
    emote_hat_tip      = 0.20,
}

if TUNING.CMM_OPTIONS.REDUX_ANIMS then
    for anim, weight in pairs(anims_redux) do
        anims[anim] = weight
    end
end

local function VerifyCharacter(character)
    for _, prefab in ipairs(CMMGetPuppetCharacters()) do
        if prefab == character then
            return true
        end
    end

    return false
end

local function ClearToolSpecialRender(animstate)
    animstate:ClearOverrideSymbol("swap_object")
    animstate:ClearOverrideSymbol("lantern_overlay")
    animstate:ClearOverrideSymbol("swap_shield")

    animstate:Hide("LANTERN_OVERLAY")
    animstate:Hide("lantern_overlay")

    animstate:ShowSymbol("swap_object")
end

local function GetRenderableClothingSkin(item_key)
    if item_key == nil or item_key == "" then
        return nil
    end

    local clothing_data = CLOTHING[item_key]

    return clothing_data ~= nil and type(clothing_data.symbol_overrides) == "table" and item_key or nil
end

local function SanitizeClothingSkins(clothing)
    return
    {
        body = GetRenderableClothingSkin(clothing.body),
        hand = GetRenderableClothingSkin(clothing.hand),
        legs = GetRenderableClothingSkin(clothing.legs),
        feet = GetRenderableClothingSkin(clothing.feet),
    }
end

local function OverrideToolSymbol(animstate, target_symbol, tool_override, symbol)
    if tool_override.skin_build ~= nil then
        animstate:OverrideItemSkinSymbol(target_symbol, tool_override.skin_build, symbol, 0, tool_override.build)
    else
        animstate:OverrideSymbol(target_symbol, tool_override.build, symbol)
    end
end

local function ApplyToolOverride(self, tool_override)
    local animstate = self.animstate
    local render = tool_override.render

    if render == "swap_shield" then
        OverrideToolSymbol(animstate, "lantern_overlay", tool_override, tool_override.symbol)

        animstate:HideSymbol("swap_object")

        animstate:Show("lantern_overlay")
        animstate:Show("LANTERN_OVERLAY")
    elseif render == "wathgrithr_shield" then
        animstate:HideSymbol("swap_object")

        OverrideToolSymbol(animstate, "lantern_overlay", tool_override, tool_override.symbol)
        OverrideToolSymbol(animstate, "swap_shield", tool_override, tool_override.symbol)

        animstate:Show("lantern_overlay")
    else
        OverrideToolSymbol(animstate, "swap_object", tool_override, tool_override.symbol)

        if render == "swap_lantern" then
            OverrideToolSymbol(animstate, "lantern_overlay", tool_override, tool_override.overlay)

            animstate:Show("lantern_overlay")
            animstate:Show("LANTERN_OVERLAY")
        end
    end

    animstate:Show("ARM_carry")
    animstate:Hide("ARM_normal")
end

local function HideToolOverrideForIdle(self)
    local animstate = self.animstate
    local render    = self.tool_override and self.tool_override.render

    if render == "swap_shield" or render == "wathgrithr_shield" or render == "swap_lantern" then
        animstate:ClearOverrideSymbol("lantern_overlay")
        animstate:ClearOverrideSymbol("swap_shield")

        animstate:Hide("LANTERN_OVERLAY")
        animstate:Hide("lantern_overlay")
    end

    if render == "swap_shield" or render == "wathgrithr_shield" then
        animstate:ShowSymbol("swap_object")
    end
end

local SkinsPuppetClassic = Class(SkinsPuppet, function(self, character, colour, scale, custom_click_callback)
    SkinsPuppet._ctor(self)

    self.custom_click_callback = custom_click_callback

    if VerifyCharacter(character) then
        self.character = character
    else
        local characters = CMMGetPuppetCharacters()
        self.character = characters[math.random(#characters)]
    end

    self:SetCharacter(self.character)
    self:SetClickable(true) -- false prevents names from appearing (?)

    self.anim:SetScale(unpack(scale))

    self:DoInit(colour)
end)

function SkinsPuppetClassic:DoInit(colour)
    if BASE_TORSO_TUCK[self.character] then
        self.animstate:OverrideSkinSymbol("torso", self.character, "torso_pelvis")
        self.animstate:OverrideSkinSymbol("torso_pelvis", self.character, "torso")
    end

    self.animstate:SetMultColour(unpack(colour))

    self.name = self:AddChild(Text(NEWFONT, 35, "", WHITE))
    self.name:SetPosition(0, -35)
    self.name:Hide()
end

function SkinsPuppetClassic:InitSkins(player_data)
    self.has_body = false
    self.has_base = false
    self.is_halloween_costume = false

    self.animstate:ClearOverrideSymbol("swap_body")

    if player_data then
        local prefab_ok = VerifyCharacter(player_data.prefab)

        self.netid = player_data.netid
        self.character = prefab_ok and player_data.prefab or self.character

        local base = prefab_ok and player_data.base_skin or nil

        local clothing =
        {
            body = player_data.body_skin,
            hand = player_data.hand_skin,
            legs = player_data.legs_skin,
            feet = player_data.feet_skin,
        }

        if self.allow_equipment_on_skin then
            clothing = SanitizeClothingSkins(clothing)
        end

        self.has_body = clothing.body ~= nil and clothing.body ~= ""
        self.has_base = base ~= nil and base ~= ""

        if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
            print("Classic Main Menu Mod - Puppet Skins | "..
            "Character: "..tostring(self.character)..
            " | Base: "..tostring(base)..
            " | Body: "..tostring(clothing.body)..
            " | Hand: "..tostring(clothing.hand)..
            " | Legs: "..tostring(clothing.legs)..
            " | Feet: "..tostring(clothing.feet))
        end

        self:SetSkins(self.character, base, clothing, true)

        local player_name = tostring(player_data.name or "")

        self.name:SetTruncatedString(player_name, 200, 25, true)
        self.name:Hide()

        if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
            print("Classic Main Menu Mod - InitSkins".." | Character: "..tostring(self.character)..
            " | Player: "..player_name.. " | Prefab valid: "..tostring(prefab_ok))
        end
    else
        self.name:Hide()

        if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
            print("Classic Main Menu Mod - InitSkins received nil player_data.")
        end
    end

    self:ResetHat()
end

local _SetSkins = SkinsPuppet.SetSkins
function SkinsPuppetClassic:SetSkins(prefabname, base_item, clothing_names, skip_change_emote, skinmode, monkey_curse)
    if self.allow_equipment_on_skin and clothing_names ~= nil then
        clothing_names = SanitizeClothingSkins(clothing_names)
    end

    return _SetSkins(self, prefabname, base_item, clothing_names, skip_change_emote, skinmode, monkey_curse)
end

function SkinsPuppetClassic:ResetHat()
    self.animstate:ClearOverrideSymbol("swap_hat")
    self.animstate:ClearOverrideSymbol("headbase_hat")

    self.animstate:Hide("HAT")
    self.animstate:Hide("HAIR_HAT")
    self.animstate:Show("HAIR_NOHAT")
    self.animstate:Show("HAIR")
    self.animstate:Show("HEAD")
    self.animstate:Hide("HEAD_HAT")
    self.animstate:Hide("HEAD_HAT_NOHELM")
    self.animstate:Hide("HEAD_HAT_HELM")
end

function SkinsPuppetClassic:SetTool(tool, skin)
    if tool == nil then
        if not self.allow_equipment_on_skin then
            return
        end

        ClearToolSpecialRender(self.animstate)

        self.tool_override         = nil
        self.pending_tool_override = nil
        self.item_equip            = false

        self.animstate:Hide("ARM_carry")
        self.animstate:Show("ARM_normal")

        return
    end

    local build
    local symbol
    local render
    local overlay

    if type(tool) == "string" then
        build  = tool
        symbol = tool
    else
        build  = tool.build
        symbol = tool.symbol

        if tool.symbols ~= nil and #tool.symbols > 0 then
            symbol = tool.symbols[math.random(#tool.symbols)]
        end

        symbol  = symbol or build
        render  = tool.render
        overlay = tool.overlay
    end

    if render == nil then
        if build == "swap_eye_shield" then
            render = "swap_shield"
        elseif build == "swap_wathgrithr_shield" then
            render = "wathgrithr_shield"
        elseif build == "swap_lantern" then
            render = "swap_lantern"
            overlay = overlay or "lantern_overlay"
        end
    end

    if render == "swap_lantern" then
        overlay = overlay or "lantern_overlay"
    end

    if build == nil or symbol == nil then
        return
    end

    if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
        print("Classic Main Menu Mod - Puppet Tool | "..
        "Character: "..tostring(self.character).." | Build: "..tostring(build).." | Symbol: "..tostring(symbol))
    end

    ClearToolSpecialRender(self.animstate)

    self.pending_tool_override = nil

    self.tool_override =
    {
        build      = build,
        skin_build = skin ~= nil and GetBuildForItem(skin) or nil,
        symbol     = symbol,
        render     = render,
        overlay    = overlay,
    }

    ApplyToolOverride(self, self.tool_override)
end

function SkinsPuppetClassic:SetTorso(torso, skin)
    if (self.has_body and not self.allow_equipment_on_skin) or self.is_halloween_costume then
        return
    end

    if torso == nil or torso == "" then
        if self.allow_equipment_on_skin then
            self.animstate:ClearOverrideSymbol("swap_body_tall")

            if not self.has_body then
                self.animstate:ClearOverrideSymbol("swap_body")
            end
        end

        return
    end

    local build
    local symbol
    local target_symbol = "swap_body"

    if type(torso) == "string" then
        build  = torso
        symbol = "swap_body"
    else
        build         = torso.build
        symbol        = torso.symbol
        target_symbol = torso.render or target_symbol

        if torso.symbols ~= nil and #torso.symbols > 0 then
            symbol = torso.symbols[math.random(#torso.symbols)]
        end

        symbol = symbol or "swap_body"
    end

    if build == nil then
        return
    end

    if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
        print("Classic Main Menu Mod - Puppet Torso | "..
        "Character: "..tostring(self.character).." | Build: "..tostring(build).." | Symbol: "..tostring(symbol))
    end

    if self.allow_equipment_on_skin then
        self.animstate:ClearOverrideSymbol("swap_body_tall")
    end

    if skin ~= nil then
        self.animstate:OverrideItemSkinSymbol(target_symbol, GetBuildForItem(skin), symbol, 0, build)
    else
        self.animstate:OverrideSymbol(target_symbol, build, symbol)
    end
end

function SkinsPuppetClassic:SetHat(hat, skin)
    if (self.has_base and not self.allow_equipment_on_skin) or self.is_halloween_costume then
        return
    end

    if hat == nil or hat == "" then
        if self.allow_equipment_on_skin then
            self:ResetHat()
        end

        return
    end

    local build
    local symbol
    local opentop = false
    local walter_head_symbol

    if type(hat) == "string" then
        build  = hat
        symbol = "swap_hat"
    else
        build   = hat.build
        symbol  = hat.symbol
        opentop = hat.opentop == true or skin ~= nil and hat.opentop_skins ~= nil and hat.opentop_skins[skin] == true

        if hat.symbols ~= nil and #hat.symbols > 0 then
            symbol = hat.symbols[math.random(#hat.symbols)]
        end

        symbol = symbol or "swap_hat"
    end

    if build == nil then
        return
    end

    self.animstate:ClearOverrideSymbol("headbase_hat")

    if build == "hat_walter" then
        if self.character == "walter" then
            walter_head_symbol = "headbase_walter_hat"
        else
            symbol = "swap_hat_large"
        end
    end

    if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
        print("Classic Main Menu Mod - Puppet Hat | "..
        "Character: "..tostring(self.character).." | Build: "..tostring(build).." | Symbol: "..tostring(symbol))
    end

    if skin ~= nil then
        local skin_build = GetBuildForItem(skin)

        self.animstate:OverrideItemSkinSymbol("swap_hat", skin_build, symbol, 0, build)
    else
        self.animstate:OverrideSymbol("swap_hat", build, symbol)
    end

    if walter_head_symbol ~= nil then
        local character_skin_build = self.animstate:GetSkinBuild()

        if character_skin_build ~= nil and character_skin_build ~= "" then
            self.animstate:OverrideSkinSymbol("headbase_hat", character_skin_build, walter_head_symbol)
        else
            self.animstate:OverrideSymbol("headbase_hat", self.animstate:GetBuild(), walter_head_symbol)
        end
    end

    if opentop then
        self.animstate:Show("HAT")
        self.animstate:Hide("HAIR_HAT")
        self.animstate:Show("HAIR_NOHAT")
        self.animstate:Show("HAIR")

        self.animstate:Show("HEAD")
        self.animstate:Hide("HEAD_HAT")
        self.animstate:Hide("HEAD_HAT_NOHELM")
        self.animstate:Hide("HEAD_HAT_HELM")
    else
        self.animstate:Show("HAT")
        self.animstate:Show("HAIR_HAT")
        self.animstate:Hide("HAIR_NOHAT")
        self.animstate:Hide("HAIR")
        self.animstate:Hide("HEAD")
        self.animstate:Show("HEAD_HAT")
        self.animstate:Show("HEAD_HAT_NOHELM")
        self.animstate:Hide("HEAD_HAT_HELM")
    end
end

function SkinsPuppetClassic:DebugAnim(anim, source)
    self.last_debug_anim = anim

    if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
        print("Classic Main Menu Mod - Character: "..tostring(self.character)..
        " | Animation: "..tostring(anim).." | Source: "..tostring(source))
    end
end

function SkinsPuppetClassic:ForceAnim(anim, loop)
    if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
        print("Classic Main Menu Mod - Forcing animation: "..tostring(anim))
    end

    self:DoEmote(anim, loop == true, true)
end

local _DoEmote = SkinsPuppet.DoEmote
function SkinsPuppetClassic:DoEmote(emote, loop, force, do_push, ...)
    self.last_debug_anim = emote

    if self.item_equip and do_push then
        HideToolOverrideForIdle(self)
    end

    if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
        print("Classic Main Menu Mod - Character: "..tostring(self.character)..
        " | Animation: "..tostring(emote).." | Loop: "..tostring(loop).. " | Bank: "..tostring(self.currentanimbank))
    end

    return _DoEmote(self, emote, loop, force, do_push, ...)
end

local _RemoveEquipped = SkinsPuppet.RemoveEquipped
function SkinsPuppetClassic:RemoveEquipped()
    -- local tool_override = self.item_equip and self.tool_override
    local tool_override = self.tool_override

    _RemoveEquipped(self)

    if tool_override then
        self.pending_tool_override = tool_override
    end
end

function SkinsPuppetClassic:DoIdleEmote()
    if math.random() < 0.50 then -- Use custom emotes half of the time.
        local anim

        if self.character == "wes" then
            if TUNING.CMM_OPTIONS.REDUX_ANIMS and math.random() < 0.50 then
                anim = "mime"..tostring(math.random(1, 13))
            else
                anim = weighted_random_choice(anims)
            end
        else
            anim = weighted_random_choice(anims)
        end

        if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
            print("Classic Main Menu Mod - Selected: Custom Emote")
        end

        self:DoEmote(anim, false, true)
    else
        if TUNING.CMM_OPTIONS.MISC_SHOW_DEBUG then
            print("Classic Main Menu Mod - Selected: Idle Emote")
        end

        SkinsPuppet.DoIdleEmote(self)
    end
end

function SkinsPuppetClassic:StartAnimUpdate()
    self.anim_update_enabled = true
    self:StartUpdating()
end

function SkinsPuppetClassic:OnUpdate(dt)
    self:EmoteUpdate(dt)

    local tool_override = self.pending_tool_override
    if tool_override ~= nil and not self.animstate:IsCurrentAnimation("item_in") then
        ApplyToolOverride(self, tool_override)

        self.pending_tool_override = nil
    end
end

function SkinsPuppetClassic:OnGainFocus()
    local _base = self._base
    self._base = Button._base

    Button.OnGainFocus(self)
    self._base = _base

    if self.name ~= nil then
        self.name:Show()
    end
end

function SkinsPuppetClassic:OnLoseFocus()
    local _base = self._base
    self._base = Button._base

    Button.OnLoseFocus(self)
    self._base = _base

    if self.name ~= nil then
        self.name:Hide()
    end
end

function SkinsPuppetClassic:OnControl(control, down)
    local handled = Button.OnControl(self, control, down)

    if handled and not self.down then
        if self.custom_click_callback ~= nil then
            self.custom_click_callback(self)
        elseif self.netid ~= nil then
            TheNet:ViewNetProfile(self.netid)
        end

        if self.anim_update_enabled then
            self:StartUpdating()
        end
    end

    return handled
end

return SkinsPuppetClassic