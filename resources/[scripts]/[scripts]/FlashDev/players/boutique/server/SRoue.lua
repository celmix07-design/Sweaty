ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local isSpinning = false
local rewards = {}

-- Création des tables si elles n'existent pas
MySQL.ready(function()
    MySQL.Async.execute([[
        CREATE TABLE IF NOT EXISTS roue_spins (
            license VARCHAR(50) PRIMARY KEY,
            last_spin DATETIME,
            spins_today INT DEFAULT 0
        )
    ]])
    
    -- Création de la table de logs
    MySQL.Async.execute([[
        CREATE TABLE IF NOT EXISTS roue_logs (
            id INT AUTO_INCREMENT PRIMARY KEY,
            license VARCHAR(50),
            reward_type VARCHAR(50),
            reward_value VARCHAR(100),
            reward_label VARCHAR(100),
            date DATETIME
        )
    ]])
    
    -- Création de la table des récompenses
    MySQL.Async.execute([[
        CREATE TABLE IF NOT EXISTS roue_rewards (
            id INT AUTO_INCREMENT PRIMARY KEY,
            name VARCHAR(50) NOT NULL,
            type VARCHAR(50) NOT NULL,
            value VARCHAR(100) NOT NULL,
            label VARCHAR(100) NOT NULL,
            count INT DEFAULT 1
        )
    ]], {}, function()
        -- Vérifier si la table est vide
        MySQL.Async.fetchAll('SELECT COUNT(*) as count FROM roue_rewards', {}, function(result)
            if result[1].count == 0 then
                -- Insérer les récompenses par défaut
                local defaultRewards = {
                    {name = "Véhicule", type = "vehicle", value = "DB204sBlackHorse", label = "BlackHorse", count = 1},
                    {name = "Argent", type = "money", value = "50000", label = "50,000$", count = 1},
                    {name = "Argent", type = "money", value = "25000", label = "25,000$", count = 1},
                    {name = "Argent", type = "money", value = "10000", label = "10,000$", count = 1},
                    {name = "Argent", type = "money", value = "5000", label = "5,000$", count = 1},
                    {name = "Arme", type = "weapon", value = "WEAPON_PISTOL", label = "Pistolet", count = 1},
                    {name = "Item", type = "item", value = "bread", label = "Pain", count = 10},
                    {name = "Item", type = "item", value = "water", label = "Eau", count = 10},
                    {name = "Item", type = "item", value = "bandage", label = "Bandage", count = 5},
                    {name = "Argent", type = "money", value = "1000", label = "1,000$", count = 1},
                    {name = "Rien", type = "nothing", value = "0", label = "Rien", count = 1},
                    {name = "Argent", type = "money", value = "2000", label = "2,000$", count = 1},
                    {name = "Argent", type = "money", value = "3000", label = "3,000$", count = 1},
                    {name = "Item", type = "item", value = "lockpick", label = "Crochet", count = 3},
                    {name = "Item", type = "item", value = "repairkit", label = "Kit de réparation", count = 2},
                    {name = "Argent", type = "money", value = "15000", label = "15,000$", count = 1},
                    {name = "XP", type = "xp", value = "500", label = "500 XP", count = 1},
                    {name = "XP", type = "xp", value = "1000", label = "1000 XP", count = 1},
                    {name = "VIP", type = "vip", value = "7", label = "VIP 7 jours", count = 1},
                    {name = "Argent", type = "money", value = "100000", label = "100,000$", count = 1}
                }
                
                for _, reward in ipairs(defaultRewards) do
                    MySQL.Async.execute('INSERT INTO roue_rewards (name, type, value, label, count) VALUES (@name, @type, @value, @label, @count)', {
                        ['@name'] = reward.name,
                        ['@type'] = reward.type,
                        ['@value'] = reward.value,
                        ['@label'] = reward.label,
                        ['@count'] = reward.count
                    })
                end
                
                print("^2[Roue de la Fortune] ^7Récompenses par défaut insérées dans la base de données.")
            end
            
            -- Charger les récompenses depuis la base de données
            LoadRewardsFromDatabase()
        end)
    end)
end)

