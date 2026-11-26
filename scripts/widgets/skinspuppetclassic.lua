-- Edited SkinsAndEquipmentPuppet to fit our needs with some new flavors.
-- But always trying to maintain original aspects of it!
local Widget      = require("widgets/widget")
local Text        = require("widgets/text")
local SkinsPuppet = require("widgets/skinspuppet")

local anims =
{
	scratch    = 0.50,
	hungry     = 0.30,
	eat        = 0.10,
	eatquick   = 0.20,
	wave1      = 0.10,
	wave2      = 0.10,
	wave3      = 0.30,
	happycheer = 0.10,
	sad        = 0.20,
	angry      = 0.10,
	annoyed    = 0.20,
	facepalm   = 0.20,
}

local function VerifyCharacter(character)
    local characterAllowed = false

    for k,v in pairs(DST_CHARACTERLIST) do
        if v == character then
            characterAllowed = true
        end
    end

    return characterAllowed
end

local SkinsPuppetClassic = Class(SkinsPuppet, function(self, character, colour, scale)
	SkinsPuppet._ctor(self)

	if VerifyCharacter(character) then
		self.character = character
		self:SetCharacter(character)
	else
		newCharacter = DST_CHARACTERLIST[math.random(1, #DST_CHARACTERLIST)]

		self.character = newCharacter
		self:SetCharacter(newCharacter)
	end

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
        -- If we got a mod character or something, default to the previously chosen random character.
        local prefabOk = VerifyCharacter(player_data.prefab)

        self.character = prefabOk and player_data.prefab or self.character

        local base = (prefabOk) and player_data.base_skin or nil

    	local clothing = {}

    	clothing["body"] = player_data.body_skin
    	clothing["hand"] = player_data.hand_skin
    	clothing["legs"] = player_data.legs_skin
    	clothing["feet"] = player_data.feet_skin

		-- Track if there was a body or base so that we can determine later if we want to show the torso item or hat item.
		self.has_body = clothing["body"] ~= ""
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

-- Only put a torso item on when the player didn't have anything in the body slot, show off their cool gear!
function SkinsPuppetClassic:SetTorso(torso)
	if torso ~= "" and not self.has_body then
    	if torso == "torso_amulets" then
    		if math.random() <= 0.50 then
    			self.animstate:OverrideSymbol("swap_body", torso, "purpleamulet")
    		else
    			self.animstate:OverrideSymbol("swap_body", torso, "blueamulet")
    		end
    	else
   			self.animstate:OverrideSymbol("swap_body", torso, "swap_body")
    	end
    end
end

-- Only wear a hat when they don't have a base skin, show off their cool gear!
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

function SkinsPuppetClassic:StartAnimUpdate()
	self.animstate:PlayAnimation("idle", true)
    self.animstate:SetTime(math.random()*1.5)

    self:StartUpdating()
end

-- This uses a different anim selection process than SkinsPuppet does.
function SkinsPuppetClassic:OnUpdate(dt)
	self.timetonewanim = self.timetonewanim and self.timetonewanim - dt or 5 + math.random() * 5

	if self.timetonewanim < 0 then
		self.animstate:PushAnimation(weighted_random_choice(anims))
		self.animstate:PushAnimation("idle", true)
		self.timetonewanim = 10 + math.random() * 15
	end
end

function SkinsPuppetClassic:OnGainFocus()
	self.name:Show()
	self.timetonewanim = -1
end

function SkinsPuppetClassic:OnLoseFocus()
	self.name:Hide()
end

return SkinsPuppetClassic