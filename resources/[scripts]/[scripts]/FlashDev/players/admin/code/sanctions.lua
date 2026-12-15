function InsertLogsSanction(uid, staff, name, sanctionType, sanctionDesc)
    local date = os.date("%d")..'/'..os.date("%m")..'/'..os.date("%Y")..' à '..os.date("%H")..'h'..os.date("%M")..' et '..os.date("%S")..' secondes'
    MySQL.Async.execute('INSERT INTO flashdev_sanctions (uid, staff, name, sanctionType, sanctionDesc, date) VALUES (@uid, @staff, @name, @sanctionType, @sanctionDesc, @date)', {
        ['@uid'] = uid,
        ['@staff'] = staff,
        ['@name'] = name,
        ['@sanctionType'] = sanctionType,
        ['@sanctionDesc'] = sanctionDesc,
        ['@date'] = date
    }) 
end


Callback.registerServerCallback('flashdevAdmin:getSanctionsOfPlayer', function(source, uid)
    local _src = source
    local uid = uid
	local xPlayer = flashdevHelper:getPlayerFromId(source)
	local sanc = {}
    local can = false

	MySQL.Async.fetchAll("SELECT * FROM flashdev_sanctions WHERE uid = @uid", {
		["@uid"] = uid
	}, function(result)
		for i = 1, #result, 1 do
			table.insert(sanc, {
				id                  = result[i].id,
				uid                 = result[i].uid,
				staff               = flashdevHelper:getTextFromAscii(result[i].staff),
				name	            = flashdevHelper:getTextFromAscii(result[i].name),
				sanctionType	    = result[i].sanctionType,
				sanctionDesc	    = result[i].sanctionDesc,
				date	            = result[i].date,
			})
		end
        can = true
	end)

    while not can do
        Wait(10)
    end

    return {sanc}
end)

RegisterCommand('warn', function(source, arg)
    local idPlayer = arg[1]
    local raison = table.concat(arg, ' ', 2)

    local xTarget = flashdevHelper:getPlayerFromId(idPlayer)
    local xPlayer = flashdevHelper:getPlayerFromId(source)
    if source == 0 then
        if xTarget then
            local uid = UID:getUIDfromID(xTarget.source)
            InsertLogsSanction(uid, flashdevHelper:getPlayerName(xPlayer.source), flashdevHelper:getPlayerName(xTarget.source), 'Warn', raison)
            flashdevHelper:serverNotification(xPlayer.source, '~g~La sanction a été appliqué')
            local embed = {
                title = 'Warn',
                description = '**Action :** `kick`\n**Joueur : ** `'..GetPlayerName(tonumber(idPlayer))..'` (ID : `'..tonumber(idPlayer)..'` | UID : `'..UID:getUIDfromID(tonumber(idPlayer))..'`)\n**Staff : ** `/` (ID : `/` | UID : `/`) **Raison : **`'..raison..'',
                color = 4838724,
                webhook = 'warn',
            }
            flashdevHelper:sendWebhook(embed)
            TriggerClientEvent('flashdev:displayWarnOnScreen', xTarget.source, 'Warn', raison)
        end
    else
        if PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)] then
            if xTarget then
                local uid = UID:getUIDfromID(xTarget.source)
                InsertLogsSanction(uid, flashdevHelper:getPlayerName(xPlayer.source), flashdevHelper:getPlayerName(xTarget.source), 'Warn', raison)
                TriggerClientEvent('flashdev:displayWarnOnScreen', xTarget.source, 'Warn', raison)
                local embed = {
                    title = 'Warn',
                    description = '**Action :** `kick`\n**Joueur : ** `'..GetPlayerName(tonumber(idPlayer))..'` (ID : `'..tonumber(idPlayer)..'` | UID : `'..UID:getUIDfromID(tonumber(idPlayer))..'`)\n**Staff : ** `'..GetPlayerName(source)..'` (ID : `'..source..'` | UID : `'..UID:getUIDfromID(source)..'`) **Raison : **`'..raison..'',
                    color = 4838724,
                    webhook = 'warn',
                }
                flashdevHelper:sendWebhook(embed)
            else
                flashdevHelper:serverNotification(xPlayer.source, '~r~Ce joueur n\'est pas connecté !')
            end
        else
            flashdevHelper:serverNotification(xPlayer.source, '~r~Tu n\'as pas la permission !')
        end
    end
end)

