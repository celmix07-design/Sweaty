local PlayersInJail = {}
local jailCoords = vector3(-2178.37, 5190.43, 15.99)
local jailExitCoords = vector3(429.3, -975.3, 30.7)
local maxDistance = 100

local jail = {}
local antispamJail = {}
local cheatAttempts = {}

local function isPlayerOnline(source)
    return GetPlayerPing(source) > 0
end

function JailPlayer(source, time, staffName, raison)
    if not source or not isPlayerOnline(source) then return false end
    
    local xPlayer = flashdevHelper:getPlayerFromId(source)
    if not xPlayer then return false end

    local identifier = flashdevHelper:getIdentifier(source)
    if not identifier then return false end

    local date = os.date("%d")..'/'..os.date("%m")..'/'..os.date("%Y")..' à '..os.date("%H")..'h'..os.date("%M")..' et '..os.date("%S")..' secondes'
    
    -- Set routing bucket based on jail type
    local routingBucket = (time == "-1") and 88888 or 99999  -- 88888 pour jail permanent, 99999 pour jail temporaire
    
    jail[identifier] = {
        identifier = identifier,
        time = time,
        staffName = staffName or "System",
        date = date,
        raison = raison or "Aucune raison spécifiée",
        isPermanent = (time == "-1")
    }
    
    PlayersInJail[source] = true
    
    -- Sauvegarde en BDD avec gestion d'erreur
    MySQL.Async.execute('INSERT INTO flashdev_jail (identifier, staffName, time, date, raison, isPermanent) VALUES (@identifier, @staffName, @time, @date, @raison, @isPermanent)', {
        ['@identifier'] = identifier,
        ['@staffName'] = jail[identifier].staffName,
        ['@time'] = time,
        ['@date'] = date,
        ['@raison'] = jail[identifier].raison,
        ['@isPermanent'] = (time == "-1") and 1 or 0
    }, function(rowsChanged)
        if rowsChanged == 0 then
            print("^1Erreur lors de la sauvegarde en BDD pour le joueur "..identifier)
        end
    end)
    
    -- Set routing bucket immédiatement
    SetPlayerRoutingBucket(source, routingBucket)
    
    TriggerClientEvent('flashdev:SendClientToJail', source, jail[identifier])
    return true
end

function UnJailPlayer(source)
    if not source or not isPlayerOnline(source) then return false end
    
    local xPlayer = flashdevHelper:getPlayerFromId(source)
    if not xPlayer then return false end

    local identifier = flashdevHelper:getIdentifier(source)
    if not identifier then return false end

    if jail[identifier] then
        -- Reset routing bucket
        if GetPlayerRoutingBucket(source) ~= 0 then
            SetPlayerRoutingBucket(source, 0)
        end
        
        -- Suppression de la BDD avec gestion d'erreur
        MySQL.Async.execute('DELETE FROM flashdev_jail WHERE identifier = @identifier', {
            ['@identifier'] = identifier,
        }, function(rowsChanged)
            if rowsChanged == 0 then
                print("^1Erreur lors de la suppression en BDD pour le joueur "..identifier)
            end
        end)
        
        jail[identifier] = nil
        PlayersInJail[source] = nil
        
        -- Téléporter au point de sortie
        SetEntityCoords(GetPlayerPed(source), 
            jailExitCoords.x,
            jailExitCoords.y,
            jailExitCoords.z
        )
        
        TriggerClientEvent('flashdev:UnJailPlayer', source)
        return true
    end
    return false
end

Callback.registerServerCallback('flashdev:getJail', function(source)
    if not source then return {} end
    local identifier = flashdevHelper:getIdentifier(source)
    if not identifier then return {} end
    return {jail[identifier] or {}}
end)

