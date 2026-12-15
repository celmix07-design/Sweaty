---@type table
local SettingsButtonWithStyle = {
    Rectangle = { Y = 0, Width = 431, Height = 38 },
    Text = { X = 8, Y = 5, Scale = 0.30 },
    LeftBadge = { Y = -2, Width = 40, Height = 40 },
    RightBadge = { X = 385, Y = -2, Width = 40, Height = 40 },
    RightText = { X = 420, Y = 4, Scale = 0.30 },
    SelectedSprite = { Dictionary = "commonmenu", Texture = "gradient_nav", Y = 0, Width = 431, Height = 38 },
}

---ButtonWithStyle
---@param Label string
---@param Description string
---@param Enabled boolean
---@param Callback function
---@param Submenu table
---@return nil
---@public

local SettingsCheckbox = {
    Dictionary = "commonmenu", Textures = {
        "shop_box_blankb", -- 1
        "shop_box_tickb", -- 2
        "shop_box_blank", -- 3
        "shop_box_tick", -- 4
        "shop_box_crossb", -- 5
        "shop_box_cross", -- 6
    },
    X = 392.5, Y = 3, Width = 29, Height = 29
}

local SettingsCheckboxLeft = {
    Dictionary = "commonmenu", Textures = {
        "shop_box_blankb", -- 1
        "shop_box_tickb", -- 2
        "shop_box_blank", -- 3
        "shop_box_tick", -- 4
        "shop_box_crossb", -- 5
        "shop_box_cross", -- 6
    },
    X = -96.5, Y = 3, Width = 29, Height = 29
}

function RageUIv1.ButtonWithStyle(Label, Description, Style, Enabled, Callback, Submenu)
    ---@type table
    local CurrentMenu = RageUIv1.CurrentMenu;

    if CurrentMenu ~= nil then
        if CurrentMenu() then

            ---@type number
            local Option = RageUIv1.Options + 1

            if CurrentMenu.Pagination.Minimum <= Option and CurrentMenu.Pagination.Maximum >= Option then

                ---@type boolean
                local Selected = CurrentMenu.Index == Option

                RageUIv1.ItemsSafeZone(CurrentMenu)

                local LeftBadgeOffset = ((Style.LeftBadge == RageUIv1.BadgeStyle.None or Style.LeftBadge == nil) and 0 or 27)
                local RightBadgeOffset = ((Style.RightBadge == RageUIv1.BadgeStyle.None or Style.RightBadge == nil) and 0 or 32)

                local Hovered = false;
                if Style.Color ~= nil then
                    if Style.Color.BackgroundColor ~= nil then
                        RenderRectangle(CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height, Style.Color.BackgroundColor[1],Style.Color.BackgroundColor[2],Style.Color.BackgroundColor[3])
                    end
                end

                ---@type boolean
                if CurrentMenu.EnableMouse == true then
                    Hovered = RageUIv1.ItemsMouseBounds(CurrentMenu, Selected, Option, SettingsButtonWithStyle);
                end

                if Selected then
                    if Style.Color == nil then
                        RenderSprite(SettingsButtonWithStyle.SelectedSprite.Dictionary, SettingsButtonWithStyle.SelectedSprite.Texture, CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height)
                    end

                    if Style.Color ~= nil and Style.Color.HightLightColor  ~= nil then
                        RenderRectangle(CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height, Style.Color.HightLightColor[1],Style.Color.HightLightColor[2],Style.Color.HightLightColor[3])
                    else
                        RenderSprite(SettingsButtonWithStyle.SelectedSprite.Dictionary, SettingsButtonWithStyle.SelectedSprite.Texture, CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height)
                    end
                end

                if type(Style) == 'table' then
                    if Style.LeftBadge ~= nil then
                        if Style.LeftBadge ~= RageUIv1.BadgeStyle.None and Style.LeftBadge ~= nil then
                            local LeftBadge = Style.LeftBadge(Selected)
                            RenderSprite(LeftBadge.BadgeDictionary or "commonmenu", LeftBadge.BadgeTexture or "", CurrentMenu.X + SettingsCheckboxLeft.X + CurrentMenu.WidthOffset + 50, CurrentMenu.Y + SettingsCheckboxLeft.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsCheckboxLeft.Width, SettingsCheckboxLeft.Height, 0, LeftBadge.BadgeColour and LeftBadge.BadgeColour.R or 255, LeftBadge.BadgeColour and LeftBadge.BadgeColour.G or 255, LeftBadge.BadgeColour and LeftBadge.BadgeColour.B or 255, LeftBadge.BadgeColour and LeftBadge.BadgeColour.A or 255)
                        end
                    end

                    if Style.RightBadge ~= nil then
                        if Style.RightBadge ~= RageUIv1.BadgeStyle.None then
                            local RightBadge = Style.RightBadge(Selected)
                            RenderSprite(RightBadge.BadgeDictionary or "commonmenu", RightBadge.BadgeTexture or "", CurrentMenu.X + SettingsCheckbox.X + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsCheckbox.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsCheckbox.Width, SettingsCheckbox.Height, 0, RightBadge.BadgeColour and RightBadge.BadgeColour.R or 255, RightBadge.BadgeColour and RightBadge.BadgeColour.G or 255, RightBadge.BadgeColour and RightBadge.BadgeColour.B or 255, RightBadge.BadgeColour and RightBadge.BadgeColour.A or 255)
                        end
                    end
                end

                if Enabled == true or Enabled == nil then
                    if Selected then
                        if Style.RightLabel ~= nil and Style.RightLabel ~= "" then
                            RenderText(Style.RightLabel, CurrentMenu.X + SettingsButtonWithStyle.RightText.X - RightBadgeOffset + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightText.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.RightText.Scale, 0, 0, 0, 255, 2)
                        end
                        RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 0, 0, 0, 255)
                    else
                        if Style.RightLabel ~= nil and Style.RightLabel ~= "" then
                            RenderText(Style.RightLabel, CurrentMenu.X + SettingsButtonWithStyle.RightText.X - RightBadgeOffset + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightText.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.RightText.Scale, 245, 245, 245, 255, 2)
                        end

                        RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 245, 245, 245, 255)
                    end
                else
                    RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 163, 159, 148, 255)
                end

                RageUIv1.ItemOffset = RageUIv1.ItemOffset + SettingsButtonWithStyle.Rectangle.Height

                RageUIv1.ItemsDescription(CurrentMenu, Description, Selected);

                if (Enabled) then
                    Callback(Hovered, Selected, ((CurrentMenu.Controls.Select.Active or (Hovered and CurrentMenu.Controls.Click.Active)) and Selected))
                end

                if Selected and (CurrentMenu.Controls.Select.Active or (Hovered and CurrentMenu.Controls.Click.Active)) then
                    local Audio = RageUIv1.Settings.Audio
                    RageUIv1.PlaySound(Audio[Audio.Use].Select.audioName, Audio[Audio.Use].Select.audioRef)
                    if Submenu ~= nil then
                        if Submenu() then
                            RageUIv1.NextMenu = Submenu
                        end
                    end
                end
            end

            RageUIv1.Options = RageUIv1.Options + 1
        end
    end
