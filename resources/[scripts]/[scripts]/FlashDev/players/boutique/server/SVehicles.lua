--[[
    Fichier: SVehicles.lua
    Description: Gestion des achats de véhicules dans la boutique
    Auteur: Cascade
    Date: 19/03/2025
]]--

ESX = nil
local BoutiqueVehiclesLoaded = false

-- Initialisation ESX
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

-- Chargement des véhicules de la boutique
Citizen.CreateThread(function()
    while not BoutiqueVehiclesLoaded do
        if BoutiqueVehicles ~= nil then
            BoutiqueVehiclesLoaded = true
            print("^2[BOUTIQUE] Véhicules de la boutique chargés avec succès^7")
        else
            print("^3[BOUTIQUE] Tentative de chargement des véhicules de la boutique...^7")
            -- Définir une configuration par défaut en cas d'échec
            BoutiqueVehicles = {
                {label = 'Adder', model = 'adder', description = 'Supercar rapide et élégante', price = 100},
                {label = 'Scharmann', model = 'scharmann', description = 'Véhicule de luxe', price = 1250},
                {label = 'Sultan RS', model = 'sultan', description = 'Voiture de sport compacte', price = 1500},
                {label = 'Sunrise', model = 'sunrise1', description = 'Véhicule élégant', price = 2000}
            }
            BoutiqueVehiclesLoaded = true
        end
        Citizen.Wait(1000)
    end
end)

-- Fonction pour obtenir les identifiants d'un joueur
function GetIdentifiers(source)
    if source == nil then return nil end
    
    local identifiers = {}
    local playerIdentifiers = GetPlayerIdentifiers(source)
    
    for _, v in pairs(playerIdentifiers) do
        local before, after = v:match("([^:]+):([^:]+)")
        identifiers[before] = v
    end
    
    return identifiers
end