RegisterCommand('warnuid', function(source, arg)
    local xPlayer = flashdevHelper:getPlayerFromId(source)
    local raison = table.concat(arg, ' ', 2)
    if not raison then
        raison = 'Aucune raison'
    end

    local idUnique = arg[1]

    MySQL.Async.fetchAll('SELECT identifier FROM flashdev_uniqueid WHERE uid = @uid', {
        ['@uid'] = idUnique
    }, function(result)
        if result then
            if result[1].identifier then
                if source == 0 then
                    -- Boucle à travers tous les joueurs en ligne pour trouver le joueur avec l'identifiant spécifié
                    local players = {}
                    local xPlayers = ESX.GetPlayers()
                    local playerID = nil
                    for i=1, #xPlayers, 1 do
                        local xPlayerrrrrr = flashdevHelper:getPlayerFromId(xPlayers[i])
                        if xPlayerrrrrr then
                            if flashdevHelper:getIdentifier(xPlayerrrrrr.source) == result[1].identifier then
                                playerID = xPlayerrrrrr.source
                            end
                        end
                    end
                    if playerID then
                        local xTarget = flashdevHelper:getPlayerFromId(playerID)
                        local uid = idUnique
                        InsertLogsSanction(uid, flashdevHelper:getPlayerName(xPlayer.source), flashdevHelper:getPlayerName(xTarget.source), 'Warn', raison)
                        TriggerClientEvent('flashdev:displayWarnOnScreen', xTarget.source, 'Warn', raison)
                        print('^2La sanction a été appliqué')
                    else
                        local uid = idUnique
                        InsertLogsSanction(uid, 'Console', 'Warn offline', 'Warn (offline)', raison)
                        print('^2La sanction a été appliqué (Joueur déconnecté)')
                    end
                else
                    if getAcces(PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)], 'warn') then
                        -- Boucle à travers tous les joueurs en ligne pour trouver le joueur avec l'identifiant spécifié
                        local players = {}
                        local xPlayers = ESX.GetPlayers()
                        local playerID = nil
                        for i=1, #xPlayers, 1 do
                            local xPlayerrrrrr = flashdevHelper:getPlayerFromId(xPlayers[i])
                            if xPlayerrrrrr then
                                if flashdevHelper:getIdentifier(xPlayerrrrrr.source) == result[1].identifier then
                                    playerID = xPlayerrrrrr.source
                                end
                            end
                        end
                        if playerID then
                            local xTarget = flashdevHelper:getPlayerFromId(playerID)
                            local uid = idUnique
                            InsertLogsSanction(uid, flashdevHelper:getPlayerName(xPlayer.source), flashdevHelper:getPlayerName(xTarget.source), 'Warn', raison)
                            TriggerClientEvent('flashdev:displayWarnOnScreen', xTarget.source, 'Warn', raison)
                            flashdevHelper:serverNotification(xPlayer.source, '~g~La sanction a été appliqué')
                        else
                            local uid = idUnique
                            InsertLogsSanction(uid, flashdevHelper:getPlayerName(xPlayer.source), 'Warn offline', 'Warn (offline)', raison)
                            flashdevHelper:serverNotification(xPlayer.source, '~g~La sanction a été appliqué (Joueur déconnecté)')
                        end
                    else
                        flashdevHelper:serverNotification(xPlayer.source, '~r~Tu n\'as pas la permission !')
                    end
                end
            else
                if source == 0 then
                    print('^1Cette UID n\'est pas attribué (2)')
                else
                    flashdevHelper:serverNotification(xPlayer.source, '~r~Cette UID n\'est pas attribué')
                end
            end
        else
            if source == 0 then
                print('^1Cette UID n\'est pas attribué (1)')
            else
                flashdevHelper:serverNotification(xPlayer.source, '~r~Cette UID n\'est pas attribué')
            end
        end
    end)
end)

RegisterCommand('kick', function(source, arg)
    local idPlayer = arg[1]
    local raison = table.concat(arg, ' ', 2)

    local xTarget = flashdevHelper:getPlayerFromId(idPlayer)
    local xPlayer = flashdevHelper:getPlayerFromId(source)
    if source == 0 then
        if xTarget then
            local uid = UID:getUIDfromID(xTarget.source)
            InsertLogsSanction(uid, 'Console', flashdevHelper:getPlayerName(xTarget.source), 'Kick', raison)
            DropPlayer(idPlayer, 'flashdevAdmin : Vous avez été kick par la console pour la raison suivante : '..raison)
            local embed = {
                title = 'Kick',
                description = '**Action :** `kick`\n**Joueur : ** `'..GetPlayerName(tonumber(idPlayer))..'` (ID : `'..tonumber(idPlayer)..'` | UID : `'..UID:getUIDfromID(tonumber(idPlayer))..'`)\n**Staff : ** `Console` (ID : `/` | UID : `/`) **Raison : **`'..raison..'',
                color = 4838724,
                webhook = 'kick',
            }
            flashdevHelper:sendWebhook(embed)
        else
            flashdevHelper:serverNotification(xPlayer.source, '~r~Ce joueur n\'est pas connecté !')
        end
    else
        if PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)] then
            if xTarget then
                local uid = UID:getUIDfromID(xTarget.source)
                InsertLogsSanction(uid, flashdevHelper:getPlayerName(xPlayer.source), flashdevHelper:getPlayerName(xTarget.source), 'Kick', raison)
                flashdevHelper:serverNotification(xPlayer.source, '~g~La sanction a été appliqué')
                DropPlayer(idPlayer, 'flashdevAdmin : Vous avez été kick par '..flashdevHelper:getPlayerName(xPlayer.source)..' pour la raison suivante : '..raison)
                local embed = {
                    title = 'Kick',
                    description = '**Action :** `kick`\n**Joueur : ** `'..GetPlayerName(tonumber(idPlayer))..'` (ID : `'..tonumber(idPlayer)..'` | UID : `'..UID:getUIDfromID(tonumber(idPlayer))..'`)\n**Staff : ** `'..GetPlayerName(source)..'` (ID : `'..source..'` | UID : `'..UID:getUIDfromID(source)..'`) **Raison : **`'..raison..'',
                    color = 4838724,
                    webhook = 'kick',
                }
                flashdevHelper:sendWebhook(embed)
            else
                flashdevHelper:serverNotification(xPlayer.source, '~r~Ce joueur n\'est pas connecté !')
            end
        else
            flashdevHelper:serverNotification(xPlayer.source, '~r~Tu n\'as pas la permission !')
        end
    end
end)