ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

-- Fonction pour obtenir les points d'un joueur
function GetPlayerCoins(fivemId, callback)
    MySQL.Async.fetchAll("SELECT SUM(points) as total FROM tebex_players_wallet WHERE identifiers = @identifiers", {
        ['@identifiers'] = tostring(fivemId)
    }, function(result)
        local points = result[1] and result[1].total or 0
        callback(tonumber(points))
    end)
end

-- Fonction pour déduire les points
function DeductPoints(fivemId, points, transaction, callback)
    if not fivemId then return callback(false) end
    
    MySQL.Async.execute("INSERT INTO tebex_players_wallet (identifiers, transaction, points) VALUES (@identifiers, @transaction, @points)", {
        ['@identifiers'] = tostring(fivemId),
        ['@transaction'] = transaction,
        ['@points'] = -points
    }, function(rowsChanged)
        callback(rowsChanged > 0)
    end)
end

RegisterServerEvent('bdv:boutique:buyweapon')
AddEventHandler('bdv:boutique:buyweapon', function(weapon, price, label)
    local _src = source
    local identifier = GetIdentifiers(_src)
    local xPlayer = ESX.GetPlayerFromId(_src)

    if not SecurityWeapons[weapon] then
        print("^1[ERREUR] Arme non trouvée: " .. tostring(weapon))
        xPlayer.showNotification("~r~Erreur: Arme non trouvée")
        return
    end

    if not identifier['fivem'] then
        print("^1[ERREUR] Identifiant FiveM non trouvé pour le joueur " .. GetPlayerName(_src))
        xPlayer.showNotification("~r~Erreur: Identifiant FiveM non trouvé")
        return
    end

    local _, fivemId = identifier['fivem']:match("([^:]+):([^:]+)")

    GetPlayerCoins(fivemId, function(playerPoints)
        if playerPoints >= SecurityWeapons[weapon].price then
            DeductPoints(fivemId, SecurityWeapons[weapon].price, "Achat arme: " .. SecurityWeapons[weapon].label, function(success)
                if success then
                    -- Ajouter l'arme à la base de données
                    MySQL.Async.execute("INSERT INTO boutique_weapons_owned (identifier, weapon_name, label) VALUES (@identifier, @weapon_name, @label)", {
                        ['@identifier'] = xPlayer.identifier,
                        ['@weapon_name'] = weapon,
                        ['@label'] = SecurityWeapons[weapon].label
                    }, function(rowsChanged)
                        if rowsChanged > 0 then
                            print("^2[SUCCESS] Arme ajoutée à la base de données pour: " .. GetPlayerName(_src))
                            xPlayer.addWeapon(weapon, 250)
                            xPlayer.showNotification("~g~Vous avez acheté : " .. SecurityWeapons[weapon].label)
                            sendtoarme('Sweaty Coins - LOGS', '[ARME-Boutique] \n' ..GetPlayerName(_src).. '\nViens d\'acheter une arme\nArme : ' ..weapon..'\nPrix : ' ..SecurityWeapons[weapon].price.. '', 3124441)
                        else
                            print("^1[ERREUR] Échec de l'ajout de l'arme à la base de données pour: " .. GetPlayerName(_src))
                            xPlayer.showNotification("~r~Erreur lors de l'ajout de l'arme")
                        end
                    end)
                else
                    print("^1[ERREUR] Transaction échouée pour: " .. GetPlayerName(_src))
                    xPlayer.showNotification("~r~Erreur lors de la transaction")
                end
            end)
        else
            print("^1[ERREUR] Joueur sans assez de points: " .. GetPlayerName(_src))
            xPlayer.showNotification("~r~Vous n'avez pas assez de points (" .. playerPoints .. "/" .. SecurityWeapons[weapon].price .. ")")
        end
    end)
end)

function sendtoarme(name, message, color)
    local date_local = os.date('%H:%M:%S', os.time())
    local DiscordWebHook = "https://discordapp.com/api/webhooks/1352608852004307035/GCTjR_P0HXj0fkGhxMRFClmgCoUb6bai-FHak-npi7fgI3iW0_3aJvkBQqkZ1CjJ7prl"

    local embeds = {  
        {
            ["title"] = message,
            ["type"] = "rich",
            ["color"] = color,
            ["footer"] = {
                ["text"] = "Heure: " .. date_local,
            },
        }
    }

    if message == nil or message == '' then return false end
    PerformHttpRequest(DiscordWebHook, function(err, text, headers) end, 'POST', json.encode({ username = name, embeds = embeds}), { ['Content-Type'] = 'application/json' })
end