-- Fonction pour créer une plaque d'immatriculation aléatoire
function CreateRandomPlateText()
    local plate = ""
    local characters = { "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z" }
    
    math.randomseed(GetGameTimer())
    for i = 1, 4 do
        plate = plate .. characters[math.random(1, #characters)]
    end
    
    for i = 1, 3 do
        plate = plate .. math.random(1, 9)
    end
    
    return plate
end

-- Fonction pour vérifier les points d'un joueur
function CheckPlayerPoints(fivemId, callback)
    print("^3[BOUTIQUE] Vérification des points pour l'identifiant: " .. tostring(fivemId) .. "^7")
    
    if not fivemId then
        print("^1[BOUTIQUE] Erreur: Identifiant FiveM invalide (nil)^7")
        callback(false, "Identifiant FiveM invalide", 0, nil)
        return
    end
    
    -- Extraire la partie après le ":" si c'est un identifiant formaté
    local identifierToUse = fivemId
    if type(fivemId) == "string" and string.find(fivemId, ":") then
        local _, after = fivemId:match("([^:]+):([^:]+)")
        if after then
            identifierToUse = after
        end
    end
    
    print("^3[BOUTIQUE] Recherche des points avec l'identifiant: " .. identifierToUse .. "^7")
    
    MySQL.Async.fetchAll("SELECT COALESCE(SUM(points), 0) as total FROM tebex_players_wallet WHERE identifiers = @identifiers", {
        ['@identifiers'] = identifierToUse
    }, function(result)
        if not result then
            print("^1[BOUTIQUE] Erreur: Aucun résultat de la base de données^7")
            callback(false, "Impossible de récupérer les points", 0, identifierToUse)
            return
        end
        
        local total = tonumber(result[1] and result[1].total or 0)
        if not total then
            print("^1[BOUTIQUE] Erreur: Total des points invalide^7")
            callback(false, "Erreur de calcul des points", 0, identifierToUse)
            return
        end
        
        print("^2[BOUTIQUE] Points trouvés: " .. total .. " pour l'identifiant: " .. identifierToUse .. "^7")
        callback(true, nil, total, identifierToUse)
    end)
end

-- Fonction pour déduire des points
function DeductPoints(fivemId, points, transaction, callback)
    print("^3[BOUTIQUE] Déduction de " .. points .. " points pour l'identifiant: " .. tostring(fivemId) .. "^7")
    
    if not fivemId then
        print("^1[BOUTIQUE] Erreur: fivemId est nil^7")
        if callback then callback(false) end
        return
    end

    local identifierToUse = fivemId
    if type(fivemId) == "string" and fivemId:find("fivem:") then
        identifierToUse = fivemId:gsub("fivem:", "")
    end

    print("^3[BOUTIQUE] Utilisation de l'identifiant: " .. identifierToUse .. "^7")

    MySQL.Async.execute("INSERT INTO tebex_players_wallet (identifiers, transaction, price, currency, points) VALUES (@identifiers, @transaction, '0', 'Points', @points)", {
        identifiers = identifierToUse,
        transaction = transaction,
        points = -points,
    }, function(rowsChanged)
        if rowsChanged and rowsChanged > 0 then
            print("^2[BOUTIQUE] Points déduits avec succès: -" .. points .. " points^7")
            -- Trouver le joueur et déclencher l'événement de mise à jour
            local playerFound = false
            for _, playerId in ipairs(GetPlayers()) do
                local xPlayer = ESX.GetPlayerFromId(playerId)
                if xPlayer and xPlayer.identifier then
                    local playerFivemId = GetFivemIdentifierFromESX(xPlayer.identifier)
                    if playerFivemId == identifierToUse then
                        print("^2[BOUTIQUE] Mise à jour des points pour le joueur: " .. GetPlayerName(playerId) .. "^7")
                        TriggerClientEvent('boutique:updatePoints', playerId)
                        playerFound = true
                        break
                    end
                end
            end
            
            if not playerFound then
                print("^3[BOUTIQUE] Joueur non trouvé en ligne pour la mise à jour des points^7")
            end
            
            if callback then callback(true) end
        else
            print("^1[BOUTIQUE] Échec de la déduction des points. RowsChanged: " .. tostring(rowsChanged) .. "^7")
            if callback then callback(false) end
        end
    end)
end

-- Fonction pour ajouter des points
function AddPoints(fivemId, points, transaction, callback)
    print("^3[BOUTIQUE] Ajout de " .. points .. " points pour l'identifiant: " .. tostring(fivemId) .. "^7")
    
    local identifierToUse = fivemId
    if type(fivemId) == "string" and fivemId:find("fivem:") then
        identifierToUse = fivemId:gsub("fivem:", "")
    end

    MySQL.Async.execute("INSERT INTO tebex_players_wallet (identifiers, transaction, price, currency, points) VALUES (@identifiers, @transaction, '0', 'Points', @points)", {
        identifiers = identifierToUse,
        transaction = transaction,
        points = points,
    }, function(rowsChanged)
        if rowsChanged > 0 then
            -- Trouver le joueur et déclencher l'événement de mise à jour
            for _, playerId in ipairs(GetPlayers()) do
                local xPlayer = ESX.GetPlayerFromId(playerId)
                if xPlayer and xPlayer.identifier and GetFivemIdentifierFromESX(xPlayer.identifier) == identifierToUse then
                    TriggerClientEvent('boutique:updatePoints', playerId)
                    break
                end
            end
            if callback then callback(true) end
        else
            if callback then callback(false) end
        end
    end)
end

-- Fonction pour ajouter un véhicule à la base de données
function AddVehicleToDatabase(owner, model, plate, label, boutique, callback)
    -- Créer les propriétés du véhicule avec le modèle sous forme de chaîne
    local vehicleProps = {
        model = model, -- Ne pas convertir en hash côté serveur
        plate = plate
    }
    
    -- Insertion directe avec tous les paramètres nécessaires
    MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, type, job, stored, boutique, label) VALUES (@owner, @plate, @vehicle, @type, @job, @stored, @boutique, @label)',
    {
        ['@owner'] = owner,
        ['@plate'] = plate,
        ['@vehicle'] = json.encode(vehicleProps),
        ['@type'] = 'car',
        ['@job'] = 'civ',
        ['@stored'] = 1,
        ['@boutique'] = boutique,
        ['@label'] = label
    }, function(rowsChanged)
        if rowsChanged > 0 then
            print("^2[BOUTIQUE] Véhicule " .. model .. " avec plaque " .. plate .. " ajouté pour " .. owner .. "^7")
            callback(true)
        else
            print("^1[BOUTIQUE] ERREUR: Échec de l'ajout du véhicule " .. model .. " pour " .. owner .. "^7")
            callback(false)
        end
    end)