end

function RageUIv1.FakeButtonWithStyle(Description, Style, Enabled, Callback, Submenu)

    ---@type table
    local CurrentMenu = RageUIv1.CurrentMenu;

    if CurrentMenu ~= nil then
        if CurrentMenu() then
            
            ---@type number
            local Option = RageUIv1.Options + 1

            if CurrentMenu.Pagination.Minimum <= Option and CurrentMenu.Pagination.Maximum >= Option then

                ---@type boolean
                local Selected = CurrentMenu.Index == Option

                RageUIv1.ItemsSafeZone(CurrentMenu)

                local LeftBadgeOffset = ((Style.LeftBadge == RageUIv1.BadgeStyle.None or tonumber(Style.LeftBadge) == nil) and 0 or 27)
                local RightBadgeOffset = ((Style.RightBadge == RageUIv1.BadgeStyle.None or tonumber(Style.RightBadge) == nil) and 0 or 32)
               
                local Hovered = false;
                -- if Style.Color ~= nil then
                --     if Style.Color.BackgroundColor ~= nil then
                --         RenderRectangle(CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height, Style.Color.BackgroundColor[1],Style.Color.BackgroundColor[2],Style.Color.BackgroundColor[3]) 
                --     end
                -- end
                -- ---@type boolean
                -- if CurrentMenu.EnableMouse == true then
                --     Hovered = RageUIv1.ItemsMouseBounds(CurrentMenu, Selected, Option, SettingsButtonWithStyle);
                -- end
                -- if Selected then
                --     if Style.Color == nil then
                --         RenderSprite(SettingsButtonWithStyle.SelectedSprite.Dictionary, SettingsButtonWithStyle.SelectedSprite.Texture, CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height)
                --     end

                --     if Style.Color ~= nil and Style.Color.HightLightColor  ~= nil then
                --         RenderRectangle(CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height, Style.Color.HightLightColor[1],Style.Color.HightLightColor[2],Style.Color.HightLightColor[3]) 
                --     else
                --         RenderSprite(SettingsButtonWithStyle.SelectedSprite.Dictionary, SettingsButtonWithStyle.SelectedSprite.Texture, CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height)
                --     end
                -- end

                -- if type(Style) == 'table' then
                --     if Style.LeftBadge ~= nil then
                --         if Style.LeftBadge ~= RageUIv1.BadgeStyle.None and tonumber(Style.LeftBadge) ~= nil then
                --             RenderSprite(RageUIv1.GetBadgeDictionary(Style.LeftBadge, Selected), RageUIv1.GetBadgeTexture(Style.LeftBadge, Selected), CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.LeftBadge.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.LeftBadge.Width, SettingsButtonWithStyle.LeftBadge.Height, RageUIv1.GetBadgeColour(Style.LeftBadge, Selected))
                --         end
                --     end
                --     if Style.RightBadge ~= nil then
                --         if Style.RightBadge ~= RageUIv1.BadgeStyle.None and tonumber(Style.RightBadge) ~= nil then
                --             RenderSprite(RageUIv1.GetBadgeDictionary(Style.RightBadge, Selected), RageUIv1.GetBadgeTexture(Style.RightBadge, Selected), CurrentMenu.X + SettingsButtonWithStyle.RightBadge.X + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightBadge.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.RightBadge.Width, SettingsButtonWithStyle.RightBadge.Height, 0, RageUIv1.GetBadgeColour(Style.RightBadge, Selected))
                --         end
                --     end
                -- end

                -- if Enabled == true or Enabled == nil then
                --     if Selected then
                --         if Style.RightLabel ~= nil and Style.RightLabel ~= "" then
                --             RenderText(Style.RightLabel, CurrentMenu.X + SettingsButtonWithStyle.RightText.X - RightBadgeOffset + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightText.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.RightText.Scale, 0, 0, 0, 255, 2)
                --         end
                --         RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 0, 0, 0, 255)
                --     else
                --         if Style.RightLabel ~= nil and Style.RightLabel ~= "" then
                --             RenderText(Style.RightLabel, CurrentMenu.X + SettingsButtonWithStyle.RightText.X - RightBadgeOffset + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightText.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.RightText.Scale, 245, 245, 245, 255, 2)
                --         end

                --         RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 245, 245, 245, 255)
                --     end
                -- else
                --     RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 163, 159, 148, 255)
                -- end

                RageUIv1.ItemOffset = RageUIv1.ItemOffset + 0

                RageUIv1.ItemsFakeDescription(CurrentMenu, Description, Selected);

                if (Enabled) then
                    Callback(Hovered, Selected, ((CurrentMenu.Controls.Select.Active or (Hovered and CurrentMenu.Controls.Click.Active)) and Selected))
                end

                if Selected and (CurrentMenu.Controls.Select.Active or (Hovered and CurrentMenu.Controls.Click.Active)) then
                    local Audio = RageUIv1.Settings.Audio
                    RageUIv1.PlaySound(Audio[Audio.Use].Select.audioName, Audio[Audio.Use].Select.audioRef)
                    if Submenu ~= nil then
                        if Submenu() then
                            RageUIv1.NextMenu = Submenu
                        end
                    end
                end
            end
            RageUIv1.Options = RageUIv1.Options + 1

        end
    end
