RegisterServerEvent('Ramoune:BuyItem')
AddEventHandler('Ramoune:BuyItem', function(sent)
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer or type(sent) ~= 'table' then return end

    -- Ne jamais croire le prix envoyé par le client : on relit la config.
    local v
    for _, cat in ipairs({ServerConfigLTD.Nourritures, ServerConfigLTD.Boissons, ServerConfigLTD.Divers}) do
        for _, item in ipairs(cat) do
            if item.nameItem == sent.nameItem then v = item end
        end
    end
    if not v then return end

    -- Vérification que le joueur a assez d'argent
    if xPlayer.getMoney() >= v.prix then
        -- Retirer l'argent et ajouter l'item
        xPlayer.removeMoney(v.prix)
        xPlayer.addInventoryItem(v.nameItem, 1)

        -- Notification de succès
        xPlayer.showNotification("Vous avez acheté un(e) "..v.nom.." pour ~g~"..v.prix.."$")
    else
        -- Notification d'erreur si pas assez d'argent
        xPlayer.showNotification("~r~Vous n'avez pas assez d'argent")
    end
end)