end

-- Fonction pour vérifier si un joueur possède déjà un véhicule
function CheckVehicleOwnership(owner, model, callback)
    -- Requête pour vérifier si le véhicule existe déjà
    MySQL.Async.fetchAll('SELECT vehicle FROM owned_vehicles WHERE owner = ?', {owner}, function(result)
        if not result or #result == 0 then
            -- Aucun véhicule trouvé pour ce propriétaire
            callback(false)
            return
        end
        
        -- Vérifier chaque véhicule
        for _, v in ipairs(result) do
            if v.vehicle then
                local vehicleData = json.decode(v.vehicle)
                if vehicleData and vehicleData.model then
                    -- Comparer le modèle (peut être un hash ou un nom)
                    local vehicleModel = vehicleData.model
                    if type(vehicleModel) == "number" then
                        -- C'est un hash, convertir le modèle en hash pour comparer
                        if vehicleModel == GetHashKey(model) then
                            callback(true)
                            return
                        end
                    elseif type(vehicleModel) == "string" then
                        -- C'est un nom de modèle, comparer directement
                        if vehicleModel:lower() == model:lower() then
                            callback(true)
                            return
                        end
                    end
                end
            end
        end
        
        -- Aucun véhicule correspondant trouvé
        callback(false)
    end)
end

-- Fonction pour obtenir l'identifiant FiveM à partir d'un identifiant ESX
function GetFivemIdentifierFromESX(identifier)
    if type(identifier) == "string" then
        if identifier:find("fivem:") then
            return identifier
        elseif identifier:find("steam:") or identifier:find("license:") then
            return "fivem:" .. identifier
        end
    end
    return nil
end