RegisterNetEvent('flashdev:updatejailTime')
AddEventHandler('flashdev:updatejailTime', function()
    local _src = source
    if not _src or not isPlayerOnline(_src) then return end

    local identifier = flashdevHelper:getIdentifier(_src)
    if not identifier then return end
    
    if jail[identifier] then
        -- Anti-spam protection
        if not antispamJail['id:'.._src] then
            antispamJail['id:'.._src] = true
            Citizen.SetTimeout(56000, function() antispamJail['id:'.._src] = nil end)
        else
            DropPlayer(_src, "flashdevShield : Tentative de triche (bypass trigger : \"flashdevAdmin:updatejailTime\")")
            return
        end

        local time = tonumber(jail[identifier].time)
        if not time then
            print("^1Erreur: Temps de jail invalide pour "..identifier)
            return
        end

        if jail[identifier].isPermanent then
            return
        end

        local result = time - 1  -- On soustrait 1 minute au lieu de 60
        if result <= 0 then
            if UnJailPlayer(_src) then
                flashdevHelper:serverNotification(_src, '~g~Vous êtes sorti de jail !')
                print('^0[^2!^0] ^2server.lua ^0=> Le joueur ^4'..flashdevHelper:getPlayerName(_src)..'^0 vient de ^1sortir^0 de jail')
            end
        else
            jail[identifier].time = result
            -- Update BDD avec gestion d'erreur
            MySQL.Async.execute('UPDATE flashdev_jail SET time = @time WHERE identifier = @identifier', {
                ['@time'] = result,
                ['@identifier'] = identifier,
            }, function(rowsChanged)
                if rowsChanged == 0 then
                    print("^1Erreur lors de la mise à jour du temps en BDD pour le joueur "..identifier)
                end
            end)
        end
    end
end)

RegisterNetEvent('flashdev:jail:cheatAttempt')
AddEventHandler('flashdev:jail:cheatAttempt', function(cheatType)
    local _src = source
    if not _src then return end
    
    local identifier = flashdevHelper:getIdentifier(_src)
    if not identifier then return end
    
    -- Initialiser le compteur pour ce joueur
    if not cheatAttempts[identifier] then
        cheatAttempts[identifier] = 0
    end
    
    -- Incrémenter le compteur
    cheatAttempts[identifier] = cheatAttempts[identifier] + 1
    
    -- Log de la tentative de triche
    if (flashdevConfig.Debug) then
        if flashdevLogs.Enable and flashdevLogs.LogsWebhook.jail then
            local message = {
                username = "flashdev Logs",
                embeds = {{
                    title = "Tentative de triche en jail",
                    description = ("Le joueur %s (%s) a tenté de tricher en jail (%s) - Tentative #%d"):format(
                        GetPlayerName(_src),
                        identifier,
                        cheatType,
                        cheatAttempts[identifier]
                    ),
                    color = 16711680 -- Rouge
                }}
            }
            
            PerformHttpRequest(flashdevLogs.LogsWebhook.jail, function(err, text, headers) end, 'POST', 
                json.encode(message), { ['Content-Type'] = 'application/json' })
        end
    end
    
    -- Si plus de 3 tentatives, ban le joueur
    if cheatAttempts[identifier] >= 3 then
        -- Log du ban
        if (flashdevConfig.Debug) then
            if flashdevLogs.Enable and flashdevLogs.LogsWebhook.jail then
                local message = {
                    username = "flashdev Logs",
                    embeds = {{
                        title = "Ban pour triche en jail",
                        description = ("Le joueur %s (%s) a été banni pour tentatives de triche répétées en jail"):format(
                            GetPlayerName(_src),
                            identifier
                        ),
                        color = 16711680 -- Rouge
                    }}
                }
                
                PerformHttpRequest(flashdevLogs.LogsWebhook.jail, function(err, text, headers) end, 'POST', 
                    json.encode(message), { ['Content-Type'] = 'application/json' })
            end
        end
        
        -- Ban le joueur
        DropPlayer(_src, "Vous avez été banni pour tentatives de triche répétées en jail")
        
        -- Si vous avez un système de ban, vous pouvez l'utiliser ici
        -- TriggerEvent('votreSystemeDeBan:banPlayer', identifier, 'Tentatives de triche en jail', 0) -- 0 pour ban permanent
    end
end)

