-- Gestion du retrait d'argent
RegisterServerEvent('ewen:retraitMoney')
AddEventHandler('ewen:retraitMoney', function(withdraw)
    local xPlayer = ESX.GetPlayerFromId(source)
    local money = tonumber(withdraw)

    local bankBalance = xPlayer.getAccount('bank').money
    if bankBalance >= money then
      xPlayer.removeAccountMoney('bank', money)
      xPlayer.addAccountMoney('money', money)
        xPlayer.showNotification('Tu as retiré : ~g~' .. money .. '$')
    else
        xPlayer.showNotification('Ton solde bancaire est insuffisant !')
    end
end)

-- Gestion du dépôt d'argent
RegisterNetEvent('ewen:addMoney')
AddEventHandler('ewen:addMoney', function(deposit)
    local xPlayer = ESX.GetPlayerFromId(source)
    local money = tonumber(deposit)

    if not xPlayer or not money or money <= 0 then
        print("[ewen:addMoney] Erreur: Joueur invalide ou montant incorrect.")
        return
    end

    local cashBalance = xPlayer.getMoney()
    if cashBalance >= money then
        xPlayer.addAccountMoney('bank', money)
        xPlayer.removeMoney(money)
        xPlayer.showNotification('Tu as déposé : ~g~' .. money .. '$')
    else
        xPlayer.showNotification('Tu n\'as pas assez d\'argent liquide !')
    end
end)