end

function RageUIv1.CenterButtonWithStyle(Label, Description, Style, Enabled, Callback, Submenu)

    ---@type table
    local CurrentMenu = RageUIv1.CurrentMenu;

    if CurrentMenu ~= nil then
        if CurrentMenu() then

            ---@type number
            local Option = RageUIv1.Options + 1

            if CurrentMenu.Pagination.Minimum <= Option and CurrentMenu.Pagination.Maximum >= Option then

                ---@type boolean
                local Selected = CurrentMenu.Index == Option

                RageUIv1.ItemsSafeZone(CurrentMenu)

                local LeftBadgeOffset = ((Style.LeftBadge == RageUIv1.BadgeStyle.None or Style.LeftBadge == nil) and 0 or 27)
                local RightBadgeOffset = ((Style.RightBadge == RageUIv1.BadgeStyle.None or Style.RightBadge == nil) and 0 or 32)

                local Hovered = false;
                if Style.Color ~= nil then
                    if Style.Color.BackgroundColor ~= nil then
                        RenderRectangle(CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height, Style.Color.BackgroundColor[1],Style.Color.BackgroundColor[2],Style.Color.BackgroundColor[3])
                    end
                end
                ---@type boolean
                if CurrentMenu.EnableMouse == true then
                    Hovered = RageUIv1.ItemsMouseBounds(CurrentMenu, Selected, Option, SettingsButtonWithStyle);
                end
                if Selected then
                    if Style.Color == nil then
                        RenderSprite(SettingsButtonWithStyle.SelectedSprite.Dictionary, SettingsButtonWithStyle.SelectedSprite.Texture, CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height)
                    end

                    if Style.Color ~= nil and Style.Color.HightLightColor  ~= nil then
                        RenderRectangle(CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height, Style.Color.HightLightColor[1],Style.Color.HightLightColor[2],Style.Color.HightLightColor[3])
                    else
                        RenderSprite(SettingsButtonWithStyle.SelectedSprite.Dictionary, SettingsButtonWithStyle.SelectedSprite.Texture, CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.SelectedSprite.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.SelectedSprite.Width + CurrentMenu.WidthOffset, SettingsButtonWithStyle.SelectedSprite.Height)
                    end
                end

                if type(Style) == 'table' then
                    if Style.LeftBadge ~= nil then
                        if Style.LeftBadge ~= RageUIv1.BadgeStyle.None and Style.LeftBadge ~= nil then
                            local LeftBadge = Style.LeftBadge(Selected)
                            RenderSprite(LeftBadge.BadgeDictionary or "commonmenu", LeftBadge.BadgeTexture or "", CurrentMenu.X, CurrentMenu.Y + SettingsButtonWithStyle.LeftBadge.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.LeftBadge.Width, SettingsButtonWithStyle.LeftBadge.Height, 0, LeftBadge.BadgeColour and LeftBadge.BadgeColour.R or 255, LeftBadge.BadgeColour and LeftBadge.BadgeColour.G or 255, LeftBadge.BadgeColour and LeftBadge.BadgeColour.B or 255, LeftBadge.BadgeColour and LeftBadge.BadgeColour.A or 255)
                        end
                    end

                    if Style.RightBadge ~= nil then
                        if Style.RightBadge ~= RageUIv1.BadgeStyle.None and Style.RightBadge ~= nil then
                            local RightBadge = Style.RightBadge(Selected)
                            RenderSprite(RightBadge.BadgeDictionary or "commonmenu", RightBadge.BadgeTexture or "", CurrentMenu.X + SettingsButtonWithStyle.RightBadge.X + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightBadge.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsButtonWithStyle.RightBadge.Width, SettingsButtonWithStyle.RightBadge.Height, 0, RightBadge.BadgeColour and RightBadge.BadgeColour.R or 255, RightBadge.BadgeColour and RightBadge.BadgeColour.G or 255, RightBadge.BadgeColour and RightBadge.BadgeColour.B or 255, RightBadge.BadgeColour and RightBadge.BadgeColour.A or 255)
                        end
                    end
                end

                if Enabled == true or Enabled == nil then
                    if Selected then
                        if Style.RightLabel ~= nil and Style.RightLabel ~= "" then
                            RenderText(Style.RightLabel, CurrentMenu.X + SettingsButtonWithStyle.RightText.X - RightBadgeOffset + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightText.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.RightText.Scale, 0, 0, 0, 255, 2)
                        end
                        RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset+225.0, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 0, 0, 0, 255,1)
                    else
                        if Style.RightLabel ~= nil and Style.RightLabel ~= "" then
                            RenderText(Style.RightLabel, CurrentMenu.X + SettingsButtonWithStyle.RightText.X - RightBadgeOffset + CurrentMenu.WidthOffset, CurrentMenu.Y + SettingsButtonWithStyle.RightText.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.RightText.Scale, 245, 245, 245, 255, 2)
                        end

                        RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset+225.0, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 245, 245, 245, 255,1)
                    end
                else
                    RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + LeftBadgeOffset, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 163, 159, 148, 255)
                end

                RageUIv1.ItemOffset = RageUIv1.ItemOffset + SettingsButtonWithStyle.Rectangle.Height

                RageUIv1.ItemsDescription(CurrentMenu, Description, Selected);

                if (Enabled) then
                    Callback(Hovered, Selected, ((CurrentMenu.Controls.Select.Active or (Hovered and CurrentMenu.Controls.Click.Active)) and Selected))
                end

                if Selected and (CurrentMenu.Controls.Select.Active or (Hovered and CurrentMenu.Controls.Click.Active)) then
                    local Audio = RageUIv1.Settings.Audio
                    RageUIv1.PlaySound(Audio[Audio.Use].Select.audioName, Audio[Audio.Use].Select.audioRef)
                    if Submenu ~= nil then
                        if Submenu() then
                            RageUIv1.NextMenu = Submenu
                        end
                    end
                end
            end
            RageUIv1.Options = RageUIv1.Options + 1

        end
    end
