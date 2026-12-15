ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('shop:shopPay')
AddEventHandler('shop:shopPay', function(itemName, price, type)
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    
    if not xPlayer then
        return
    end
    
    local accountType = (type == "cash" and "money" or type)
    local account = xPlayer.getAccount(accountType)
    
    if not account then
        return
    end
    
    for k, v in pairs(Config.LTD.Items) do
        if v.name == itemName then
            if v.price == price then
                if tonumber(account.money) >= tonumber(price) then
                    xPlayer.removeAccountMoney(accountType, price)
                    xPlayer.addInventoryItem(itemName, 1)
                    TriggerClientEvent('esx:showNotification', source, "Vous avez acheté un ~b~" .. v.label)
                else
                    TriggerClientEvent('esx:showNotification', source, "Vous n'avez pas assez d'argent")
                end
            else
                DropPlayer(source, "Nous avons détecté une modification de votre client, veuillez vous reconnecter !")
            end
            return
        end
    end
end)