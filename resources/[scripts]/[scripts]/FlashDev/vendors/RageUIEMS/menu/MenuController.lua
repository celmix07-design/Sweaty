---@type table
RageUIEMS.LastControl = false

---IsMouseInBounds
---@param X number
---@param Y number
---@param Width number
---@param Height number
---@return number
---@public
function RageUIEMS.IsMouseInBounds(X, Y, Width, Height)
    local MX, MY = math.round(GetControlNormal(0, 239) * 1920) / 1920, math.round(GetControlNormal(0, 240) * 1080) / 1080
    X, Y = X / 1920, Y / 1080
    Width, Height = Width / 1920, Height / 1080
    return (MX >= X and MX <= X + Width) and (MY > Y and MY < Y + Height)
end

---GetSafeZoneBounds
---@return table
---@public
function RageUIEMS.GetSafeZoneBounds()
    local SafeSize = GetSafeZoneSize()
    SafeSize = math.round(SafeSize, 2)
    SafeSize = (SafeSize * 100) - 90
    SafeSize = 10 - SafeSize

    local W, H = 1920, 1080

    return { X = math.round(SafeSize * ((W / H) * 5.4)), Y = math.round(SafeSize * 5.4) }
end
---GoUp
---@param Options number
---@return nil
---@public
function RageUIEMS.GoUp(Options)
    if RageUIEMS.CurrentMenu ~= nil then
        Options = RageUIEMS.CurrentMenu.Options
        if RageUIEMS.CurrentMenu() then
            if (Options ~= 0) then
                if Options > RageUIEMS.CurrentMenu.Pagination.Total then
                    if RageUIEMS.CurrentMenu.Index <= RageUIEMS.CurrentMenu.Pagination.Minimum then
                        if RageUIEMS.CurrentMenu.Index == 1 then
                            RageUIEMS.CurrentMenu.Pagination.Minimum = Options - (RageUIEMS.CurrentMenu.Pagination.Total - 1)
                            RageUIEMS.CurrentMenu.Pagination.Maximum = Options
                            RageUIEMS.CurrentMenu.Index = Options
                        else
                            RageUIEMS.CurrentMenu.Pagination.Minimum = (RageUIEMS.CurrentMenu.Pagination.Minimum - 1)
                            RageUIEMS.CurrentMenu.Pagination.Maximum = (RageUIEMS.CurrentMenu.Pagination.Maximum - 1)
                            RageUIEMS.CurrentMenu.Index = RageUIEMS.CurrentMenu.Index - 1
                        end
                    else
                        RageUIEMS.CurrentMenu.Index = RageUIEMS.CurrentMenu.Index - 1
                    end
                else
                    if RageUIEMS.CurrentMenu.Index == 1 then
                        RageUIEMS.CurrentMenu.Pagination.Minimum = Options - (RageUIEMS.CurrentMenu.Pagination.Total - 1)
                        RageUIEMS.CurrentMenu.Pagination.Maximum = Options
                        RageUIEMS.CurrentMenu.Index = Options
                    else
                        RageUIEMS.CurrentMenu.Index = RageUIEMS.CurrentMenu.Index - 1
                    end
                end

                local Audio = RageUIEMS.Settings.Audio
                RageUIEMS.PlaySound(Audio[Audio.Use].UpDown.audioName, Audio[Audio.Use].UpDown.audioRef)
                RageUIEMS.LastControl = true
            else
                local Audio = RageUIEMS.Settings.Audio
                RageUIEMS.PlaySound(Audio[Audio.Use].Error.audioName, Audio[Audio.Use].Error.audioRef)
            end
        end
    end
end