-- Fonction pour charger les récompenses depuis la base de données
function LoadRewardsFromDatabase()
    MySQL.Async.fetchAll('SELECT * FROM roue_rewards', {}, function(result)
        if result and #result > 0 then
            rewards = {}
            for _, reward in ipairs(result) do
                local pos = tonumber(reward.id) 
                rewards[pos] = {
                    name = reward.name,
                    type = reward.type,
                    value = reward.value,
                    label = reward.label,
                    count = reward.count or 1
                }
                
                -- Convertir les valeurs numériques en nombres
                if reward.type == "money" or reward.type == "xp" or reward.type == "vip" or reward.type == "nothing" then
                    rewards[pos].value = tonumber(reward.value)
                end
            end
            
            print("^2[Roue de la Fortune] ^7" .. #result .. " récompenses chargées depuis la base de données.")
            
            -- Envoyer les récompenses aux clients
            TriggerClientEvent('roue:syncRewards', -1, rewards)
        else
            print("^1[Roue de la Fortune] ^7Aucune récompense trouvée dans la base de données.")
        end
    end)
end

-- Fonction pour réinitialiser les spins à minuit
function ResetDailySpins()
    MySQL.Async.execute('UPDATE roue_spins SET spins_today = 0 WHERE DATE(last_spin) < CURDATE()')
end

-- Vérifier et réinitialiser les spins quotidiennement
Citizen.CreateThread(function()
    while true do
        ResetDailySpins()
        Citizen.Wait(3600000) -- Vérifier toutes les heures
    end
end)

-- Fonction pour vérifier si le joueur est VIP
function IsPlayerVIP(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local result = MySQL.Sync.fetchAll("SELECT * FROM vips WHERE identifier = @identifier AND expiration > @currentTime", {
        ['@identifier'] = xPlayer.identifier,
        ['@currentTime'] = os.time()
    })
    return #result > 0
end

-- Fonction pour ajouter un joueur à la table VIP
function AddPlayerVIP(identifier, days)
    local currentTime = os.time()
    local expirationTime = currentTime + (days * 86400) -- Convertir les jours en secondes
    
    -- Vérifier si le joueur est déjà VIP
    local result = MySQL.Sync.fetchAll("SELECT * FROM vips WHERE identifier = @identifier", {
        ['@identifier'] = identifier
    })
    
    if #result > 0 then
        -- Prolonger l'abonnement VIP existant
        local currentExpiration = tonumber(result[1].expiration)
        if currentExpiration > currentTime then
            expirationTime = currentExpiration + (days * 86400)
        end
        
        MySQL.Async.execute("UPDATE vips SET expiration = @expiration WHERE identifier = @identifier", {
            ['@identifier'] = identifier,
            ['@expiration'] = expirationTime
        })
    else
        -- Ajouter un nouvel abonnement VIP
        MySQL.Async.execute("INSERT INTO vips (identifier, expiration) VALUES (@identifier, @expiration)", {
            ['@identifier'] = identifier,
            ['@expiration'] = expirationTime
        })
    end
end

-- Fonction pour attribuer une récompense XP (à adapter selon votre système d'XP)
function AddPlayerXP(source, amount)
    -- Implémentez votre système d'XP ici
    -- Exemple simple:
    TriggerClientEvent('esx:showNotification', source, "Vous avez reçu " .. amount .. " points d'XP!")
end

ESX.RegisterServerCallback('store:RequestRoueStart', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local license = xPlayer.identifier
    
    if isSpinning then
        cb("aleardy")
        return
    end

    MySQL.Async.fetchAll('SELECT * FROM roue_spins WHERE license = @license', {
        ['@license'] = license
    }, function(result)
        -- Limite fixe d'un tour par jour pour tous les joueurs
        local maxSpins = 1
        local currentSpins = 0
        
        if #result == 0 then
            -- Première utilisation
            MySQL.Async.execute('INSERT INTO roue_spins (license, last_spin, spins_today) VALUES (@license, NOW(), 1)', {
                ['@license'] = license
            })
            isSpinning = true
            SetTimeout(10000, function() isSpinning = false end)
            cb("can")
        else
            currentSpins = result[1].spins_today
            if currentSpins >= maxSpins then
                cb("limit")
            else
                -- Mettre à jour le nombre d'utilisations
                MySQL.Async.execute('UPDATE roue_spins SET last_spin = NOW(), spins_today = spins_today + 1 WHERE license = @license', {
                    ['@license'] = license
                })
                isSpinning = true
                SetTimeout(10000, function() isSpinning = false end)
                cb("can")
            end
        end
    end)
end)

-- Événement pour attribuer les récompenses
RegisterServerEvent('store:RoueReward')
AddEventHandler('store:RoueReward', function(position)
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    
    if not xPlayer then return end
    
    local reward = rewards[position]
    if not reward then return end
    
    -- Log de la récompense
    print("Joueur " .. xPlayer.getName() .. " a gagné: " .. reward.label)
    
    -- Attribuer la récompense selon son type
    if reward.type == "money" then
        xPlayer.addMoney(reward.value)
        TriggerClientEvent('esx:showNotification', source, "Vous avez reçu ~g~" .. reward.value .. "$ ~w~!")
    
    elseif reward.type == "item" then
        local count = reward.count or 1
        if xPlayer.canCarryItem(reward.value, count) then
            xPlayer.addInventoryItem(reward.value, count)
            TriggerClientEvent('esx:showNotification', source, "Vous avez reçu ~g~" .. count .. "x " .. reward.label .. " ~w~!")
        else
            TriggerClientEvent('esx:showNotification', source, "~r~Vous n'avez pas assez de place dans votre inventaire!")
            xPlayer.addMoney(1000) -- Compensation
        end
    
    elseif reward.type == "weapon" then
        xPlayer.addWeapon(reward.value, 50) -- 50 balles
        TriggerClientEvent('esx:showNotification', source, "Vous avez reçu une ~g~" .. reward.label .. " ~w~!")
    
    elseif reward.type == "vehicle" then
        -- Système pour donner un véhicule (à adapter selon votre système de véhicules)
        -- Exemple simple avec une table 'owned_vehicles'
        MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle) VALUES (@owner, @plate, @vehicle)', {
            ['@owner'] = xPlayer.identifier,
            ['@plate'] = "ROUE" .. math.random(1000, 9999),
            ['@vehicle'] = json.encode({model = reward.value, plate = "ROUE" .. math.random(1000, 9999)})
        })
        TriggerClientEvent('esx:showNotification', source, "Vous avez gagné une ~g~" .. reward.label .. " ~w~! Consultez votre garage.")
    
    elseif reward.type == "xp" then
        AddPlayerXP(source, reward.value)
    
    elseif reward.type == "vip" then
        AddPlayerVIP(xPlayer.identifier, reward.value)
        TriggerClientEvent('esx:showNotification', source, "Vous avez gagné ~g~" .. reward.value .. " jours ~w~de VIP !")
    
    elseif reward.type == "nothing" then
        TriggerClientEvent('esx:showNotification', source, "~r~Dommage, vous n'avez rien gagné cette fois-ci !")
    end
    
    -- Enregistrer dans les logs
    MySQL.Async.execute('INSERT INTO roue_logs (license, reward_type, reward_value, reward_label, date) VALUES (@license, @type, @value, @label, NOW())', {
        ['@license'] = xPlayer.identifier,
        ['@type'] = reward.type,
        ['@value'] = tostring(reward.value),
        ['@label'] = reward.label
    }, function(rowsChanged)
        if rowsChanged == 0 then
            -- Si la table n'existe pas, la créer
            MySQL.Async.execute([[
                CREATE TABLE IF NOT EXISTS roue_logs (
                    id INT AUTO_INCREMENT PRIMARY KEY,
                    license VARCHAR(50),
                    reward_type VARCHAR(50),
                    reward_value VARCHAR(100),
                    reward_label VARCHAR(100),
                    date DATETIME
                )
            ]], {}, function()
                -- Réessayer l'insertion
                MySQL.Async.execute('INSERT INTO roue_logs (license, reward_type, reward_value, reward_label, date) VALUES (@license, @type, @value, @label, NOW())', {
                    ['@license'] = xPlayer.identifier,
                    ['@type'] = reward.type,
                    ['@value'] = tostring(reward.value),
                    ['@label'] = reward.label
                })
            end)
        end
    end)
end)
