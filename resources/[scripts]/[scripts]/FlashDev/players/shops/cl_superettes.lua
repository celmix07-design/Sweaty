LTDItem = {
    {name = 'bread', label = 'Pain', price = 10},
    {name = 'water', label = 'Eau de source', price = 3},
    {name = 'phone', label = 'Téléphone', price = 800},
    {name = 'radio', label = 'Radio', price = 300},

}

--LTDItemGold = {
    --{name = 'cafe', label = 'Café - VIP ~b~Gold', price = 3},
    --{name = 'donut', label = 'Donut - VIP ~b~Gold', price = 7},
--}

--LTDItemDiamond = {
    --{name = 'jusleechi', label = 'Jus de Leechi - VIP Diamond', price = 5},
    --{name = 'hotdog', label = 'Hot-dog - VIP Diamond', price = 10},
--}


function OpenMenuLtd()
    local menu = RageUI.CreateMenu("", "Articles disponibles :")

    RageUI.Visible(menu, not RageUI.Visible(menu))

    while menu do
        Wait(0)
        RageUI.IsVisible(menu, function()

        for k,v in pairs(LTDItem) do
            RageUI.Button(v.label, nil, {RightLabel = "~g~".. v.price.."$"}, true, {
                onSelected = function()
                    OpenMenuPaiement(v.name, v.price)
                end
            })
        end
        --[[for k,v in pairs(LTDItemGold) do
            RageUI.Button(v.label, nil, {RightLabel = "~g~".. v.price.."$"}, true, {
                onSelected = function()
                    local vip = exports.flashdev:GetVIP()
                    if vip ~= 0 then
                        OpenMenuPaiement(v.name, v.price)
                    else
                        ESX.ShowNotification('flashdev~w~RP~w~ ~n~Vous devez être minimum VIP ~b~Gold')
                    end
                end
            })
        end
        for k,v in pairs(LTDItemDiamond) do
            RageUI.Button(v.label, nil, {RightLabel = "~g~".. v.price.."$"}, true, {
                onSelected = function()
                    local vip = exports.flashdev:GetVIP()
                    if vip == 2 then
                        OpenMenuPaiement(v.name, v.price)
                    else
                        ESX.ShowNotification('flashdev~w~RP~w~ ~n~Vous devez être minimum VIP Diamond')
                    end
                end
            })
        end]]
        end, function()
        end)

        if not RageUI.Visible(menu) then
            menu = RMenu:DeleteType('menu', true)
        end
    end
end

function OpenMenuPaiement(item, price)
    local menu = RageUI.CreateMenu("", "Comment voulez vous payer ?")

    RageUI.Visible(menu, not RageUI.Visible(menu))

    while menu do
        Wait(0)
        RageUI.IsVisible(menu, function()

        RageUI.Button('Payer en Liquide', nil, {}, true, {
            onSelected = function()
                RageUI.CloseAll()
                TriggerServerEvent('core:achat', item, price, 1)
            end
        })
        RageUI.Button('Payer par Carte Bancaire', nil, {}, true, {
            onSelected = function()
                RageUI.CloseAll()
                TriggerServerEvent('core:achat', item, price, 2)
            end
        })

        end, function()
        end)

        if not RageUI.Visible(menu) then
            menu = RMenu:DeleteType('menu', true)
        end
    end
end