-- Événement d'achat de véhicule
RegisterServerEvent('bdv:boutique:BuyVehicle')
AddEventHandler('bdv:boutique:BuyVehicle', function(model, price, label)
    print("^2[BOUTIQUE SERVER] Événement d'achat reçu pour le véhicule: " .. model .. " à " .. price .. " points^7")
    
    local _src = source
    local xPlayer = ESX.GetPlayerFromId(_src)
    
    -- Vérifier si le joueur existe
    if not xPlayer then
        print("^1[BOUTIQUE] Erreur: Joueur non trouvé^7")
        return
    end
    
    print("^3[BOUTIQUE] Vérification du véhicule dans la configuration...^7")
    -- Vérifier si le véhicule existe dans la configuration
    local vehicleExists = false
    local foundVehicle = nil
    for _, vehicle in pairs(BoutiqueVehicles) do
        print("^3[BOUTIQUE] Comparaison avec: " .. vehicle.model .. " (prix: " .. vehicle.price .. ")^7")
        if vehicle.model == model and vehicle.price == price then
            vehicleExists = true
            foundVehicle = vehicle
            break
        end
    end
    
    -- Si le véhicule n'existe pas dans la configuration
    if not vehicleExists then
        print("^1[BOUTIQUE] Erreur: Véhicule non trouvé dans la configuration ou prix incorrect^7")
        xPlayer.showNotification("~r~Erreur: Ce véhicule n'est pas disponible")
        return
    end
    
    print("^2[BOUTIQUE] Véhicule trouvé dans la configuration: " .. foundVehicle.label .. "^7")
    
    -- Récupérer l'identifiant FiveM du joueur
    local playerIdentifiers = GetPlayerIdentifiers(_src)
    local fivemId = nil
    
    for _, id in ipairs(playerIdentifiers) do
        if string.find(id, "fivem:") then
            fivemId = id
            print("^2[BOUTIQUE] Identifiant FiveM trouvé: " .. id .. "^7")
            break
        end
    end
    
    -- Si pas d'identifiant FiveM, tenter d'utiliser steam ou license
    if not fivemId then
        for _, id in ipairs(playerIdentifiers) do
            if string.find(id, "steam:") or string.find(id, "license:") then
                fivemId = id
                print("^3[BOUTIQUE] Utilisation de l'identifiant fallback: " .. id .. "^7")
                break
            end
        end
    end
    
    -- Si toujours pas d'identifiant, utiliser l'identifiant ESX
    if not fivemId then
        fivemId = "license:" .. xPlayer.identifier
        print("^3[BOUTIQUE] Utilisation de l'identifiant ESX comme fallback: " .. fivemId .. "^7")
    end
    
    -- Vérifier si le joueur possède déjà le véhicule
    CheckVehicleOwnership(xPlayer.identifier, model, function(hasVehicle)
        if hasVehicle then
            xPlayer.showNotification("~r~Vous possédez déjà ce véhicule.")
            return
        end
        
        -- Vérifier les points du joueur
        CheckPlayerPoints(fivemId, function(success, errorMessage, currentPoints)
            if not success then
                print("^1[BOUTIQUE] Erreur lors de la vérification des points: " .. (errorMessage or "Erreur inconnue") .. "^7")
                xPlayer.showNotification("~r~" .. (errorMessage or "Erreur lors de la vérification des points"))
                return
            end
            
            print("^2[BOUTIQUE] Points actuels: " .. currentPoints .. ", Prix: " .. price .. "^7")
            
            if currentPoints < price then
                print("^1[BOUTIQUE] Points insuffisants: " .. currentPoints .. "/" .. price .. "^7")
                xPlayer.showNotification("~r~Points insuffisants: " .. currentPoints .. "/" .. price)
                return
            end
            
            -- Déduire les points
            DeductPoints(fivemId, price, "Achat de véhicule: " .. label, function(deductSuccess)
                if not deductSuccess then
                    print("^1[BOUTIQUE] Échec de la déduction des points^7")
                    xPlayer.showNotification("~r~Erreur lors de la déduction des points")
                    return
                end
                
                print("^2[BOUTIQUE] Points déduits avec succès, création de la plaque...^7")
                
                -- Points déduits avec succès, générer une plaque et ajouter le véhicule
                local plate = CreateRandomPlateText()
                print("^3[BOUTIQUE] Plaque générée: " .. plate .. "^7")
                
                -- Insertion du véhicule dans la base de données
                MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, type, job, stored, boutique, label) VALUES (@owner, @plate, @vehicle, @type, @job, @stored, @boutique, @label)', {
                    ['@owner'] = xPlayer.identifier,
                    ['@plate'] = plate,
                    ['@vehicle'] = json.encode({model = model}),  -- Utilisation du modèle directement
                    ['@type'] = 'car',
                    ['@job'] = 'civ',
                    ['@stored'] = 1,
                    ['@boutique'] = 1,
                    ['@label'] = label
                }, function(rowsChanged)
                    if rowsChanged > 0 then
                        print("^2[BOUTIQUE] Véhicule ajouté à la base de données pour le joueur: " .. xPlayer.identifier .. " avec la plaque: " .. plate .. "^7")
                        xPlayer.showNotification("~g~Véhicule ajouté avec succès!")
                        
                        -- Notifier le client pour faire apparaître le véhicule
                        TriggerClientEvent('esx:showNotification', _src, 'Véhicule ajouté à votre garage')
                        TriggerClientEvent('bdv:boutique:spawnVehicle', _src, model, plate)
                        
                        -- Log dans la console
                        print("^2[BOUTIQUE] Achat: " .. GetPlayerName(_src) .. " a acheté un véhicule: " .. label .. " pour " .. price .. " points^7")
                        
                        -- Envoi webhook Discord si configuré
                        if SendWebhook then
                            SendWebhook('Boutique - Véhicules', 
                                GetPlayerName(_src) .. ' a acheté un véhicule\n' .. 
                                'Modèle: ' .. model .. '\n' .. 
                                'Prix: ' .. price .. ' points', 
                                3124441)
                        end
                    else
                        print("^1[BOUTIQUE] Erreur lors de l'ajout du véhicule à la base de données^7")
                        xPlayer.showNotification("~r~Erreur lors de l'ajout du véhicule")
                        
                        -- Rembourser les points en cas d'échec
                        AddPoints(fivemId, price, "Remboursement - Échec achat véhicule: " .. label)
                        print("^3[BOUTIQUE] Remboursement de " .. price .. " points suite à l'échec de l'achat^7")
                    end
                end)
            end)
        end)
    end)
