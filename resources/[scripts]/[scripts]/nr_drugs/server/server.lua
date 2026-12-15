ESX = exports["es_extended"]:getSharedObject()

RegisterServerEvent('redex:harvest')
AddEventHandler('redex:harvest', function(drugType)
    local xPlayer = ESX.GetPlayerFromId(source)
    local drugConfig = GameModeConfig.Drg[drugType]

    if drugConfig then
        xPlayer.addInventoryItem(drugConfig.HarvestItem, 1)
    else
        print(("Erreur : Type de drogue inconnu '%s'"):format(drugType))
    end
end)

RegisterServerEvent('redex:process')
AddEventHandler('redex:process', function(drugType)
    local xPlayer = ESX.GetPlayerFromId(source)
    local drugConfig = GameModeConfig.Drg[drugType]

    if not drugConfig then
        print(("Erreur : Type de drogue inconnu '%s'"):format(drugType))
        return
    end

    while true do
        local harvestItemCount = xPlayer.getInventoryItem(drugConfig.HarvestItem).count

        if harvestItemCount < drugConfig.RequiredHarvestForProcess then
            TriggerClientEvent('esx:showNotification', source, '❌ Vous n\'avez plus assez d\'items pour traiter.')
            break -- Stop la boucle
        end

        xPlayer.removeInventoryItem(drugConfig.HarvestItem, drugConfig.RequiredHarvestForProcess)
        xPlayer.addInventoryItem(drugConfig.ProcessedItem, 1)
        
        Citizen.Wait(2000) -- Pause pour éviter les crashs serveur
    end
end)

RegisterServerEvent('redex:sell')
AddEventHandler('redex:sell', function(drugType)
    local xPlayer = ESX.GetPlayerFromId(source)
    local drugConfig = GameModeConfig.Drg[drugType]

    if not drugConfig then
        print(("Erreur : Type de drogue inconnu '%s'"):format(drugType))
        return
    end

    while true do
        local processedItemCount = xPlayer.getInventoryItem(drugConfig.ProcessedItem).count

        if processedItemCount < 1 then
            TriggerClientEvent('esx:showNotification', source, '❌ Vous n\'avez plus d\'items à vendre.')
            break -- Stop la boucle
        end

        xPlayer.removeInventoryItem(drugConfig.ProcessedItem, 1)
        xPlayer.addAccountMoney('black_money', drugConfig.SellPrice)
        
        Citizen.Wait(2000) -- Pause pour éviter une surcharge serveur
    end
end)
