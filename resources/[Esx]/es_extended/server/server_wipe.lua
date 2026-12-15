

ESX.RegisterServerCallback('lakwipe:getOtherPlayerData', function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(target)

	cb({
	
		loadout      = xPlayer.getLoadout(),
	})
end)
RegisterNetEvent('lakwipe:openmenu')
AddEventHandler('lakwipe:openmenu', function(executecommand, target)

TriggerClientEvent('lakwipe:openclientmenu', executecommand, target)


end)

RegisterServerEvent('admin:WipeArme')
AddEventHandler('admin:WipeArme', function(target, weapon, reason)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    local xTarget = ESX.GetPlayerFromId(target)
    if xPlayer.getGroup() ~= 'user' then
        if xTarget then
     
            xTarget.removeWeapon(weapon)
            TriggerEvent('laklog:sendLog', 'staff-action', ''..GetPlayerName(_source)..' ( '.._source..' - '..UID:getUIDfromID(_source)..' ) a wipe l\'arme '..ESX.GetWeaponLabel(weapon)..' a '..GetPlayerName(target)..' ( '..target..' - '..UID:getUIDfromID(target)..' )')
            TriggerClientEvent('esx:showNotification', xTarget.source, "~y~Auteur du Wipe : ~r~"..GetPlayerName(_source))
            TriggerClientEvent('esx:showNotification', xTarget.source,'L\'arme '..ESX.GetWeaponLabel(weapon)..' à été retiré pour la raison suivante :' .. reason)
       
        end
    end
end)