---GoDown
---@param Options number
---@return nil
---@public
function RageUIEMS.GoDown(Options)
    if RageUIEMS.CurrentMenu ~= nil then
        Options = RageUIEMS.CurrentMenu.Options
        if RageUIEMS.CurrentMenu() then
            if (Options ~= 0) then
                if Options > RageUIEMS.CurrentMenu.Pagination.Total then
                    if RageUIEMS.CurrentMenu.Index >= RageUIEMS.CurrentMenu.Pagination.Maximum then
                        if RageUIEMS.CurrentMenu.Index == Options then
                            RageUIEMS.CurrentMenu.Pagination.Minimum = 1
                            RageUIEMS.CurrentMenu.Pagination.Maximum = RageUIEMS.CurrentMenu.Pagination.Total
                            RageUIEMS.CurrentMenu.Index = 1
                        else
                            RageUIEMS.CurrentMenu.Pagination.Maximum = (RageUIEMS.CurrentMenu.Pagination.Maximum + 1)
                            RageUIEMS.CurrentMenu.Pagination.Minimum = RageUIEMS.CurrentMenu.Pagination.Maximum - (RageUIEMS.CurrentMenu.Pagination.Total - 1)
                            RageUIEMS.CurrentMenu.Index = RageUIEMS.CurrentMenu.Index + 1
                        end
                    else
                        RageUIEMS.CurrentMenu.Index = RageUIEMS.CurrentMenu.Index + 1
                    end
                else
                    if RageUIEMS.CurrentMenu.Index == Options then
                        RageUIEMS.CurrentMenu.Pagination.Minimum = 1
                        RageUIEMS.CurrentMenu.Pagination.Maximum = RageUIEMS.CurrentMenu.Pagination.Total
                        RageUIEMS.CurrentMenu.Index = 1
                    else
                        RageUIEMS.CurrentMenu.Index = RageUIEMS.CurrentMenu.Index + 1
                    end
                end
                local Audio = RageUIEMS.Settings.Audio
                RageUIEMS.PlaySound(Audio[Audio.Use].UpDown.audioName, Audio[Audio.Use].UpDown.audioRef)
                RageUIEMS.LastControl = false
            else
                local Audio = RageUIEMS.Settings.Audio
                RageUIEMS.PlaySound(Audio[Audio.Use].Error.audioName, Audio[Audio.Use].Error.audioRef)
            end
        end
    end
end

function RageUIEMS.GoLeft(Controls)
    if Controls.Left.Enabled then
        for Index = 1, #Controls.Left.Keys do
            if not Controls.Left.Pressed then
                if IsDisabledControlJustPressed(Controls.Left.Keys[Index][1], Controls.Left.Keys[Index][2]) then
                    Controls.Left.Pressed = true

                    Citizen.CreateThread(function()
                        Controls.Left.Active = true

                        Citizen.Wait(0.01)

                        Controls.Left.Active = false

                        Citizen.Wait(174.99)

                        while Controls.Left.Enabled and IsDisabledControlPressed(Controls.Left.Keys[Index][1], Controls.Left.Keys[Index][2]) do
                            Controls.Left.Active = true

                            Citizen.Wait(0.01)

                            Controls.Left.Active = false

                            Citizen.Wait(124.99)
                        end

                        Controls.Left.Pressed = false
                        Wait(10)
                    end)

                    break
                end
            end
        end
    end
end

function RageUIEMS.GoRight(Controls)
    if Controls.Right.Enabled then
        for Index = 1, #Controls.Right.Keys do
            if not Controls.Right.Pressed then
                if IsDisabledControlJustPressed(Controls.Right.Keys[Index][1], Controls.Right.Keys[Index][2]) then
                    Controls.Right.Pressed = true

                    Citizen.CreateThread(function()
                        Controls.Right.Active = true

                        Citizen.Wait(0.01)

                        Controls.Right.Active = false

                        Citizen.Wait(174.99)

                        while Controls.Right.Enabled and IsDisabledControlPressed(Controls.Right.Keys[Index][1], Controls.Right.Keys[Index][2]) do
                            Controls.Right.Active = true

                            Citizen.Wait(4)

                            Controls.Right.Active = false

                            Citizen.Wait(124.99)
                        end

                        Controls.Right.Pressed = false
                        Wait(10)
                    end)

                    break
                end
            end
        end
    end
end