end

function RageUIv1.Separator(Label)
    local CurrentMenu = RageUIv1.CurrentMenu
    if CurrentMenu ~= nil then
        if CurrentMenu() then
            local Option = RageUIv1.Options + 1
            if CurrentMenu.Pagination.Minimum <= Option and CurrentMenu.Pagination.Maximum >= Option then
                if (Label ~= nil) then
                    RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + 225.0, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 245, 245, 245, 255,1)
                end
                RageUIv1.ItemOffset = RageUIv1.ItemOffset + SettingsButtonWithStyle.Rectangle.Height
                if (CurrentMenu.Index == Option) then
                    if (RageUIv1.LastControl) then
                        CurrentMenu.Index = Option - 1
                        if (CurrentMenu.Index < 1) then
                            CurrentMenu.Index = RageUIv1.CurrentMenu.Options
                        end
                    else
                        CurrentMenu.Index = Option + 1
                    end
                end
            end
            RageUIv1.Options = RageUIv1.Options + 1
        end
    end
end

local SettingsProgress = {
    Background = {
        X = 175.0,
        Y = 30,
        Width = 60,
        Height = 4,

        RGBA = {
            R = 240,
            G = 240,
            B = 240,
            A = 100,
        },
    },
    Bar = {
        X = 175.0,
        Y = 30,
        Width = 60,
        Height = 4,

        RGBA = {
            R = 135,
            G = 105,
            B = 247,
            A = 240,
        },
    },
    Height = 60
}

