local listeItem = {
    ['weapon_bat'] = {name = 'weapon_bat', label = 'Batte de Baseball', price = 15000, category = 'Ammu-Nation'},
    ['weapon_nightstick'] = {name = 'weapon_nightstick', label = 'Matraque', price = 15000, category = 'Ammu-Nation'},
    ['weapon_knuckle'] = {name = 'weapon_knuckle', label = 'Poing Américain', price = 15000, category = 'Ammu-Nation'},
    ['weapon_knife'] = {name = 'weapon_knife', label = 'Couteau', price = 15000, category = 'Ammu-Nation'},
    ['weapon_battleaxe'] = {name = 'weapon_battleaxe', label = 'Hache de Combat', price = 15000, category = 'Ammu-Nation'},
    ['weapon_poolcue'] = {name = 'weapon_poolcue', label = 'Queue de billard', price = 15000, category = 'Ammu-Nation'},
    ['weapon_snspistol'] = {name = 'weapon_snspistol', label = 'Pistolet SNS - ~b~Vip', price = 40000, category = 'Ammu-Nation'},
    ['weapon_pistol'] = {name = 'weapon_pistol', label = 'Berreta - ~b~Vip', price = 90000, category = 'Ammu-Nation'},
    ['weapon_pistol50'] = {name = 'weapon_pistol50', label = 'Calibre 50 - ~b~Vip', price = 150000, category = 'Ammu-Nation'},
    ['weapon_revolver'] = {name = 'weapon_revolver', label = 'Revolver - ~b~Vip', price = 450000, category = 'Ammu-Nation'},

    ['clip'] = {name = 'clip', label = 'Chargeur', price = 150, category = 'Munitions'},
    ['pistol_ammo_box'] = {name = 'pistol_ammo_box', label = 'Boite de munitions pistoler', price = 150, category = 'Munitions'},
    ['smg_ammo_box'] = {name = 'smg_ammo_box', label = 'Boite de munitions mitraliette', price = 150, category = 'Munitions'},
    ['rifle_ammo_box'] = {name = 'rifle_ammo_box', label = 'Boite de munitions fusil d\'assault', price = 150, category = 'Munitions'},
    ['shotgun_ammo_box'] = {name = 'shotgun_ammo_box', label = 'Boite de munitions fusil a pompe', price = 150, category = 'Munitions'},

    ['phone'] = {name = 'phone', label = 'Téléphone', price = 800, category = 'Superette'},
    ['burger'] = {name = 'burger', label = 'Hamburger', price = 10, category = 'Superette'},
    ['bread'] = {name = 'bread', label = 'Pain', price = 10, category = 'Superette'},
    ['water'] = {name = 'water', label = 'Eau de source', price = 3, category = 'Superette'},
    ['radio'] = {name = 'radio', label = 'Radio', price = 80, category = 'Superette'},
    ['cafe'] = {name = 'cafe', label = 'Café - VIP ~b~Gold', price = 3, category = 'Superette'},
    ['donut'] = {name = 'donut', label = 'Donut - VIP ~b~Gold', price = 7, category = 'Superette'},
    ['jusleechi'] = {name = 'jusleechi', label = 'Jus de Leechi - VIP ~b~Diamond', price = 5, category = 'Superette'},
    ['hotdog'] = {name = 'hotdog', label = 'Hot-dog - VIP ~b~Diamond', price = 10, category = 'Superette'},

    ['bombe_de_peinture'] = {name = 'bombe_de_peinture', label = 'Bombe de peinture (Voiture)', price = 50000, category = 'Spray'},
    ['fixkit'] = {name = 'fixkit', label = 'Kit de réparation', price = 75000, category = 'Spray'},
    ['carokit'] = {name = 'carokit', label = 'Kit de carosserie', price = 30000, category = 'Spray'},
}

RegisterServerEvent('core:achat')
AddEventHandler('core:achat', function(item, price, type)
    local xPlayer = ESX.GetPlayerFromId(source)

    if listeItem[item] == nil then
        DropPlayer(source, 'Utilisation d\'un Trigger ( LTD )'.. item, price, type)
    else
        if listeItem[item].name == item and listeItem[item].price == tonumber(price) then
            if type == 1 then
                if xPlayer.getAccount('money').money >= listeItem[item].price then
                    xPlayer.removeAccountMoney('money', price)
                    if listeItem[item].category == "Ammu-Nation" then
                        xPlayer.addWeapon(listeItem[item].name, 25)
                        --xPlayer.addInventoryItem(listeItem[item].name, 1)
                    else
                        xPlayer.addInventoryItem(listeItem[item].name, 1)
                    end
                    TriggerClientEvent('esx:showNotification', xPlayer.source, '~g~'.. listeItem[item].category.. '~n~~w~Vous avez achete ~b~'.. listeItem[item].label .. '~w~ pour : '.. listeItem[item].price .. '$')
                    TriggerClientEvent('esx:showNotification', xPlayer.source, '~b~Type de paiement : ~w~Liquide') 
                else
                    TriggerClientEvent('esx:showNotification', xPlayer.source, '~g~'.. listeItem[item].category ..'~n~~w~Vous n\'avez pas l\'argent necessaire')
                end
            elseif type == 2 then
                if tonumber(xPlayer.getAccount('bank').money) >= price then
                    xPlayer.removeAccountMoney('bank', price)
                    if listeItem[item].category == "Ammu-Nation" then
                        xPlayer.addWeapon(listeItem[item].name, 25)
                        --xPlayer.addInventoryItem(listeItem[item].name, 1)
                    else
                        xPlayer.addInventoryItem(listeItem[item].name, 1)
                    end
                    TriggerClientEvent('esx:showNotification', xPlayer.source, '~g~'.. listeItem[item].category.. ' ~n~~w~Vous avez achete ~b~'.. listeItem[item].label .. '~w~ pour : '.. listeItem[item].price .. '$')
                    TriggerClientEvent('esx:showNotification', xPlayer.source, '~b~Type de paiement : ~w~Carte Bancaire')
                else
                    TriggerClientEvent('esx:showNotification', xPlayer.source, '~g~'.. listeItem[item].category ..'~n~~w~Vous n\'avez pas l\'argent necessaire')
                end
            end
        else 
            DropPlayer(source, 'Utilisation d\'un Trigger ( LTD )'.. item, price, type)
        end
    end
    
end)