function RageUIEMS.GoSliderLeft(Controls)
    if Controls.SliderLeft.Enabled then
        for Index = 1, #Controls.SliderLeft.Keys do
            if not Controls.SliderLeft.Pressed then
                if IsDisabledControlJustPressed(Controls.SliderLeft.Keys[Index][1], Controls.SliderLeft.Keys[Index][2]) then
                    Controls.SliderLeft.Pressed = true
                    Citizen.CreateThread(function()
                        Controls.SliderLeft.Active = true
                        Citizen.Wait(4)
                        Controls.SliderLeft.Active = false
                        while Controls.SliderLeft.Enabled and IsDisabledControlPressed(Controls.SliderLeft.Keys[Index][1], Controls.SliderLeft.Keys[Index][2]) do
                            Controls.SliderLeft.Active = true
                            Citizen.Wait(4)
                            Controls.SliderLeft.Active = false
                        end
                        Controls.SliderLeft.Pressed = false
                    end)
                    break
                end
            end
        end
    end
end

function RageUIEMS.GoSliderRight(Controls)
    if Controls.SliderRight.Enabled then
        for Index = 1, #Controls.SliderRight.Keys do
            if not Controls.SliderRight.Pressed then
                if IsDisabledControlJustPressed(Controls.SliderRight.Keys[Index][1], Controls.SliderRight.Keys[Index][2]) then
                    Controls.SliderRight.Pressed = true
                    Citizen.CreateThread(function()
                        Controls.SliderRight.Active = true
                        Citizen.Wait(4)
                        Controls.SliderRight.Active = false
                        while Controls.SliderRight.Enabled and IsDisabledControlPressed(Controls.SliderRight.Keys[Index][1], Controls.SliderRight.Keys[Index][2]) do
                            Controls.SliderRight.Active = true
                            Citizen.Wait(4)
                            Controls.SliderRight.Active = false
                        end
                        Controls.SliderRight.Pressed = false
                    end)
                    break
                end
            end
        end
    end
end