function RageUIv1.ProgressSeparator(Label, Progress)
    local CurrentMenu = RageUIv1.CurrentMenu
    if CurrentMenu ~= nil then
        if CurrentMenu() then
            local Items = {}
            for i = 1, Progress.ProgressMax do
                table.insert(Items, i)
            end

            local Option = RageUIv1.Options + 1
            if CurrentMenu.Pagination.Minimum <= Option and CurrentMenu.Pagination.Maximum >= Option then
                if (Label ~= nil) then
                    RenderText(Label, CurrentMenu.X + SettingsButtonWithStyle.Text.X + 225.0, CurrentMenu.Y + SettingsButtonWithStyle.Text.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, 0, SettingsButtonWithStyle.Text.Scale, 245, 245, 245, 255,1)
                
                    RenderRectangle(CurrentMenu.X + SettingsProgress.Background.X, CurrentMenu.Y + SettingsProgress.Background.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, SettingsProgress.Background.Width + CurrentMenu.WidthOffset, SettingsProgress.Background.Height, SettingsProgress.Background.RGBA.R, SettingsProgress.Background.RGBA.G, SettingsProgress.Background.RGBA.B, SettingsProgress.Background.RGBA.A)
                    RenderRectangle(CurrentMenu.X + SettingsProgress.Bar.X, CurrentMenu.Y + SettingsProgress.Bar.Y + CurrentMenu.SubtitleHeight + RageUIv1.ItemOffset, ((Progress.ProgressStart / #Items) * (SettingsProgress.Bar.Width + CurrentMenu.WidthOffset)), SettingsProgress.Bar.Height, SettingsProgress.Bar.RGBA.R, SettingsProgress.Bar.RGBA.G, SettingsProgress.Bar.RGBA.B, SettingsProgress.Bar.RGBA.A)
                end
                RageUIv1.ItemOffset = RageUIv1.ItemOffset + SettingsButtonWithStyle.Rectangle.Height
                if (CurrentMenu.Index == Option) then
                    if (RageUIv1.LastControl) then
                        CurrentMenu.Index = Option - 1
                        if (CurrentMenu.Index < 1) then
                            CurrentMenu.Index = RageUIv1.CurrentMenu.Options
                        end
                    else
                        CurrentMenu.Index = Option + 1
                    end
                end
            end
            RageUIv1.Options = RageUIv1.Options + 1
        end
    end
end