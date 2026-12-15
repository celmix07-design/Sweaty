---@author Razzway
---@version 3.0

ESX = exports["es_extended"]:getSharedObject()

RegisterServerEvent(_Prefix..":setBuckets")
AddEventHandler(_Prefix..":setBuckets", function(bool)
    local _src = source
    if bool then SetPlayerRoutingBucket(_src, GetPlayerIdentifier(_src)) else SetPlayerRoutingBucket(_src, 0) end
end)

RegisterServerEvent(_Prefix..':identity:setIdentity')
AddEventHandler(_Prefix..':identity:setIdentity', function(playerInfo)
    local xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.execute('UPDATE `users` SET `firstname` = @firstname, `lastname` = @lastname, `height` = @height, `dateofbirth` = @dateofbirth, `sex` = @sex WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier,
        ['@firstname'] = playerInfo.firstname,
        ['@lastname'] = playerInfo.name,
        ['@height'] = playerInfo.height,
        ['@dateofbirth'] = playerInfo.birthday,
        ['@sex'] = playerInfo.sex,
    })
    if (_Config.consoleLogs) then
        print(("Le joueur ^3%s^7 a créé son identité ^3-->^7 [ Prénom : ^5%s^7 | Nom : ^6%s^7 | Taille : ^2%s^7 | Anniv : ^1%s^7 | Sexe : ^4%s^7 ]"):format(GetPlayerName(xPlayer.source), playerInfo.firstname, playerInfo.name, playerInfo.height, playerInfo.birthday, playerInfo.sex))
    end
    if (_ServerConfig.enableLogs) then
        logs:sendToDiscord(_ServerConfig.wehbook.identity, __["razzway_logs"], __["identity_logs_title"], (__["player_identity"]):format(GetPlayerName(xPlayer.source), __["line_separator"], playerInfo.firstname, playerInfo.name, playerInfo.height, playerInfo.birthday, playerInfo.sex), _ServerConfig.color.cyan)
    end
end)

---@class Cardinal
Cardinal = {};
Cardinal.sizeProtect = 30

RegisterServerEvent(_Prefix..":starter:setToPlayer")
AddEventHandler(_Prefix..":starter:setToPlayer", function(type)
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = xPlayer.identifier
    local pCoords = GetEntityCoords(GetPlayerPed(source))
    local interactionPos = _Config.kitchen.pos

    if not _Config.starterPack.enable then return end

    -- Vérification si le joueur a déjà reçu un starter pack
    MySQL.Async.fetchAll('SELECT type FROM starter_pack_received WHERE identifier = @identifier', {
        ['@identifier'] = identifier
    }, function(result)
        if result[1] then
            TriggerClientEvent(_Config.events.showNotification, xPlayer.source, "Vous avez déjà reçu votre starter pack!")
            return
        end

        if #(pCoords-interactionPos) < (Cardinal.sizeProtect) then
            if (type) == "legal" then
                if (_Config.use.calif) then
                    xPlayer.addAccountMoney('cash', _Config.starterPack.legal["cash"])
                    xPlayer.addAccountMoney('bank', _Config.starterPack.legal["bank"])
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), __["choose_legal_kit"])
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), (__["reward_kit_legal"]):format(_Config.starterPack.legal["cash"], _Config.starterPack.legal["bank"]))
                else
                    xPlayer.addMoney(_Config.starterPack.legal["cash"])
                    xPlayer.addAccountMoney('bank', _Config.starterPack.legal["bank"])
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), __["choose_legal_kit"])
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), (__["reward_kit_legal"]):format(_Config.starterPack.legal["cash"], _Config.starterPack.legal["bank"]))
                end

                -- Enregistrement dans la base de données
                MySQL.Async.execute('INSERT INTO starter_pack_received (identifier, type) VALUES (@identifier, @type)', {
                    ['@identifier'] = identifier,
                    ['@type'] = 'legal'
                })
            elseif (type) == "illegal" then
                if (_Config.use.calif) then
                    xPlayer.addAccountMoney('dirtycash', _Config.starterPack.illegal["black_money"])
                    xPlayer.addAccountMoney('bank', _Config.starterPack.illegal["bank"])
                    xPlayer.addWeapon(_Config.starterPack.illegal["weapon"], 255)
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), __["choose_illegal_kit"])
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), (__["reward_kit_illegal"]):format(_Config.starterPack.illegal["black_money"], _Config.starterPack.illegal["bank"], _Config.starterPack.illegal["weapon"]))
                else
                    xPlayer.addAccountMoney('black_money', _Config.starterPack.illegal["black_money"])
                    xPlayer.addAccountMoney('bank', _Config.starterPack.illegal["bank"])
                    xPlayer.addWeapon(_Config.starterPack.illegal["weapon"], 255)
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), __["choose_illegal_kit"])
                    TriggerClientEvent(_Config.events.showNotification, (xPlayer.source), (__["reward_kit_illegal"]):format(_Config.starterPack.illegal["black_money"], _Config.starterPack.illegal["bank"], _Config.starterPack.illegal["weapon"]))
                end
            end
        end
    end)
end)