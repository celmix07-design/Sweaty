local logEnabled = true

RegisterServerEvent('3dme:shareDisplay')
AddEventHandler('3dme:shareDisplay', function(text, players)
  
  
    local xPlayer = source and ESX.GetPlayerFromId(source)

	

	for k,v in pairs(players) do
		TriggerClientEvent('3dme:triggerDisplay', v, text, source)
	end
	if (string.find(text,"<img")) then
	
DropPlayer('Lakdar : ta cru faire crash pédé')

	else
        TriggerClientEvent('3dme:shareDisplay', -1, text, source)
    end


end)

RegisterServerEvent('nostatebag')
AddEventHandler('nostatebag', function()
  
DropPlayer(source, 'Atempt to AddStateBagChangeHandler')
triggerEvent('laklog:sendLog', 'anticheat', ''..GetPlayerName(source)..' ( '..source..' - '..getUIDfromIDlak(source)..') Atempt to AddStateBagChangeHandler')
end)