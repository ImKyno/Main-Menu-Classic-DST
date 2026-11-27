-- Edited SkinsAndEquipmentPuppet to fit our needs with some new flavors.
-- But always trying to maintain original aspects of it!
local Text        = require("widgets/text")
local Button      = require("widgets/button")
local SkinsPuppet = require("widgets/skinspuppet")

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
    for _, prefab in ipairs(DST_CHARACTERLIST) do
        if prefab == character then
            return true
        end
    end

    return false
end

local SkinsPuppetClassic = Class(SkinsPuppet, function(self, character, colour, scale)
    SkinsPuppet._ctor(self)

    if VerifyCharacter(character) then
        self.character = character
    else
        self.character = DST_CHARACTERLIST[math.random(#DST_CHARACTERLIST)]
    end

    self:SetCharacter(self.character)
    self:SetClickable(false)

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
    if player_data then
        local prefab_ok = VerifyCharacter(player_data.prefab)

        self.character = prefab_ok and player_data.prefab or self.character

        local base = prefab_ok and player_data.base_skin or nil

        local clothing =
        {
            body = player_data.body_skin,
            hand = player_data.hand_skin,
            legs = player_data.legs_skin,
            feet = player_data.feet_skin,
        }

        self.has_body = clothing.body ~= ""
        self.has_base = base ~= nil

        self:SetSkins(self.character, base, clothing, true)

        self.name:SetTruncatedString(player_data.name, 200, 25, true)
    end
end

function SkinsPuppetClassic:SetTool(tool)
    if tool == "swap_staffs" then
        self.animstate:OverrideSymbol("swap_object", tool, "swap_redstaff")
    else
        self.animstate:OverrideSymbol("swap_object", tool, tool)
    end

    self.animstate:Show("ARM_carry")
    self.animstate:Hide("ARM_normal")
end

function SkinsPuppetClassic:SetTorso(torso)
    if torso ~= "" and not self.has_body then
        if torso == "torso_amulets" then
            local symbol = math.random() <= 0.5 and "purpleamulet" or "blueamulet"

            self.animstate:OverrideSymbol("swap_body", torso, symbol)
        else
            self.animstate:OverrideSymbol("swap_body", torso, "swap_body")
        end
    end
end

function SkinsPuppetClassic:SetHat(hat)
    if hat ~= "" and not self.has_base then
        self.animstate:OverrideSymbol("swap_hat", hat, "swap_hat")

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

    print("Classic Main Menu Mod - Character: "..tostring(self.character)..
    " | Animation: "..tostring(anim).." | Source: "..tostring(source))
end

function SkinsPuppetClassic:ForceAnim(anim, loop)
    print("Classic Main Menu Mod - Forcing animation: "..tostring(anim))

    self:DoEmote(anim, loop == true, true)
end

local _DoEmote = SkinsPuppet.DoEmote
function SkinsPuppetClassic:DoEmote(emote, loop, force, do_push, ...)
    self.last_debug_anim = emote

    print("Classic Main Menu Mod - Character: "..tostring(self.character)..
    " | Animation: "..tostring(emote).." | Loop: "..tostring(loop).. " | Bank: "..tostring(self.currentanimbank))

    return _DoEmote(self, emote, loop, force, do_push, ...)
end

function SkinsPuppetClassic:DoIdleEmote()
    if math.random() < 0.50 then -- Use custom emotes half of the time.
        local anim = weighted_random_choice(anims)

        print("Classic Main Menu Mod - Selected: Custom Emote")

        self:DoEmote(anim, false, true)
    else
        print("Classic Main Menu Mod - Selected: Idle Emote")

        SkinsPuppet.DoIdleEmote(self)
    end
end

function SkinsPuppetClassic:StartAnimUpdate()
    self:StartUpdating()
end

function SkinsPuppetClassic:OnUpdate(dt)
    self:EmoteUpdate(dt)
end

function SkinsPuppetClassic:OnGainFocus()
    local _base = self._base

    self._base = Button._base

    Button.OnGainFocus(self)
    self._base = _base

    if self.enable_idle_emotes and self.animstate:IsCurrentAnimation("idle_loop") then
        self:_ResetIdleEmoteTimer()
        self:DoIdleEmote()
    end
end

return SkinsPuppetClassic