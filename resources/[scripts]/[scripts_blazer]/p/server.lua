ESX = nil

-- Cette fonction permet de récupérer l'instance ESX
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterCommand("p", function(source, args, rawCommand)
    -- Vérifie si le joueur qui lance la commande a le groupe "owner"
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.getGroup() ~= 'owner' then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'^1Erreur', 'Tu n\'as pas la permission d\'utiliser cette commande.'}
        })
        return
    end

    -- Vérifie que le joueur a bien fourni un PlayerID et une URL d'image
    if #args < 2 then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'^1Erreur', 'Utilisation correcte: /p [PlayerID] [URL]'}
        })
        return
    end

    local playerId = tonumber(args[1])  -- Player ID cible
    local imageUrl = args[2]  -- URL de l'image (peut être une image ou un GIF)

    -- Vérifie si le PlayerID est valide
    if not playerId or not GetPlayerName(playerId) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'^1Erreur', 'PlayerID invalide.'}
        })
        return
    end

    -- Envoie l'image ou GIF au joueur cible
    TriggerClientEvent('showImageOnScreen', playerId, imageUrl)
end, false)

-- server.lua

-- Fonction pour obtenir la liste des joueurs en ligne
function getPlayers()
    local players = {}
    for _, playerId in ipairs(GetPlayers()) do
        local playerName = GetPlayerName(playerId)
        table.insert(players, { id = playerId, name = playerName })
    end
    return players
end

-- API HTTP sur ton serveur pour retourner les joueurs en ligne
RegisterCommand("get_players", function(source, args, rawCommand)
    local players = getPlayers()
    local json = json.encode(players)  -- Convertir la table en JSON
    TriggerClientEvent("send_http_response", source, json)
end)

-- Enregistrement d'un serveur HTTP
AddEventHandler('onResourceStop', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        -- Serveur API FiveM pour récupérer les joueurs en ligne
        RegisterServerEvent('get_players')
    end
end)