---Controls
---@return nil
---@public
function RageUIEMS.Controls()
    if RageUIEMS.CurrentMenu ~= nil then
        if RageUIEMS.CurrentMenu() then
            if RageUIEMS.CurrentMenu.Open then

                local Controls = RageUIEMS.CurrentMenu.Controls;
                ---@type number
                local Options = RageUIEMS.CurrentMenu.Options
                RageUIEMS.Options = RageUIEMS.CurrentMenu.Options
                if RageUIEMS.CurrentMenu.EnableMouse then
                    DisableAllControlActions(2)
                end

                if not IsInputDisabled(2) then
                    for Index = 1, #Controls.Enabled.Controller do
                        EnableControlAction(Controls.Enabled.Controller[Index][1], Controls.Enabled.Controller[Index][2], true)
                    end
                else
                    for Index = 1, #Controls.Enabled.Keyboard do
                        EnableControlAction(Controls.Enabled.Keyboard[Index][1], Controls.Enabled.Keyboard[Index][2], true)
                    end
                end

                if Controls.Up.Enabled then
                    for Index = 1, #Controls.Up.Keys do
                        if not Controls.Up.Pressed then
                            if IsDisabledControlJustPressed(Controls.Up.Keys[Index][1], Controls.Up.Keys[Index][2]) then
                                Controls.Up.Pressed = true

                                Citizen.CreateThread(function()
                                    RageUIEMS.GoUp(Options)

                                    Citizen.Wait(175)

                                    while Controls.Up.Enabled and IsDisabledControlPressed(Controls.Up.Keys[Index][1], Controls.Up.Keys[Index][2]) do
                                        RageUIEMS.GoUp(Options)

                                        Citizen.Wait(50)
                                    end

                                    Controls.Up.Pressed = false
                                end)

                                break
                            end
                        end
                    end
                end

                if Controls.Down.Enabled then
                    for Index = 1, #Controls.Down.Keys do
                        if not Controls.Down.Pressed then
                            if IsDisabledControlJustPressed(Controls.Down.Keys[Index][1], Controls.Down.Keys[Index][2]) then
                                Controls.Down.Pressed = true

                                Citizen.CreateThread(function()
                                    RageUIEMS.GoDown(Options)

                                    Citizen.Wait(175)

                                    while Controls.Down.Enabled and IsDisabledControlPressed(Controls.Down.Keys[Index][1], Controls.Down.Keys[Index][2]) do
                                        RageUIEMS.GoDown(Options)

                                        Citizen.Wait(50)
                                    end

                                    Controls.Down.Pressed = false
                                end)

                                break
                            end
                        end
                    end
                end

                RageUIEMS.GoLeft(Controls)
                --- Default Left navigation
                RageUIEMS.GoRight(Controls) --- Default Right navigation

                RageUIEMS.GoSliderLeft(Controls)
                RageUIEMS.GoSliderRight(Controls)

                if Controls.Select.Enabled then
                    for Index = 1, #Controls.Select.Keys do
                        if not Controls.Select.Pressed then
                            if IsDisabledControlJustPressed(Controls.Select.Keys[Index][1], Controls.Select.Keys[Index][2]) then
                                Controls.Select.Pressed = true

                                Citizen.CreateThread(function()
                                    Controls.Select.Active = true

                                    Citizen.Wait(0.01)

                                    Controls.Select.Active = false

                                    Citizen.Wait(174.99)

                                    while Controls.Select.Enabled and IsDisabledControlPressed(Controls.Select.Keys[Index][1], Controls.Select.Keys[Index][2]) do
                                        Controls.Select.Active = true

                                        Citizen.Wait(0.01)

                                        Controls.Select.Active = false

                                        Citizen.Wait(124.99)
                                    end

                                    Controls.Select.Pressed = false

                                end)

                                break
                            end
                        end
                    end
                end

                if Controls.Click.Enabled then
                    for Index = 1, #Controls.Click.Keys do
                        if not Controls.Click.Pressed then
                            if IsDisabledControlJustPressed(Controls.Click.Keys[Index][1], Controls.Click.Keys[Index][2]) then
                                Controls.Click.Pressed = true

                                Citizen.CreateThread(function()
                                    Controls.Click.Active = true

                                    Citizen.Wait(0.01)

                                    Controls.Click.Active = false

                                    Citizen.Wait(174.99)

                                    while Controls.Click.Enabled and IsDisabledControlPressed(Controls.Click.Keys[Index][1], Controls.Click.Keys[Index][2]) do
                                        Controls.Click.Active = true

                                        Citizen.Wait(0.01)

                                        Controls.Click.Active = false

                                        Citizen.Wait(124.99)
                                    end

                                    Controls.Click.Pressed = false
                                end)

                                break
                            end
                        end
                    end
                end
                if Controls.Back.Enabled then
                    for Index = 1, #Controls.Back.Keys do
                        if not Controls.Back.Pressed then
                            if IsDisabledControlJustPressed(Controls.Back.Keys[Index][1], Controls.Back.Keys[Index][2]) then
                                Controls.Back.Pressed = true
                                Wait(10)
                                break
                            end
                        end
                    end
                end

            end
        end
    end
end