end)


-- Nouvel événement d'achat de véhicule
RegisterServerEvent('bdv:boutique:BuyVehicle2')
AddEventHandler('bdv:boutique:BuyVehicle2', function(model, price, label)
    print("^2[BOUTIQUE SERVER] Événement d'achat BuyVehicle2 reçu pour le véhicule: " .. model .. " à " .. price .. " points^7")
    
    local _src = source
    local xPlayer = ESX.GetPlayerFromId(_src)
    
    if not xPlayer then
        print("^1[BOUTIQUE] Erreur: Joueur non trouvé^7")
        return
    end
    
    print("^3[BOUTIQUE] Vérification du véhicule dans la configuration...^7")
    -- Vérifier si le véhicule existe dans la configuration
    local vehicleExists = false
    local foundVehicle = nil
    for _, vehicle in pairs(BoutiqueVehicles) do
        print("^3[BOUTIQUE] Comparaison avec: " .. vehicle.model .. " (prix: " .. vehicle.price .. ")^7")
        if vehicle.model == model and vehicle.price == price then
            vehicleExists = true
            foundVehicle = vehicle
            break
        end
    end
    
    if not vehicleExists then
        print("^1[BOUTIQUE] Erreur: Véhicule non trouvé dans la configuration ou prix incorrect^7")
        print("^1[BOUTIQUE] Modèle recherché: " .. model .. " à " .. price .. " points^7")
        xPlayer.showNotification("~r~Erreur: Ce véhicule n'est pas disponible")
        return
    end
    
    print("^2[BOUTIQUE] Véhicule trouvé dans la configuration: " .. foundVehicle.label .. "^7")
    
    -- Récupérer les identifiants du joueur
    local playerIdentifiers = GetPlayerIdentifiers(_src)
    local fivemId = nil
    
    print("^3[BOUTIQUE] Identifiants du joueur: " .. json.encode(playerIdentifiers) .. "^7")
    
    -- Chercher l'identifiant FiveM
    for _, id in ipairs(playerIdentifiers) do
        if string.find(id, "fivem:") then
            fivemId = id
            print("^2[BOUTIQUE] Identifiant FiveM trouvé: " .. id .. "^7")
            break
        end
    end
    
    -- Si pas d'identifiant FiveM, essayer steam ou license
    if not fivemId then
        for _, id in ipairs(playerIdentifiers) do
            if string.find(id, "steam:") or string.find(id, "license:") then
                fivemId = id
                print("^3[BOUTIQUE] Utilisation de l'identifiant " .. id .. " comme fallback^7")
                break
            end
        end
    end
    
    -- Si toujours pas d'identifiant, utiliser l'identifiant ESX
    if not fivemId then
        fivemId = "license:" .. xPlayer.identifier
        print("^3[BOUTIQUE] Utilisation de l'identifiant ESX comme fallback: " .. fivemId .. "^7")
    end
    
    -- Vérifier si le joueur possède déjà le véhicule
    CheckVehicleOwnership(xPlayer.identifier, model, function(hasVehicle)
        if hasVehicle then
            xPlayer.showNotification("~r~Vous possédez déjà ce véhicule.")
            return
        end
        
        -- Vérifier les points du joueur
        CheckPlayerPoints(fivemId, function(success, errorMessage, currentPoints, fivemId)
            if not success then
                print("^1[BOUTIQUE] Erreur lors de la vérification des points: " .. (errorMessage or "Erreur inconnue") .. "^7")
                xPlayer.showNotification("~r~" .. (errorMessage or "Erreur lors de la vérification des points"))
                return
            end
            
            print("^2[BOUTIQUE] Points actuels: " .. currentPoints .. ", Prix: " .. price .. "^7")
            
            if currentPoints < price then
                print("^1[BOUTIQUE] Points insuffisants: " .. currentPoints .. "/" .. price .. "^7")
                xPlayer.showNotification("~r~Points insuffisants: " .. currentPoints .. "/" .. price)
                return
            end
            
            -- Déduire les points
            DeductPoints(fivemId, price, "Achat de véhicule: " .. label, function(deductSuccess)
                if not deductSuccess then
                    print("^1[BOUTIQUE] Échec de la déduction des points^7")
                    xPlayer.showNotification("~r~Erreur lors de la déduction des points")
                    return
                end
                
                print("^2[BOUTIQUE] Points déduits avec succès, création de la plaque...^7")
                
                -- Points déduits avec succès, ajouter le véhicule
                local plate = CreateRandomPlateText()
                
                print("^2[BOUTIQUE] Tentative d'ajout du véhicule à la base de données pour " .. xPlayer.identifier .. " avec la plaque " .. plate .. "^7")
                
                -- Insertion directe dans la base de données
                MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, type, job, stored, boutique, label) VALUES (@owner, @plate, @vehicle, @type, @job, @stored, @boutique, @label)', {
                    ['@owner'] = xPlayer.identifier,
                    ['@plate'] = plate,
                    ['@vehicle'] = json.encode({model = model}), -- Utiliser le nom du modèle directement
                    ['@type'] = 'car',
                    ['@job'] = 'civ',
                    ['@stored'] = 1,
                    ['@boutique'] = 1,
                    ['@label'] = label
                }, function(rowsChanged)
                    if rowsChanged > 0 then
                        print("^2[BOUTIQUE] Véhicule ajouté à la base de données pour le joueur: " .. xPlayer.identifier .. " avec la plaque: " .. plate .. "^7")
                        xPlayer.showNotification("~g~Véhicule ajouté avec succès!")
                        TriggerClientEvent('esx:showNotification', _src, 'Véhicule ajouté à votre garage')
                        TriggerClientEvent('bdv:boutique:spawnVehicle', _src, model, plate)
                        
                        -- Log dans la console
                        print("^2[BOUTIQUE] Achat: " .. GetPlayerName(_src) .. " a acheté un véhicule: " .. label .. " pour " .. price .. " points^7")
                        
                        -- Envoi webhook Discord si configuré
                        if SendWebhook then
                            SendWebhook('Boutique - Véhicules', 
                                GetPlayerName(_src) .. ' a acheté un véhicule\n' ..
                                'Modèle: ' .. model .. '\n' ..
                                'Prix: ' .. price .. ' points', 
                                3124441)
                        end
                    else
                        print("^1[BOUTIQUE] Erreur lors de l'ajout du véhicule à la base de données^7")
                        xPlayer.showNotification("~r~Erreur lors de l'ajout du véhicule")
                        
                        -- Rembourser les points en cas d'échec
                        AddPoints(fivemId, price, "Remboursement - Échec achat véhicule: " .. label)
                        print("^3[BOUTIQUE] Remboursement de " .. price .. " points suite à l'échec de l'achat^7")
                    end
                end)
            end)
        end)
    end)
