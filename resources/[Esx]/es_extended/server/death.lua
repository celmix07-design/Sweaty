local deadPlayers = {}

RegisterNetEvent('esx:onPlayerDeath')
AddEventHandler('esx:onPlayerDeath', function(data)
	deadPlayers[source] = data
end)



RegisterServerEvent('playerDied')
AddEventHandler('playerDied',function(id,player,killer,DeathReason, Weapon)
	local xPlayer = ESX.GetPlayerFromId(player)
	local xKiller = ESX.GetPlayerFromId(killer)
	
	if id == 1 then  -- Suicide/died
        discordLog('deaths', GetPlayerName(player) .. " ( "  .. player .. ' - ' .. UID:getUIDfromID(player) .. " )".. ' s\'est suicidé.')
	elseif id == 2 then -- Killed by other player
		if Weapon ~= nil then
	    discordLog('deaths', GetPlayerName(player) .. " ( "  .. player .. ' - ' .. UID:getUIDfromID(player) .. " )".. ' s\'est fait tuer par ' .. GetPlayerName(killer) .. " ( "  .. killer .. ' - ' .. UID:getUIDfromID(killer) .. " ) avec l'arme "..Weapon.."")
		else 
			discordLog('deaths', GetPlayerName(player) .. " ( "  .. player .. ' - ' .. UID:getUIDfromID(player) .. " )".. ' s\'est fait tuer par ' .. GetPlayerName(killer) .. " ( "  .. killer .. ' - ' .. UID:getUIDfromID(killer) .. " ) avec l'arme aucune")

		end
	else -- When gets killed by something else
		discordLog('deaths', GetPlayerName(player) .. " ( "  .. player .. ' - ' .. UID:getUIDfromID(player) .. " )".. ' est mort.')
	end
end)