---Navigation
---@return nil
---@public
function RageUIEMS.Navigation()
    if RageUIEMS.CurrentMenu ~= nil then
        if RageUIEMS.CurrentMenu() then
            if RageUIEMS.CurrentMenu.EnableMouse   then
                SetMouseCursorActiveThisFrame()
            end
            if RageUIEMS.Options > RageUIEMS.CurrentMenu.Pagination.Total then

                ---@type boolean
                local UpHovered = false

                ---@type boolean
                local DownHovered = false

                if not RageUIEMS.CurrentMenu.SafeZoneSize then
                    RageUIEMS.CurrentMenu.SafeZoneSize = { X = 0, Y = 0 }

                    if RageUIEMS.CurrentMenu.Safezone then
                        RageUIEMS.CurrentMenu.SafeZoneSize = RageUIEMS.GetSafeZoneBounds()

                        SetScriptGfxAlign(76, 84)
                        SetScriptGfxAlignParams(0, 0, 0, 0)
                    end
                end

                UpHovered = RageUIEMS.IsMouseInBounds(RageUIEMS.CurrentMenu.X + RageUIEMS.CurrentMenu.SafeZoneSize.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.CurrentMenu.SafeZoneSize.Y + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height)
                DownHovered = RageUIEMS.IsMouseInBounds(RageUIEMS.CurrentMenu.X + RageUIEMS.CurrentMenu.SafeZoneSize.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.Settings.Items.Navigation.Rectangle.Height + RageUIEMS.CurrentMenu.SafeZoneSize.Y + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height)

                if RageUIEMS.CurrentMenu.EnableMouse   then


                    if RageUIEMS.CurrentMenu.Controls.Click.Active then
                        if UpHovered then
                            RageUIEMS.GoUp(RageUIEMS.Options)
                        elseif DownHovered then
                            RageUIEMS.GoDown(RageUIEMS.Options)
                        end
                    end

                    if UpHovered then
                        RenderRectangle(RageUIEMS.CurrentMenu.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height, 150, 134, 12, 255)
                    else
                        RenderRectangle(RageUIEMS.CurrentMenu.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height, 0, 0, 0, 200)
                    end

                    if DownHovered then
                        RenderRectangle(RageUIEMS.CurrentMenu.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.Settings.Items.Navigation.Rectangle.Height + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height, 30, 30, 30, 255)
                    else
                        RenderRectangle(RageUIEMS.CurrentMenu.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.Settings.Items.Navigation.Rectangle.Height + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height, 0, 0, 0, 200)
                    end
                else
                    RenderRectangle(RageUIEMS.CurrentMenu.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height, 0, 0, 0, 200)
                    RenderRectangle(RageUIEMS.CurrentMenu.X, RageUIEMS.CurrentMenu.Y + RageUIEMS.Settings.Items.Navigation.Rectangle.Height + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Width + RageUIEMS.CurrentMenu.WidthOffset, RageUIEMS.Settings.Items.Navigation.Rectangle.Height, 0, 0, 0, 200)
                end
                RenderSprite(RageUIEMS.Settings.Items.Navigation.Arrows.Dictionary, RageUIEMS.Settings.Items.Navigation.Arrows.Texture, RageUIEMS.CurrentMenu.X + RageUIEMS.Settings.Items.Navigation.Arrows.X + (RageUIEMS.CurrentMenu.WidthOffset / 2), RageUIEMS.CurrentMenu.Y + RageUIEMS.Settings.Items.Navigation.Arrows.Y + RageUIEMS.CurrentMenu.SubtitleHeight + RageUIEMS.ItemOffset, RageUIEMS.Settings.Items.Navigation.Arrows.Width, RageUIEMS.Settings.Items.Navigation.Arrows.Height)

                RageUIEMS.ItemOffset = RageUIEMS.ItemOffset + (RageUIEMS.Settings.Items.Navigation.Rectangle.Height * 2)

            end
        end
    end
end

---GoBack
---@return nil
---@public
function RageUIEMS.GoBack()
    if RageUIEMS.CurrentMenu ~= nil then
        local Audio = RageUIEMS.Settings.Audio
        RageUIEMS.PlaySound(Audio[Audio.Use].Back.audioName, Audio[Audio.Use].Back.audioRef)
        if RageUIEMS.CurrentMenu.Parent ~= nil then
            if RageUIEMS.CurrentMenu.Parent() then
                RageUIEMS.NextMenu = RageUIEMS.CurrentMenu.Parent
            else
                RageUIEMS.NextMenu = nil
                RageUIEMS.Visible(RageUIEMS.CurrentMenu, false)
            end
        else
            RageUIEMS.NextMenu = nil
            RageUIEMS.Visible(RageUIEMS.CurrentMenu, false)
        end
    end
end
