local SettingsInfo = {
    Rectangle = { X = 455, Y = 0, Width = 432, Height = 75, Color = { 10, 15, 20 }},
    Text = {
        Title = { X = 465, Y = 25, Scale = 0.30,},
        Right = { X = 465, Y = 60, Scale = 0.25, Color = { 145, 148, 150, 255 }},
        Left = { X = 875, Y = 60, Scale = 0.25, Color = { 255, 255, 255, 255 }},
    },
}

function RageUI.Tooltips(Title, RightText, LeftText)
    local LineCount = #RightText >= #LeftText and #RightText or #LeftText
    if Title ~= nil then
        RenderText(Title, RageUI.CurrentMenu.WidthOffset + SettingsInfo.Text.Title.X, SettingsInfo.Text.Title.Y, 0, SettingsInfo.Text.Title.Scale, 255, 255, 255, 255, 0)
    end
    if RightText ~= nil then
        RenderText(table.concat(RightText, "\n"), RageUI.CurrentMenu.WidthOffset + SettingsInfo.Text.Right.X, SettingsInfo.Text.Right.Y, 99, SettingsInfo.Text.Right.Scale, 145, 148, 150, 255, 0, true)
    end
    if LeftText ~= nil then
        RenderText(table.concat(LeftText, "\n"), RageUI.CurrentMenu.WidthOffset + SettingsInfo.Text.Left.X, SettingsInfo.Text.Left.Y, 0, SettingsInfo.Text.Left.Scale, 255, 255, 255, 255, 2, true)
    end

    RenderRectangle(RageUI.CurrentMenu.WidthOffset + SettingsInfo.Rectangle.X, RageUI.CurrentMenu.Y, SettingsInfo.Rectangle.Width, Title ~= nil and SettingsInfo.Rectangle.Height + (LineCount * 20) or ((LineCount + 1) * 20) + 15, table.unpack(SettingsInfo.Rectangle.Color))
end