end)

-- Événement de mise à jour des propriétés du véhicule
RegisterServerEvent('bdv:boutique:setVehicleOwned')
AddEventHandler('bdv:boutique:setVehicleOwned', function(vehicleProps)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    
    if not xPlayer then
        print("^1[BOUTIQUE] Erreur: Joueur non trouvé dans setVehicleOwned^7")
        return
    end
    
    -- Debug: Afficher les propriétés reçues
    print("^3[BOUTIQUE] Propriétés du véhicule reçues pour la plaque: " .. vehicleProps.plate .. "^7")
    print("^3[BOUTIQUE] Hash du modèle: " .. vehicleProps.model .. "^7")
    
    -- Mettre à jour les propriétés du véhicule
    MySQL.Async.execute('UPDATE owned_vehicles SET vehicle = @vehicle WHERE plate = @plate AND owner = @owner',
    {
        ['@vehicle'] = json.encode(vehicleProps),
        ['@plate'] = vehicleProps.plate,
        ['@owner'] = xPlayer.identifier
    }, function(rowsChanged)
        if rowsChanged > 0 then
            print("^2[BOUTIQUE] Propriétés du véhicule mises à jour pour la plaque: " .. vehicleProps.plate .. "^7")
            xPlayer.showNotification('~g~Véhicule enregistré dans votre garage')
        else
            print("^1[BOUTIQUE] Avertissement: Aucun véhicule trouvé pour la mise à jour, tentative d'insertion^7")
            
            -- Si aucune mise à jour n'a été effectuée, essayer d'insérer le véhicule
            MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, type, job, stored, boutique, label) VALUES (@owner, @plate, @vehicle, @type, @job, @stored, @boutique, @label)',
            {
                ['@owner'] = xPlayer.identifier,
                ['@plate'] = vehicleProps.plate,
                ['@vehicle'] = json.encode(vehicleProps),
                ['@type'] = 'car',
                ['@job'] = 'civ',
                ['@stored'] = 1,
                ['@boutique'] = 1,
                ['@label'] = 'Véhicule acheté'
            }, function(insertResult)
                if insertResult > 0 then
                    print("^2[BOUTIQUE] Véhicule inséré comme solution de secours pour la plaque: " .. vehicleProps.plate .. "^7")
                    xPlayer.showNotification('~g~Véhicule enregistré dans votre garage')
                else
                    print("^1[BOUTIQUE] Erreur lors de l'insertion du véhicule comme solution de secours^7")
                    xPlayer.showNotification('~r~Erreur lors de l\'enregistrement du véhicule')
                end
            end)
        end
    end)
