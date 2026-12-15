ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ClothesPlayer = {}

Citizen.CreateThread(function()
    MySQL.Async.fetchAll("SELECT * FROM clothes_player ", {}, function(result)
        for k, v in pairs(result) do
            if not ClothesPlayer[v.identifier] then 
                ClothesPlayer[v.identifier] = {}
            end
            if not ClothesPlayer[v.identifier][v.id] then
                ClothesPlayer[v.identifier][v.id] = {}
            end 
            ClothesPlayer[v.identifier][v.id].identifier = v.identifier
            ClothesPlayer[v.identifier][v.id].label = v.label 
            ClothesPlayer[v.identifier][v.id].skin = v.skin
            ClothesPlayer[v.identifier][v.id].type = v.type
            ClothesPlayer[v.identifier][v.id].equip = v.equip
        end
        print('[^4LOAD^0] [Il y a ^4' .. #result .. '^0 qui ont été chargés avec succès dans la DataBase ^8' .. ServerConfig.serverName .. '^0]')

    end)
end)

ESX.RegisterServerCallback('lakdar:checktenue', function(source, cb)
local xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.fetchAll("SELECT * FROM clothes_player WHERE identifier = @identifier ", {
['@identifier'] = xPlayer.identifier
    }, function(result)
        for k, v in pairs(result) do

cb(result)


        end 

    end)


end)
RegisterNetEvent("ronflex:addtenueitem", function(label, skin)
    local NumberCount = 0
    local xPlayer = ESX.GetPlayerFromId(source)
    local NumberTenueAutorized = 9999
    if not ClothesPlayer[xPlayer.identifier] then
        NumberCount = 0
    else
        NumberCount = 0
    end

    if NumberCount+1 > NumberTenueAutorized then 
        xPlayer.showNotification('~' .. ServerConfig.color .. '~' .. ServerConfig.serverName .. ' ~w~Vous avez déjà trop de tenue.')
    else
        local Account = xPlayer.getAccount('money').money >= 750 and 'money' or xPlayer.getAccount('bank').money >= 750 and 'bank' or 'nomoney'
        if Account == 'nomoney' then
            xPlayer.showNotification('~' .. ServerConfig.color .. '~' .. ServerConfig.serverName .. '~n~Vous n\'avez pas assez d\'argent sur vous')
        else
            xPlayer.removeAccountMoney('money', 750)
            local IdTenue = math.random(11111,99999)
            local IdTenue2 = math.random(11111,99999)
            local ValidateID = IdTenue+IdTenue2

            if not ClothesPlayer[xPlayer.identifier][ValidateID] then
                ClothesPlayer[xPlayer.identifier][ValidateID] = {}
                ClothesPlayer[xPlayer.identifier][ValidateID].identifier = xPlayer.identifier
                ClothesPlayer[xPlayer.identifier][ValidateID].label = label
                ClothesPlayer[xPlayer.identifier][ValidateID].type = "vetement"
                ClothesPlayer[xPlayer.identifier][ValidateID].equip = "n"
                ClothesPlayer[xPlayer.identifier][ValidateID].skin = json.encode(skin)
                ClothesPlayer[xPlayer.identifier][ValidateID].id = ValidateID
            end
            MySQL.Async.execute("INSERT INTO clothes_player (label, skin, type, identifier) VALUES (@label, @skin, @type, @identifier)", {
                ["@label"] = tostring(label),
                ["@skin"] = json.encode(skin),
                ["@type"] = "vetement",
                ["@identifier"] = xPlayer.identifier 
            })
            xPlayer.showNotification('~' .. ServerConfig.color .. '~' .. ServerConfig.serverName .. ' Vous avez crée une tenue (~p~'..label..'~w~)')
            TriggerClientEvent("ronflex:recieveclientsidevetement", xPlayer.source, ClothesPlayer[xPlayer.identifier])
        end
    end
end)

RegisterNetEvent("ronflex:paidaccesoires", function(type, name, skin)
    local xPlayer = ESX.GetPlayerFromId(source)
    local IdTenue = math.random(11111,99999)
    local IdTenue2 = math.random(11111,99999)
    local ValidateID = IdTenue+IdTenue2

    if xPlayer.getAccount('money').money >= 300 then 
        xPlayer.removeAccountMoney('money', 300)
        if not ClothesPlayer[xPlayer.identifier][ValidateID] then
            ClothesPlayer[xPlayer.identifier][ValidateID] = {}
            ClothesPlayer[xPlayer.identifier][ValidateID].identifier = xPlayer.identifier
            ClothesPlayer[xPlayer.identifier][ValidateID].label = name
            ClothesPlayer[xPlayer.identifier][ValidateID].type = type
            ClothesPlayer[xPlayer.identifier][ValidateID].skin = json.encode(skin)
            ClothesPlayer[xPlayer.identifier][ValidateID].id = ValidateID
        end
        MySQL.Async.execute("INSERT INTO clothes_player (label, skin, type, identifier) VALUES (@label, @skin, @type, @identifier)", {
            ["@label"] = tostring(name),
            ["@skin"] = json.encode(skin),
            ["@type"] = type,
            ["@identifier"] = xPlayer.identifier 
        })
        
        TriggerClientEvent("ronflex:recieveclientsidevetement", xPlayer.source, ClothesPlayer[xPlayer.identifier])
        xPlayer.showNotification("~" .. ServerConfig.color .. "~" .. ServerConfig.serverName .. "~s~~n~Vous venez d'acheter un "..type.."")
    else
        xPlayer.showNotification("~" .. ServerConfig.color .. "~" .. ServerConfig.serverName .. "~s~~n~Vous n'avez pas les fonds nécéssaires")
    end
end)

RegisterNetEvent("ronflex:tenuegarderobe", function(typee, id)
    local xPlayer = ESX.GetPlayerFromId(source)

    -- Vérifie si l'élément existe dans ClothesPlayer avant d'agir
    if ClothesPlayer[xPlayer.identifier] and ClothesPlayer[xPlayer.identifier][id] then
        local tenue = ClothesPlayer[xPlayer.identifier][id]

        if tenue.identifier == xPlayer.identifier then
            if typee == "equip" then
                tenue.equip = "y" -- Equip la tenue
                xPlayer.showNotification('~' .. ServerConfig.color .. '~' .. ServerConfig.serverName .. ' Vous avez équipé votre tenue (~p~'..tenue.label..'~w~)')

                -- Mise à jour de l'équipement en base de données
                MySQL.Async.execute("UPDATE clothes_player SET equip = @equip WHERE id = @id", {
                    ["@id"] = id,
                    ["@equip"] = "y"
                }, function(affectedRows)
                    if affectedRows > 0 then
                        TriggerClientEvent("ronflex:recieveclientsidevetement", xPlayer.source, ClothesPlayer[xPlayer.identifier])
                    else
                        xPlayer.showNotification('Erreur: Impossible de mettre à jour votre équipement.')
                    end
                end)

            elseif typee == "deposit" then
                tenue.equip = "n" -- Déposer la tenue
                MySQL.Async.execute("UPDATE clothes_player SET equip = @equip WHERE id = @id", {
                    ["@id"] = id,
                    ["@equip"] = "n"
                }, function(affectedRows)
                    if affectedRows > 0 then
                        xPlayer.showNotification('~' .. ServerConfig.color .. '~' .. ServerConfig.serverName .. ' Vous avez déposé votre tenue (~p~'..tenue.label..'~w~)')
                        TriggerClientEvent("ronflex:recieveclientsidevetement", xPlayer.source, ClothesPlayer[xPlayer.identifier])
                    else
                        xPlayer.showNotification('Erreur: Impossible de déposer votre tenue.')
                    end
                end)
            end
        else
            DropPlayer(source, 'Mhh c\'est chaud c\'que t\'essaie de faire') -- Tentative d'accès non autorisé
        end
    else
        xPlayer.showNotification('Erreur: Tenue non trouvée.')
    end
end)



RegisterNetEvent("RecieveVetement", function()
    local xPlayer = ESX.GetPlayerFromId(source)
    if not ClothesPlayer[xPlayer.identifier] then 
        ClothesPlayer[xPlayer.identifier] = {}
        TriggerClientEvent("ronflex:recieveclientsidevetement", xPlayer.source, nil)
    else
        TriggerClientEvent("ronflex:recieveclientsidevetement", xPlayer.source, ClothesPlayer[xPlayer.identifier])
    end
end)

ESX.RegisterServerCallback("ronflex:cbmoneytenue", function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local Account = xPlayer.getAccount('money').money >= 750 and 'money' or xPlayer.getAccount('bank').money >= 750 and 'bank' or 'nomoney'
    if Account == "nomoney" then 
        cb(false)
    else
        cb(true)
        xPlayer.removeAccountMoney('money', 500)
    end
end)