RegisterCommand('unjail', function(source, arg)
    local _src = source
    if source == 0 then
        local idPlayer = tonumber(arg[1])
        if not idPlayer then
            print('^2Précisez l\'ID de la personne a unjail !')
            return
        end

        local xTarget = flashdevHelper:getPlayerFromId(idPlayer)
        if not xTarget then
            print('^2Ce joueur n\'est pas connecté !')
            return
        end

        if UnJailPlayer(xTarget.source) then
            print('^0[^2!^0] ^2Le joueur ^4'..GetPlayerName(xTarget.source)..'^0 a été ^1unjail^0 par la console')
        else
            print('^2La personne n\'est pas en jail !')
        end
    else
        local xPlayer = flashdevHelper:getPlayerFromId(source)
        if not xPlayer then return end

        -- Modification ici : Vérifie si le joueur a le grade admin ou superadmin
        if PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)] then
            local idPlayer = tonumber(arg[1])
            if not idPlayer then
                flashdevHelper:serverNotification(_src, '~r~Précisez l\'ID de la personne a unjail !')
                return
            end

            local xTarget = flashdevHelper:getPlayerFromId(idPlayer)
            if not xTarget then
                flashdevHelper:serverNotification(_src, '~r~Ce joueur n\'est pas connecté !')
                return
            end

            if UnJailPlayer(xTarget.source) then
                flashdevHelper:serverNotification(xTarget.source, '~g~Vous avez été unjail par '..GetPlayerName(_src)..' !')
                flashdevHelper:serverNotification(_src, '~g~Le joueur a été unjail !')
            else
                flashdevHelper:serverNotification(_src, '~r~La personne n\'est pas en jail !')
            end
        else
            flashdevHelper:serverNotification(_src, '~r~Tu n\'as pas la permission !')
        end
    end
end)

RegisterCommand('jail', function(source, arg)
    local _src = source
    if source == 0 then
        local idPlayer = tonumber(arg[1])
        if not idPlayer then
            print('^2Précisez l\'ID de la personne a jail !')
            return
        end

        local time = arg[2]
        if not time then
            print('^2Veuillez préciser un temps !')
            return
        end

        local minutes = convertToMinutes(time)
        if not minutes or minutes <= 0 then
            print('^2Veuillez préciser un temps valide (format: 10m, 1h, 1d).')
            return
        end

        local xTarget = flashdevHelper:getPlayerFromId(idPlayer)
        if not xTarget then
            print('^2Ce joueur n\'est pas connecté !')
            return
        end

        local raison = table.concat(arg, ' ', 3)
        if JailPlayer(xTarget.source, minutes, "Console", raison) then
            print('^0[^2!^0] ^2Le joueur ^4'..GetPlayerName(xTarget.source)..'^0 a été ^1jail^0 par la console pour '..minutes..' minutes')
        end
    else
        local xPlayer = flashdevHelper:getPlayerFromId(source)
        if not xPlayer then return end

        if not PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)] then
            flashdevHelper:serverNotification(_src, '~r~Tu n\'as pas la permission !')
            return
        end

        local idPlayer = tonumber(arg[1])
        if not idPlayer then
            flashdevHelper:serverNotification(_src, '~r~Précisez l\'ID de la personne a jail !')
            return
        end

        local time = arg[2]
        if not time then
            flashdevHelper:serverNotification(_src, '~r~Veuillez préciser un temps !')
            return
        end

        local minutes = convertToMinutes(time)
        if not minutes or minutes <= 0 then
            flashdevHelper:serverNotification(_src, '~r~Veuillez préciser un temps valide (format: 10m, 1h, 1d).')
            return
        end

        local xTarget = flashdevHelper:getPlayerFromId(idPlayer)
        if not xTarget then
            flashdevHelper:serverNotification(_src, '~r~Ce joueur n\'est pas connecté !')
            return
        end

        local raison = table.concat(arg, ' ', 3)
        if JailPlayer(xTarget.source, minutes, GetPlayerName(_src), raison) then
            flashdevHelper:serverNotification(xTarget.source, '~r~Vous avez été jail par '..GetPlayerName(_src)..' pour '..minutes..' minutes !')
            flashdevHelper:serverNotification(_src, '~g~Vous avez jail '..GetPlayerName(xTarget.source)..' pour '..minutes..' minutes !')
        end
    end
end)

function convertToMinutes(time)
    if not time then return nil end
    
    -- Check for permanent jail (-1)
    if time == "-1" then
        return -1
    end
    
    -- Convertir le nombre en minutes (si c'est un nombre d'heures)
    local value = tonumber(time)
    if value then
        return value * 60 -- Convertit automatiquement les heures en minutes
    end
    
    -- Pour la rétrocompatibilité, on garde le support des unités
    local timeUnit = string.sub(time, -1)
    local timeValue = tonumber(string.sub(time, 1, -2))
    
    if not timeValue then return nil end
    
    if timeUnit == 'm' then
        return timeValue
    elseif timeUnit == 'h' then
        return timeValue * 60
    elseif timeUnit == 'd' then
        return timeValue * 1440
    end
    
    return nil
