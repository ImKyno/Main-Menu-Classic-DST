-- Edited CountdownBeta to fit our needs with some new flavors.
-- But always trying to maintain original aspects of it!
local UIAnim            = require("widgets/uianim")
local Widget            = require("widgets/widget")
local Text              = require("widgets/text")
local Image             = require("widgets/image")
local ImageButton       = require("widgets/imagebutton")
local TEMPLATES         = require("widgets/redux/templates")
local TEMPLATES_CLASSIC = require("widgets/templates")

-- Displays a countdown with image/animation and flavor text.
-- IMAGE: Klaus
-- TITLE: A New Reign Beta
-- SUBTITLE: Update in 1 week! / Now Playing
-- UPDATETITLE: Winter's Feast

local CountdownBetaClassic = Class(Widget, function(self, owner, config)
    Widget._ctor(self, "CountdownBetaClassic")

    config = config or {}

    self.owner = owner
    self.config = config
    self.timezone_offset = config.timezone_offset or 28800

    self:Build(config)
end)

function CountdownBetaClassic:Build(config)
    if config.bg ~= false then
        self.bg = self:AddChild(Image("images/frontend.xml", config.bg or "scribble_black.tex"))

        self.bg:SetPosition(config.bg_x or 0, config.bg_y or 2)
        self.bg:SetScale(config.bg_scale_x or 1.25, config.bg_scale_y or 1.1, 1)
        self.bg:SetClickable(false)
    end

    if config.image ~= nil then
        self.image = self:AddChild(Image(config.image.atlas, config.image.tex))

        self.image:SetPosition(config.image.x or 0, config.image.y or 100)
        self.image:SetScale(config.image.scale_x or 1, config.image.scale_y or 1, 1)
        self.image:SetClickable(false)
    end

    -- Now it supports animations too!
    if config.animation ~= nil then
        self.animation = self:AddChild(UIAnim())

        local animstate = self.animation:GetAnimState()

        animstate:SetBank(config.animation.bank)
        animstate:SetBuild(config.animation.build)
        animstate:PlayAnimation(config.animation.anim, config.animation.loop == true)

        self.animation:SetPosition(config.animation.x or 0, config.animation.y or 100)
        self.animation:SetScale(config.animation.scale_x or config.animation.scale or 1, config.animation.scale_y or config.animation.scale or 1)
        self.animation:SetClickable(false)
    end

    self.title = self:AddChild(Text(config.font or NUMBERFONT, config.title_size or 27))

    self.title:SetPosition(config.title_x or 0, config.title_y or 0)
    self.title:SetRegionSize(config.region_width or 280, config.title_region_height or 40)
    self.title:SetHAlign(ANCHOR_MIDDLE)
    self.title:SetClickable(false)
    self.title:SetString(config.title or STRINGS.UPDATENAME)

    self.subtitle = self:AddChild(Text(config.font or NUMBERFONT, config.subtitle_size or 23))

    self.subtitle:SetPosition(config.subtitle_x or 0, config.subtitle_y or -38)
    self.subtitle:SetRegionSize(config.region_width or 260, config.subtitle_region_height or 35)
    self.subtitle:SetHAlign(ANCHOR_MIDDLE)
    self.subtitle:SetClickable(false)
    self.subtitle:SetString(config.subtitle or STRINGS.UI.MAINSCREEN.UPDATERELEASED)

    self.updatetitle = self:AddChild(Text(config.font or NUMBERFONT, config.event_size or 27))

    self.updatetitle:SetPosition(config.event_x or 0, config.event_y or -68)
    self.updatetitle:SetRegionSize(config.region_width or 260, config.event_region_height or 35)
    self.updatetitle:SetHAlign(ANCHOR_MIDDLE)
    self.updatetitle:SetClickable(false)
    self.updatetitle:SetString(string.format('"%s"', config.event or ""))

    if config.date ~= nil then
        self:SetCountdownDate(config.date, config)
    elseif config.text ~= nil then
        self:SetText(config.text)
    end

    if config.button ~= nil then
        self.button = self:AddChild(TEMPLATES.StandardButton(function()
            if config.button.fn ~= nil then
                config.button.fn()
            elseif config.button.url ~= nil then
                VisitURL(config.button.url, false)
            end
        end, config.button.text or STRINGS.UI.MODSSCREEN.MODLINK_MOREINFO))

        self.button:SetScale(config.button.scale or 0.5)
        self.button:SetPosition(config.button.x or 0, config.button.y or -110)

        self.focus_forward = self.button
    end
end

function CountdownBetaClassic:SetCountdownDate(date, config)
    if type(date) ~= "table" then
        return
    end

    config = config or self.config

    local now = os.time(os.date("!*t", os.time()))
    local update_time = os.time(date) + self.timezone_offset
    local time_until = os.difftime(update_time, now)

    local days_until = math.floor(time_until / 86400)

    local text

    if days_until >= 2 then
        text = config.days_text or string.format(STRINGS.UI.MAINSCREEN.EVENT_UPDATEDAYS, days_until)
    elseif days_until >= 1 then
        text = config.day_text or STRINGS.UI.MAINSCREEN.EVENT_UPDATEDAY
    else
        text = config.imminent_text or STRINGS.UI.MAINSCREEN.EVENT_IMMINENT
    end

    self:SetText(text)

    if days_until <= 1 and config.imminent_image ~= nil then
        self:SetImage(config.imminent_image.atlas, config.imminent_image.tex)
    end
end

function CountdownBetaClassic:SetText(text)
    self.subtitle:SetString(text or "")
end

function CountdownBetaClassic:SetTitle(text)
    self.title:SetString(text or "")
end

function CountdownBetaClassic:SetSubtitle(text)
    self.subtitle:SetString(text or "")
end

function CountdownBetaClassic:SetUpdateTitle(text)
    self.updatetitle:SetString(text or "")
end

function CountdownBetaClassic:SetImage(atlas, tex)
    if self.image ~= nil then
        self.image:SetTexture(atlas, tex)
    end
end

function CountdownBetaClassic:SetAnimation(bank, build, anim, loop)
    if self.animation == nil then
        self.animation = self:AddChild(UIAnim())
        self.animation:SetPosition(0, 100)
        self.animation:SetClickable(false)
    end

    local animstate = self.animation:GetAnimState()

    animstate:SetBank(bank)
    animstate:SetBuild(build)
    animstate:PlayAnimation(anim, loop == true)
end

function CountdownBetaClassic:PushAnimation(anim, loop)
    if self.animation ~= nil then
        self.animation:GetAnimState():PushAnimation(anim, loop == true)
    end
end

function CountdownBetaClassic:SetAnimationPosition(x, y)
    if self.animation ~= nil then
        self.animation:SetPosition(x, y)
    end
end

function CountdownBetaClassic:SetAnimationScale(x, y)
    if self.animation ~= nil then
        self.animation:SetScale(x, y or x)
    end
end

return CountdownBetaClassic