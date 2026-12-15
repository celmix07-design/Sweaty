function OpenBoutiqueVip(Pulsions)
    local BoutiqueSub = RageUI.CreateMenu('', "~w~Bienvenue "..GetPlayerName(PlayerId()) .." ~p~| ~w~Votre ID: ~p~[~w~"..GetPlayerServerId(PlayerId()) .. "~p~]~w~")
    RageUI.Visible(BoutiqueSub, not RageUI.Visible(BoutiqueSub))
    while BoutiqueSub do
        Citizen.Wait(5)
        RageUI.IsVisible(BoutiqueSub, function()
            RageUI.Button('Grade ~y~VIP~s (1 Mois)~', nil, {RightLabel = "2500 Sweaty Coins"}, true, {
                onActive = function ()
                end,
                onSelected = function()
                   TriggerServerEvent('bdv:boutique:buyVIP')
                    RageUI.CloseAll()
                    Wait(150)
                end
            })
        end, function()
        end)

        if not RageUI.Visible(BoutiqueSub) then
            OpenBoutique()
            BoutiqueSub = RMenu:DeleteType('BoutiqueSub', true)
        end
    end
end