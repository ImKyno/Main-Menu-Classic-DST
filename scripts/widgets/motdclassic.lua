local Widget            = require("widgets/widget")
local Image             = require("widgets/image")
local ImageButton       = require("widgets/imagebutton")
local TEMPLATES_CLASSIC = require("widgets/templates")

local MOTDClassic = Class(Widget, function(self, owner, config)
    Widget._ctor(self, "MOTDClassic")

    config = config or {}

    self.owner = owner
    self.config = config

    self.motdbg = self:AddChild(TEMPLATES_CLASSIC.CurlyWindow(0, 153, .56, 1, 67, -42))
    self.motdbg:SetPosition(-8, -30)

    self.motdbg.fill = self:AddChild(Image("images/fepanel_fills.xml", "panel_fill_tiny.tex"))
    self.motdbg.fill:SetScale(-.405, -.7)
    self.motdbg.fill:SetPosition(-3, -18)

    self.motdimage = self:AddChild(Image(config.image_atlas or "images/cmm_motdclassic.xml", config.image_tex))

    self.motdimage:SetPosition(config.image_x or -4, config.image_y or -18)
    self.motdimage:SetScale(config.image_scale_x or .98, config.image_scale_y or .98)
    self.motdimage:SetClickable(false)

    self.button = self:AddChild(ImageButton("images/frontend.xml", "button_long.tex", "button_long_highlight.tex", "button_long_down.tex"))

    self.button:SetPosition(config.button_x or 0, config.button_y or -160)
    self.button:SetScale(config.button_scale_x or .5, config.button_scale_y or .5)
    self.button:SetText(config.button_text or STRINGS.UI.MAINSCREEN.MOTDBUTTON)
    self.button:SetTextSize(config.button_text_size or 60)

    self.button.text:SetPosition(config.button_text_x or 0, config.button_text_y or 10)

    self.button:SetOnClick(function()
        if config.button_fn ~= nil then
            config.button_fn()
        elseif config.button_url ~= nil then
            VisitURL(config.button_url, false)
        end
    end)

    local gainfocusfn_img = self.motdimage.OnGainFocus
    local losefocusfn_img = self.motdimage.OnLoseFocus

    self.motdimage.OnGainFocus = function()
        gainfocusfn_img(self.motdimage)

        self.button.image:SetTexture(self.button.atlas, self.button.image_focus)
    end

    self.motdimage.OnLoseFocus = function()
        losefocusfn_img(self.motdimage)

        if not self.button.focus then
            self.button.image:SetTexture(self.button.atlas, self.button.image_normal)
        end
    end

    self.button.OnGainFocus = function()
        self.button._base.OnGainFocus(self.button)
        self.button.image:SetTexture(self.button.atlas, self.button.image_focus)
    end

    self.button.OnLoseFocus = function()
        self.button._base.OnLoseFocus(self.button)

        if not self.motdimage.focus then
            self.button.image:SetTexture(self.button.atlas, self.button.image_normal)
        end
    end

    self.focus_forward = self.button
end)

function MOTDClassic:SetTitle(text)
    self.motdtitle:SetString(text or "")
end

function MOTDClassic:SetImage(atlas, tex)
    self.motdimage:SetTextures(atlas, tex, tex, tex)
end

function MOTDClassic:SetButtonText(text)
    self.button:SetText(text or "")
end

function MOTDClassic:SetButtonOnClick(fn)
    self.button:SetOnClick(fn)
end

return MOTDClassic