end)

-- Enregistrer l'événement de test du client
RegisterServerEvent('bdv:boutique:TestEventFromClient')
AddEventHandler('bdv:boutique:TestEventFromClient', function(message)
    print("^2[BOUTIQUE SERVER] Événement de test reçu du client: " .. tostring(message) .. "^7")
    
    -- Répondre au client
    TriggerClientEvent('esx:showNotification', source, "Test de communication réussi!")
end)

-- Vérifier si json.encode est disponible
Citizen.CreateThread(function()
    Citizen.Wait(1000) -- Attendre que tout soit chargé
    
    if json and json.encode then
        print("^2[BOUTIQUE] json.encode est disponible^7")
    else
        print("^1[BOUTIQUE] ERREUR: json.encode n'est pas disponible!^7")
    end
    
    print("^3[BOUTIQUE] Test d'enregistrement d'événement...^7")
    
    -- Enregistrer un événement de test
    RegisterServerEvent('bdv:boutique:TestEvent')
    AddEventHandler('bdv:boutique:TestEvent', function()
        print("^2[BOUTIQUE] Événement de test reçu!^7")
    end)
    
    -- Déclencher l'événement de test
    TriggerEvent('bdv:boutique:TestEvent')
end)

-- Fonction pour envoyer un webhook Discord (si configuré)
function SendWebhook(name, message, color)
    local date_local = os.date('%H:%M:%S', os.time())
    local DiscordWebHook = "https://discordapp.com/api/webhooks/1352608852004307035/GCTjR_P0HXj0fkGhxMRFClmgCoUb6bai-FHak-npi7fgI3iW0_3aJvkBQqkZ1CjJ7prl"
    
    -- Vérifier si le webhook est configuré
    if DiscordWebHook == "https://discordapp.com/api/webhooks/1352608852004307035/GCTjR_P0HXj0fkGhxMRFClmgCoUb6bai-FHak-npi7fgI3iW0_3aJvkBQqkZ1CjJ7prl" then
        return
    end
    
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
    
    PerformHttpRequest(DiscordWebHook, function(err, text, headers) end, 'POST', 
        json.encode({ 
            username = name,
            embeds = embeds
        }), 
        { ['Content-Type'] = 'application/json' }
    )
end