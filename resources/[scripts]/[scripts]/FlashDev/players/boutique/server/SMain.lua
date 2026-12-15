ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

-- Fonction pour récupérer les identifiants du joueur
function GetIdentifiers(source)
    if source then
        local identifiers = {}
        for _, v in pairs(GetPlayerIdentifiers(source)) do
            local before, after = v:match("([^:]+):([^:]+)")
            if before and after then
                identifiers[before] = v
            end
        end
        return identifiers
    else
        error("Source is nil")
    end
end

-- Callback pour récupérer l'UUID du joueur
ESX.RegisterServerCallback('getUUID', function(source, cb)
    local playerUUID = UID:getUIDfromID(source)
    cb(playerUUID)
end)

-- Callback pour récupérer les points boutique du joueur
ESX.RegisterServerCallback('bdv:boutique:getPoints', function(source, callback)
    local identifier = GetIdentifiers(source)
    if identifier['fivem'] then
        local _, fivemID = identifier['fivem']:match("([^:]+):([^:]+)")
        MySQL.Async.fetchAll("SELECT SUM(points) AS total_points FROM tebex_players_wallet WHERE identifiers = @identifiers", {
            ['@identifiers'] = tostring(fivemID)
        }, function(result)
            callback(result[1].total_points or 0)
        end)
    else
        callback(0)
    end
end)

-- Génération de plaque d'immatriculation aléatoire
function CreateRandomPlateText()
    local plate = ""
    local characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    for i = 1, 4 do plate = plate .. characters:sub(math.random(1, #characters), math.random(1, #characters)) end
    for i = 1, 3 do plate = plate .. math.random(0, 9) end
    return plate
end

-- Achat d'un pack
function OnProcessCheckout(source, price, transaction, onAccepted, onRefused, boutique, label, vehicle, weapon)
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = GetIdentifiers(source)
    if identifier['fivem'] then
        local _, fivemID = identifier['fivem']:match("([^:]+):([^:]+)")
        MySQL.Async.fetchAll("SELECT COALESCE(SUM(points), 0) AS total_points FROM tebex_players_wallet WHERE identifiers = @identifiers", {
            ['@identifiers'] = tostring(fivemID)
        }, function(result)
            local current = tonumber(result[1].total_points) or 0
            local priceNum = tonumber(price)
            if current >= priceNum then
                LiteMySQL:Insert('tebex_players_wallet', {
                    identifiers = tostring(fivemID),
                    transaction = transaction,
                    points = -priceNum
                }, function(insertId)
                    if insertId > 0 then
                        if vehicle then
                            MySQL.Async.execute("INSERT INTO owned_vehicles (owner, plate, vehicle, type, job, stored, boutique, label) VALUES (@owner, @plate, @vehicle, 'car', 'civ', 1, @boutique, @label)", {
                                ['@owner'] = xPlayer.identifier,
                                ['@plate'] = CreateRandomPlateText(),
                                ['@vehicle'] = vehicle,
                                ['@boutique'] = boutique,
                                ['@label'] = label
                            }, function(rowsChanged)
                                if rowsChanged > 0 then onAccepted() else onRefused() end
                            end)
                        elseif weapon then
                            MySQL.Async.execute("INSERT INTO boutique_weapons_owned (identifier, weapon_name, label) VALUES (@identifier, @weapon_name, @label)", {
                                ['@identifier'] = xPlayer.identifier,
                                ['@weapon_name'] = weapon,
                                ['@label'] = label
                            }, function(rowsChanged)
                                if rowsChanged > 0 then xPlayer.addWeapon(weapon, 250) onAccepted() else onRefused() end
                            end)
                        else
                            onAccepted()
                        end
                        TriggerClientEvent('boutique:updatePoints', source)
                    else
                        onRefused()
                    end
                end)
            else
                onRefused()
            end
        end)
    else
        onRefused()
    end
end

-- Ajout de points via la console ou un administrateur
RegisterCommand('addPoints', function(source, args)
    if source == 0 or ESX.GetPlayerFromId(source).getGroup() == 'createur' then
        local identifier = GetIdentifiers(args[1])
        if identifier['fivem'] then
            local _, fivemID = identifier['fivem']:match("([^:]+):([^:]+)")
            LiteMySQL:Insert('tebex_players_wallet', {
                identifiers = tostring(fivemID),
                transaction = 'Ajout de Pultions',
                points = args[2]
            })
        end
    end
end)

-- Commande pour acheter un VIP
RegisterServerEvent('bdv:boutique:buyVIP')
AddEventHandler('bdv:boutique:buyVIP', function()
    local xPlayer = ESX.GetPlayerFromId(source)
    local price = 2500
    local identifier = GetIdentifiers(source)
    if not identifier['fivem'] then xPlayer.showNotification("Vous devez lier votre compte FiveM") return end
    local _, fivemID = identifier['fivem']:match("([^:]+):([^:]+)")
    MySQL.Async.fetchAll("SELECT COALESCE(SUM(points), 0) AS total_points FROM tebex_players_wallet WHERE identifiers = @identifiers", {
        ['@identifiers'] = tostring(fivemID)
    }, function(result)
        local currentPoints = tonumber(result[1].total_points) or 0
        if currentPoints < price then xPlayer.showNotification("Points insuffisants") return end
        MySQL.Async.execute("INSERT INTO tebex_players_wallet (identifiers, transaction, points) VALUES (@identifiers, 'Achat de VIP', -@points)", {
            ['@identifiers'] = tostring(fivemID),
            ['@points'] = price
        }, function()
            local expiration = os.time() + (30 * 86400)
            MySQL.Async.execute("INSERT INTO vips (identifier, vip, expiration) VALUES (@identifier, 1, @expiration)", {
                ['@identifier'] = xPlayer.identifier,
                ['@expiration'] = expiration
            }, function(rowsChanged)
                if rowsChanged > 0 then xPlayer.showNotification("Vous êtes maintenant VIP pour 30 jours") end
            end)
        end)
    end)
end)