end

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        local tasks = {}
        for k, v in pairs(PlayersInJail) do
            if isPlayerOnline(k) then
                table.insert(tasks, function()
                    local xPlayer = flashdevHelper:getPlayerFromId(k)
                    if xPlayer then
                        local identifier = flashdevHelper:getIdentifier(k)
                        if jail[identifier] and jail[identifier].time > 0 then
                            if GetPlayerRoutingBucket(k) ~= 99999 and not jail[identifier].isPermanent then
                                SetPlayerRoutingBucket(k, 99999)
                            elseif GetPlayerRoutingBucket(k) ~= 88888 and jail[identifier].isPermanent then
                                SetPlayerRoutingBucket(k, 88888)
                            end
                            
                            local PlayerPed = GetPlayerPed(k)
                            if PlayerPed then
                                local playerCoords = GetEntityCoords(PlayerPed)
                                if playerCoords then
                                    if #(playerCoords - jailCoords) > maxDistance then
                                        SetEntityCoords(PlayerPed, 
                                            jailCoords.x, 
                                            jailCoords.y, 
                                            jailCoords.z
                                        )
                                    end
                                end
                            end
                        else
                            if GetPlayerRoutingBucket(k) ~= 0 then
                                SetPlayerRoutingBucket(k, 0)
                            end
                            UnJailPlayer(k)
                        end
                    else
                        PlayersInJail[k] = nil
                    end
                end)
            else
                PlayersInJail[k] = nil
            end
        end
        Async.parallelLimit(tasks, 4, function(results) end)
    end
end)

AddEventHandler("playerDropped", function()
    local _src = source
    if PlayersInJail[_src] then
        PlayersInJail[_src] = nil
    end
end)

-- Chargement des joueurs en jail au démarrage
MySQL.ready(function()
    MySQL.Async.fetchAll('SELECT * FROM flashdev_jail', {}, function(results)
        if type(results) ~= "table" then
            print("^1Erreur lors du chargement des joueurs en jail")
            return
        end
        
        print('^0[^2!^0] ^2server.lua ^0=> Chargement de ^3' .. #results .. ' ^0joueurs en jail')
        for _, v in pairs(results) do
            if v.identifier then
                jail[v.identifier] = {
                    identifier = v.identifier,
                    time = tonumber(v.time) or 0,
                    staffName = v.staffName or "System",
                    date = v.date or os.date("%d/%m/%Y à %Hh%M et %S secondes"),
                    raison = v.raison or "Aucune raison spécifiée",
                    isPermanent = (v.isPermanent == 1)
                }
            end
        end
    end)
end)

-- Gestion des joueurs qui se connectent
AddEventHandler('playerConnecting', function()
    local _src = source
    if not _src then return end
    
    local identifier = flashdevHelper:getIdentifier(_src)
    if not identifier then return end
    
    if jail[identifier] then
        PlayersInJail[_src] = true
    end
end)

-- Vérifier et restaurer le statut de jail d'un joueur
RegisterNetEvent('flashdev:checkJailStatus')
AddEventHandler('flashdev:checkJailStatus', function()
    local _src = source
    if not _src then return end
    
    local identifier = flashdevHelper:getIdentifier(_src)
    if not identifier then return end

    MySQL.Async.fetchAll('SELECT * FROM flashdev_jail WHERE identifier = @identifier', {
        ['@identifier'] = identifier
    }, function(result)
        if result and result[1] then
            local jailData = result[1]
            -- Remettre le joueur en jail avec son temps restant
            PlayersInJail[_src] = {
                identifier = identifier,
                time = tonumber(jailData.time),
                staffName = jailData.staffName,
                date = jailData.date,
                raison = jailData.raison,
                isPermanent = (jailData.isPermanent == 1)
            }
            
            -- Téléporter le joueur en prison
            TriggerClientEvent('flashdev:SendClientToJail', _src, {
                time = tonumber(jailData.time),
                raison = jailData.raison
            })
        end
    end)
end)