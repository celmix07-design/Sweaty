function ExempleRageUI()
    local ExempleMenu = RageUI.CreateMenu("Exemple", "Menu Exemple")
    RageUI.Visible(ExempleMenu, not RageUI.Visible(ExempleMenu))
    while ExempleMenu do
        Citizen.Wait(0)
        RageUI.IsVisible(ExempleMenu, function()
            RageUI.Button("Button", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                end
            })
        end)
        if not RageUI.Visible(ExempleMenu) then
            ExempleMenu = RMenu:DeleteType("Exemple", true)
        end
    end
end

RegisterCommand("exemple", function()
    ExempleRageUI()
end)