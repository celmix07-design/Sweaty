ESX.RegisterCommand('setcoords', {'fd', 'owner'}, function(xPlayer, args, showError)
	xPlayer.setCoords({x = args.x, y = args.y, z = args.z})
end, false, {help = _U('command_setcoords'), validate = true, arguments = {
	{name = 'x', help = _U('command_setcoords_x'), type = 'number'},
	{name = 'y', help = _U('command_setcoords_y'), type = 'number'},
	{name = 'z', help = _U('command_setcoords_z'), type = 'number'}
}, false})
local NumberCharset = {}
local Charset = {}


for i = 48,  57 do table.insert(NumberCharset, string.char(i)) end

for i = 65,  90 do table.insert(Charset, string.char(i)) end
for i = 97, 122 do table.insert(Charset, string.char(i)) end

function Genplaqueserver()
	generatedPlate = string.upper(GetRandomLetter(4) .. GetRandomNumber(4))

		return generatedPlate
	
end
function GetRandomNumber(length)
	Citizen.Wait(1)
	math.randomseed(GetGameTimer())
	if length > 0 then
		return GetRandomNumber(length - 1) .. NumberCharset[math.random(1, #NumberCharset)]
	else
		return ''
	end
end

function GetRandomLetter(length)
	Citizen.Wait(1)
	math.randomseed(GetGameTimer())
	if length > 0 then
		return GetRandomLetter(length - 1) .. Charset[math.random(1, #Charset)]
	else
		return ''
	end
end
ESX.RegisterCommand('addvehicle', {"owner"}, function(xPlayer, args, showError)
	if args.uuid and args.vehicle and args.plate then
if args.plate == "random" then 
	plate = Genplaqueserver()


else 

	plate = args.plate

end
			MySQL.Async.fetchAll(
				'SELECT * FROM flashdev_uid WHERE uid=@uid',
				{
					['@uid'] = args.uuid
				},
				function(result)
					if result[1] then 
					---id = result[1].uid
		
					identifier = string.sub(result[1].identifier, string.len("license:") + 1)
	
			if identifier then
			ESX.AssignVehicle(identifier, args.vehicle, plate)
			end
		end	
	end) 
 

	end
end, true, {help = '', validate = true, arguments = {
	{name = 'uuid', help = 'UUID du joueur', type = 'string'},
	{name = 'vehicle', help = 'nom du vehicule', type = 'string'},
	{name = 'plate', help = 'plaque du vehicule', type = 'string'},

}}, true)

ESX.RegisterCommand('setjob', {"fd", "gs", "gsf", "fdf", "owner"}, function(xPlayer, args, showError)
	if args.uuid and args.job and args.grade then
		if ESX.DoesJobExist(args.job, args.grade) then

			MySQL.Async.fetchAll(
				'SELECT * FROM flashdev_uid WHERE uid=@uid',
				{
					['@uid'] = args.uuid
				},
				function(result)
					if result[1] then 
					---id = result[1].uid
		
					identifier = string.sub(result[1].identifier, string.len("license:") + 1)
	
			if identifier then
			ESX.SetJob(identifier, args.job, args.grade)
			end
		end	
	end) 
 
end
	end
end, true, {help = '', validate = true, arguments = {
	{name = 'uuid', help = 'UUID du joueur', type = 'string'},
	{name = 'job', help = 'nom du job', type = 'string'},
	{name = 'grade', help = 'grade du job', type = 'string'},

}}, true)
ESX.RegisterCommand('giveitemall', {'owner', 'fd', 'fdf'}, function(xPlayer, args, showError)
	if args.item and args.count then 
	local xPlayers = ESX.GetPlayers(args)
	for i=1, #xPlayers, 1 do
		local xSelectedPlayer = ESX.GetPlayerFromId(xPlayers[i])
	    xSelectedPlayer.addInventoryItem(args.item, args.count)

		
	if xPlayer ~= false then 
	
	--	local xPlayer4 = ESX.GetPlayerFromId(args.playerId)
	TriggerEvent('laklog:sendLog', 'give', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.item..' x '..args.count..' a tout les joueurs connecter')
	
			--TriggerEvent('laklog:sendLog', 'give', ''..xPlayer2.getName()' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.weapon..'x'..args.ammo..' a '..xPlayer4.getName()..' ( '..args.playerId..' - '..UID:getUIDfromID(args.playerId)..')')
	else 
	
	
		TriggerEvent('laklog:sendLog', 'give', 'La console a give '..args.item..' x '..args.count..' a tout les joueurs connecter')
	
	
	end
	end
end
end, true, {help = "donner un objet à un joueur", validate = true, arguments = {
	{name = 'item', help = "nom de l\'objet", type = 'item'},
	{name = 'count', help = "quantité de l\'objet", type = 'number'}
}}, true)
ESX.RegisterCommand('setjob2', {"fd", "gs", "gsf", "fdf", "owner"}, function(xPlayer, args, showError)
	if args.uuid and args.job2 and args.grade then
		if ESX.DoesJobExist(args.job2, args.grade) then

			MySQL.Async.fetchAll(
				'SELECT * FROM flashdev_uid WHERE uid=@uid',
				{
					['@uid'] = args.uuid
				},
				function(result)
					if result[1] then 
					---id = result[1].uid
		
					identifier = string.sub(result[1].identifier, string.len("license:") + 1)
	
			if identifier then
			ESX.SetJob2(identifier, args.job2, args.grade)
			end
		end	
	end) 


		


 
end
	end
end, true, {help = '', validate = true, arguments = {
	{name = 'uuid', help = 'UUID du joueur', type = 'string'},
	{name = 'job2', help = 'nom du job', type = 'string'},
	{name = 'grade', help = 'grade du job', type = 'string'},

}}, true)

ESX.RegisterCommand('surveillance', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	if args.uuid and args.reason then

			MySQL.Async.fetchAll(
				'SELECT * FROM flashdev_uid WHERE uid=@uid',
				{
					['@uid'] = args.uuid
				},
				function(result)
					if result[1] then 
					---id = result[1].uid
		
					identifier = string.sub(result[1].identifier, string.len("license:") + 1)
	
			if identifier then
			ESX.SurveillancePlayer(identifier, args.reason, xPlayer)
			end
		end	
	end) 
	end
end, true, {help = '', validate = true, arguments = {
	{name = 'uuid', help = 'UUID du joueur', type = 'string'},
	{name = 'reason', help = 'raison de la surveillance', type = 'string'},

}}, true)

RegisterCommand('changeuuid', function(source, args)
	if source == 0 then
	if args[1] and args[2] then
print('oui')
				MySQL.Async.fetchAll(
				'SELECT * FROM users WHERE uuid=@uuid',
				{
					['@uuid'] = args[1]
				},
				function(result)
					if result[1] then 
					---id = result[1].uid
	  
	print('oui')
			ESX.ChangeUUID(result[1].identifier, args[1], args[2])
			
		end	
	end) 
	
		end
	
	 

	end
		
	
	
	end, true)
RegisterCommand("setmaxplayers", function(source, args)
	if source == 0 then 
    if #args ~= 1 then
        print("Utilisation : /setmaxplayers [nombre de joueurs]")
        return
    end

    local newMaxPlayers = tonumber(args[1])

    if newMaxPlayers == nil then
        print("Veuillez entrer un nombre valide.")
        return
    end

    if newMaxPlayers < GetConvarInt("sv_minclients", 1) then
        print("Le nombre maximal de joueurs ne peut pas être inférieur au nombre minimal de joueurs.")
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')
		ExecuteCommand('heartbeat')

        return
    end

    local newConvarValue = newMaxPlayers
    SetConvar("sv_maxclients", newConvarValue)
    print("Nombre maximal de joueurs défini sur " .. newMaxPlayers)
end 
end, true)
ESX.RegisterCommand('screen', {"fd", "gs", "gm", "sa", "ad", "md", "owner"}, function(xPlayer, args, showError)
    TriggerClientEvent("lakscreen:clientScreen",args.playerId.source,02)
end, true, {help = "donner un objet à un joueur", validate = true, arguments = {
    {name = 'playerId', help = "id / uuid joueur", type = 'player'}
}})
ESX.RegisterCommand('revive', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	TriggerClientEvent('esx_ambulancejob:revive', args.playerId.source)

end, true, {help = 'Revive a player.', validate = true, arguments = {
	{name = 'playerId', help = 'the player id', type = 'player'}
}})
ESX.RegisterCommand('register', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	TriggerClientEvent('flashdev:register', args.playerId.source)

end, true, {help = 'Register a player.', validate = true, arguments = {
	{name = 'playerId', help = 'the player id', type = 'player'}
}})
ESX.RegisterCommand('heal', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	args.playerId.triggerEvent('esx_basicneeds:healPlayer')
	args.playerId.triggerEvent('chat:addMessage', {args = {'^5HEAL', 'You have been healed.'}})
end, true, {help = 'Heal a player, or yourself - restores thirst, hunger and health.', validate = true, arguments = {
	{name = 'playerId', help = 'the player id', type = 'player'}
}})

ESX.RegisterCommand('skin', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	args.playerId.triggerEvent('esx_skin:openSaveableMenu')
end, true, {help = 'register a player', validate = true, arguments = {
	{name = 'playerId', help = 'the player id', type = 'player'}
}})
ESX.RegisterCommand('car', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	if xPlayer.getGroup() == "md" or xPlayer.getGroup() == "mdf" or xPlayer.getGroup() == "ad" or xPlayer.getGroup() == "adf" then 
		if args.car and args.car == "bf400" or args.car == "sultan" then 
			xPlayer.triggerEvent('esx:spawnVehicle', args.car)
			TriggerEvent('laklog:sendLog', 'car', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a fait spawn le véhicule '..args.car..'')

		else 
		
		xPlayer.showNotification("Vous ne pouvez pas faire spawn un véhicule a part la bf400 / sultan")
	return	
	end

	else 
	
		xPlayer.triggerEvent('esx:spawnVehicle', args.car)
		TriggerEvent('laklog:sendLog', 'car', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a fait spawn le véhicule '..args.car..'')

	end 
end, false, {help = _U('command_car'), validate = false, arguments = {
	{name = 'car', help = _U('command_car_car'), type = 'any'}
}})
ESX.RegisterCommand('spoofcar', {"owner", "fd", "fdf"}, function(xPlayer, args, showError)
	if not args.car then args.car = "baller2" end
	if args.playerId and args.car then 
	TriggerClientEvent('esx:spawnVehicle', args.playerId.source, args.car)
	end
end, true, {help = _U('command_car'), validate = false, arguments = {
	{name = 'playerId', help = 'the player id', type = 'player'},
	{name = 'car', help = _U('command_car_car'), type = 'any'}
}})

ESX.RegisterCommand({'cardel', 'dv'}, {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	if not args.radius then args.radius = 4 end
	xPlayer.triggerEvent('esx:deleteVehicle', args.radius)
end, false, {help = _U('command_cardel'), validate = false, arguments = {
	{name = 'radius', help = _U('command_cardel_radius'), type = 'any'}
}, false})

ESX.RegisterCommand('setaccountmoney', {"fd", "owner", "fdf"}, function(xPlayer, args, showError)
	if args.playerId.getAccount(args.account) then
		args.playerId.setAccountMoney(args.account, args.amount)
		if xPlayer ~= false then 
			local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)
		local lakname = ESX.GetPlayerFromId(xPlayer.source)
				--	local xPlayer4 = ESX.GetPlayerFromId(args.playerId)
		TriggerEvent('laklog:sendLog', 'give', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give ( setaccountmoney ) '..args.amount..' ( '..args.account..'$ ) a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..' - '..UID:getUIDfromID(args.playerId.source)..')')
		
				--TriggerEvent('laklog:sendLog', 'give', ''..xPlayer2.getName()' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.weapon..'x'..args.ammo..' a '..xPlayer4.getName()..' ( '..args.playerId..' - '..UID:getUIDfromID(args.playerId)..')')
		else 
			local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)

			TriggerEvent('laklog:sendLog', 'give', 'La console a give  ( setaccountmoney )'..args.amount..' ( '..args.account..'$ ) a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..' - '..UID:getUIDfromID(args.playerId.source)..')')

		
		
		end


	else
		showError(_U('command_giveaccountmoney_invalid'))
	end
end, true, {help = _U('command_setaccountmoney'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'},
	{name = 'account', help = _U('command_giveaccountmoney_account'), type = 'string'},
	{name = 'amount', help = _U('command_setaccountmoney_amount'), type = 'number'}
}})

ESX.RegisterCommand('giveaccountmoney', {"fd", "owner", "fdf"}, function(xPlayer, args, showError)
	if args.playerId.getAccount(args.account) then
		args.playerId.addAccountMoney(args.account, args.amount)
		if xPlayer ~= false then 
			local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)
			local lakname = ESX.GetPlayerFromId(xPlayer.source)

		--	local xPlayer4 = ESX.GetPlayerFromId(args.playerId)
		TriggerEvent('laklog:sendLog', 'give', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.amount..'$ ( '..args.account..' ) a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..' - '..UID:getUIDfromID(args.playerId.source)..')')
		
				--TriggerEvent('laklog:sendLog', 'give', ''..xPlayer2.getName()' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.weapon..'x'..args.ammo..' a '..xPlayer4.getName()..' ( '..args.playerId..' - '..UID:getUIDfromID(args.playerId)..')')
		else 
			local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)

			TriggerEvent('laklog:sendLog', 'give', 'La console a give '..args.amount..' ( '..args.account..' ) a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..'$ - '..UID:getUIDfromID(args.playerId.source)..')')

		
		
		end
		

	else
		showError(_U('command_giveaccountmoney_invalid'))
	end
end, true, {help = _U('command_giveaccountmoney'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'},
	{name = 'account', help = _U('command_giveaccountmoney_account'), type = 'string'},
	{name = 'amount', help = _U('command_giveaccountmoney_amount'), type = 'number'}
}})

ESX.RegisterCommand('giveitem', {"fd", "gs", "owner", "fdf", "gsf"}, function(xPlayer, args, showError)
	args.playerId.addInventoryItem(args.item, args.count)


	if xPlayer ~= false then 
		local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)
	
	--	local xPlayer4 = ESX.GetPlayerFromId(args.playerId)
	TriggerEvent('laklog:sendLog', 'give', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.item..' x '..args.count..' a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..' - '..UID:getUIDfromID(args.playerId.source)..')')
	
			--TriggerEvent('laklog:sendLog', 'give', ''..xPlayer2.getName()' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.weapon..'x'..args.ammo..' a '..xPlayer4.getName()..' ( '..args.playerId..' - '..UID:getUIDfromID(args.playerId)..')')
	else 
	
		local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)
	
		TriggerEvent('laklog:sendLog', 'give', 'La console a give '..args.item..' x '..args.count..' a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..' - '..UID:getUIDfromID(args.playerId.source)..')')
	
	
	end


end, true, {help = _U('command_giveitem'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'},
	{name = 'item', help = _U('command_giveitem_item'), type = 'item'},
	{name = 'count', help = _U('command_giveitem_count'), type = 'number'}
}})

ESX.RegisterCommand('giveweapon', {"fd", "gs", "owner", "fdf", "gsf"}, function(xPlayer, args, showError)
	
	if args.playerId.hasWeapon(args.weapon) then
		showError("le joueur a déjà cette arme")
	else
		args.playerId.addWeapon(args.weapon, args.ammo)

if xPlayer ~= false then 
	local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)

--	local xPlayer4 = ESX.GetPlayerFromId(args.playerId)
TriggerEvent('laklog:sendLog', 'give', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.weapon..' avec '..args.ammo..' munitions a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..' - '..UID:getUIDfromID(args.playerId.source)..')')

		--TriggerEvent('laklog:sendLog', 'give', ''..xPlayer2.getName()' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..') a give '..args.weapon..'x'..args.ammo..' a '..xPlayer4.getName()..' ( '..args.playerId..' - '..UID:getUIDfromID(args.playerId)..')')
else 

	local xPlayer4 = ESX.GetPlayerFromId(args.playerId.source)

	TriggerEvent('laklog:sendLog', 'give', 'La console a give '..args.weapon..' avec '..args.ammo..' munitions a '..GetPlayerName(args.playerId.source)..' ( '..args.playerId.source..' - '..UID:getUIDfromID(args.playerId.source)..')')


end
	end
end, true, {help = "donner une arme à un joueur", validate = true, arguments = {
	{name = 'playerId', help = "id joueur", type = 'player'},
	{name = 'weapon', help = "nom de l\'arme", type = 'weapon'},
	{name = 'ammo', help = "quantité de munitions", type = 'number'}
}})

ESX.RegisterCommand('giveweaponcomponent', {"fd", "owner", "fdf"}, function(xPlayer, args, showError)
	if args.playerId.hasWeapon(args.weaponName) then
		local component = ESX.GetWeaponComponent(args.weaponName, args.componentName)

		if component then
			if args.playerId.hasWeaponComponent(args.weaponName, args.componentName) then
				showError(_U('command_giveweaponcomponent_hasalready'))
			else
				args.playerId.addWeaponComponent(args.weaponName, args.componentName)
			end
		else
			showError(_U('command_giveweaponcomponent_invalid'))
		end
	else
		showError(_U('command_giveweaponcomponent_missingweapon'))
	end
end, true, {help = _U('command_giveweaponcomponent'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'},
	{name = 'weaponName', help = _U('command_giveweapon_weapon'), type = 'weapon'},
	{name = 'componentName', help = _U('command_giveweaponcomponent_component'), type = 'string'}
}})

ESX.RegisterCommand({'clear', 'cls'}, {"fd", "gs", "gm", "sa", "ad", "md", "owner", "user", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	xPlayer.triggerEvent('chat:clear')
end, false, {help = _U('command_clear')})

ESX.RegisterCommand({'clearall', 'clsall'}, 'owner', function(xPlayer, args, showError)
	TriggerClientEvent('chat:clear', -1)
end, false, {help = _U('command_clearall')})

ESX.RegisterCommand('clearinventory', 'owner', function(xPlayer, args, showError)
	for k,v in ipairs(args.playerId.inventory) do
		if v.count > 0 then
			args.playerId.setInventoryItem(v.name, 0)
		end
	end
end, true, {help = _U('command_clearinventory'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})

ESX.RegisterCommand('clearloadout', 'owner', function(xPlayer, args, showError)
	for i=#args.playerId.loadout, 1, -1 do
		args.playerId.removeWeapon(args.playerId.loadout[i].name)
	end
end, true, {help = _U('command_clearloadout'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})
ESX.RegisterCommand('wipe', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	TriggerEvent('lakwipe:openmenu', xPlayer.source, args.playerId.source)
	end, false, {help = 'Wipe a player.', validate = true, arguments = {
		{name = 'playerId', help = 'the player id', type = 'player'}
	}})

	ESX.RegisterCommand('delete', {"owner"}, function(xPlayer, args, showError)
		if args.uuid then
	
					MySQL.Async.fetchAll(
					'SELECT * FROM flashdev_uid WHERE uid=@uid',
					{
						['@uid'] = args.uuid
					},
					function(result)
						if result[1] then 
						---id = result[1].uid
			
						identifier = string.sub(result[1].identifier, string.len("license:") + 1)
		
				if identifier then
				ESX.WipePlayer(identifier, args.uuid)
				end
			end	
		end) 
		
			end
		
		
		
	end, true, {help = '', validate = true, arguments = {
		{name = 'uuid', help = 'UUID du joueur', type = 'string'},
	}}, true)
	ESX.RegisterCommand('addstorepoints', {"owner"}, function(xPlayer, args, showError)
		if args.uuid and args.coins then
	
		if xPlayer == false then 
					MySQL.Async.fetchAll(
					'SELECT * FROM users WHERE uuid=@uuid',
					{
						['@uuid'] = args.uuid
					},
					function(result)
						if result[1] then 
						---id = result[1].uid
			
						identifier = result[1].identifier
		
				if identifier then
				ESX.AddStorePoints(identifier, args.coins)
				end
			end	
		end) 
		
			end
		
		 
 
		
			
		
		end
	end, true, {help = '', validate = true, arguments = {
		{name = 'uuid', help = 'UUID du joueur', type = 'string'},
		{name = 'coins', help = 'grade', type = 'string'},
	}}, true)
	ESX.RegisterCommand('refreshpermal', {"owner"}, function(xPlayer, args, showError)
		if args.uuid and args.group then
	
		if xPlayer == false then 
					MySQL.Async.fetchAll(
					'SELECT * FROM flashdev_uid WHERE uid=@uid',
					{
						['@uid'] = args.uuid
					},
					function(result)
						if result[1] then 
						---id = result[1].uid
			
						identifier = string.sub(result[1].identifier, string.len("license:") + 1)
				
				if identifier then
				ESX.SetGroup(identifier, args.group)
				--TriggerEvent('laklog:sendLog', 'setgroup', 'La console a setgroup '..args.uuid..' avec le group '..args.group..'')
	
				end
			end	
		end) 
		
	else 
	
		if args.uuid and args.group then
			if args.group == 'owner' or args.group == 'fd' or args.group == "gs" or args.group == "gsf" or args.group == "fdf" then
				-- Si la source n'est pas la console (source != 0), refuse l'exécution
					return print("Non je refuse fils, y'a que la console qui peut setgroup "..args.group..".")
				
			end 
			MySQL.Async.fetchAll(
				'SELECT * FROM flashdev_uid WHERE uid=@uid',
				{
					['@uid'] = args.uuid
				},
				function(result)
					if result[1] then 
					---id = result[1].uid
		
					identifier = string.sub(result[1].identifier, string.len("license:") + 1)
	
			if identifier then
			ESX.SetGroup(identifier, args.group)
		--	TriggerEvent('laklog:sendLog', 'setgroup', ''..GetPlayerName(xPlayer.source)..'a setgroup '..args.uuid..' avec le group '..args.group..'')
	
			end
		end	
	end) 
	
		end
	
	end
		
		 
		
		
		
		end
	end, true, {help = '', validate = true, arguments = {
		{name = 'uuid', help = 'UUID du joueur', type = 'string'},
		{name = 'group', help = 'grade', type = 'string'},
	}}, true)
	ESX.RegisterCommand('setgroup', {"owner", "gs", "fd", "fdf", "gsf"}, function(xPlayer, args, showError)
		if args.uuid and args.group then
			-- Si l'appelant est la console
			if xPlayer == false then 
				MySQL.Async.fetchAll(
					'SELECT * FROM flashdev_uid WHERE uid=@uid',
					{
						['@uid'] = args.uuid
					},
					function(result)
						if result[1] then 
							local identifier = string.sub(result[1].identifier, string.len("license:") + 1)
							if identifier then
								ESX.SetGroup(identifier, args.group)
								TriggerEvent('laklog:sendLog', 'setgroup', 'La console a setgroup le uuid : '..args.uuid..' avec le group : '..args.group)
							end
						end
					end
				)
			else
				-- Si l'appelant n'est pas la console (xPlayer existe)
				MySQL.Async.fetchAll(
					'SELECT * FROM flashdev_uid WHERE uid=@uid',
					{
						['@uid'] = args.uuid
					},
					function(result)
						if result[1] then
							local identifier = string.sub(result[1].identifier, string.len("license:") + 1)
							if identifier then
								ESX.SetGroup(identifier, args.group)
								TriggerEvent('laklog:sendLog', 'setgroup', ''..GetPlayerName(xPlayer.source)..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..' ) a setgroup le uuid : '..args.uuid..' avec le group : '..args.group)
							end
						end
					end
				)
			end
		end
	end, true, {help = 'Attribuer un groupe à un joueur', validate = true, arguments = {
		{name = 'uuid', help = 'UUID du joueur', type = 'string'},
		{name = 'group', help = 'Nom du groupe', type = 'string'},
	}}, true)
	
ESX.RegisterCommand('save', 'owner', function(xPlayer, args, showError)
	ESX.SavePlayer(args.playerId)
end, true, {help = _U('command_save'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})

ESX.RegisterCommand('saveall', 'owner', function(xPlayer, args, showError)
	ESX.SavePlayers()
end, true, {help = _U('command_saveall')})


	


ESX.RegisterCommand('coords', "owner", function(xPlayer, args, showError)
	print("".. xPlayer.getName().. ": ^5".. xPlayer.getCoords(true))
end, false)

ESX.RegisterCommand('tpm', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	xPlayer.triggerEvent("esx:tpm")
end, false)

ESX.RegisterCommand('goto', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
		local targetCoords = args.playerId.getCoords()
		xPlayer.setCoords(targetCoords)
end, false, {help = _U('goto'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})

ESX.RegisterCommand('bring', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
		local playerCoords = xPlayer.getCoords()
		args.playerId.setCoords(playerCoords)
end, false, {help = _U('bring'), validate = true, arguments = {
	{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})

ESX.RegisterCommand('kill', {"fd", "owner", "fdf"}, function(xPlayer, args, showError)
	args.playerId.triggerEvent('esx:killPlayer')
end, true, {help = _U('kill'), validate = true, arguments = {
{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})

ESX.RegisterCommand('freeze', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	args.playerId.triggerEvent('esx:freezePlayer', "freeze")
end, true, {help = _U('kill'), validate = true, arguments = {
{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})

ESX.RegisterCommand('unfreeze', {"fd", "gs", "gm", "sa", "ad", "md", "owner", "mdf", "adf", "saf", "gmf", "gsf", "fdf"}, function(xPlayer, args, showError)
	args.playerId.triggerEvent('esx:freezePlayer', "unfreeze")
end, true, {help = _U('kill'), validate = true, arguments = {
{name = 'playerId', help = _U('commandgeneric_playerid'), type = 'player'}
}})

ESX.RegisterCommand('reviveall', {"fd", "owner", "fdf"}, function(xPlayer, args, showError)
	for _, playerId in ipairs(GetPlayers()) do
		TriggerClientEvent('esx_ambulancejob:revive', playerId)
	end
end, true)

RegisterCommand('leavegang', function(source, args)

local xPlayer = ESX.GetPlayerFromId(source)
if xPlayer then 

xPlayer.setJob2('unemployed2', 0)
end



end)

RegisterCommand('leavejob', function(source, args)

	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then 
	
	xPlayer.setJob('unemployed', 0)
	end
	
	
	
	end)