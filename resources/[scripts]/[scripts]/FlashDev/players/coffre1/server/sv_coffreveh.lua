ESX = exports["es_extended"]:getSharedObject()
VehCoffre = {}
local OwnerVeh = {}
CoffreLoad = false 
CoffreLoadNumber = 0
CreateThread(function()
    MySQL.Async.fetchAll("SELECT * FROM coffre_veh", {}, function(result)
        for k, v in pairs(result) do 
            CoffreLoadNumber = CoffreLoadNumber +1
            local InfoVeh = json.decode(v.info)
            if not VehCoffre[InfoVeh.plate] then 
                VehCoffre[InfoVeh.plate] = {}
                VehCoffre[InfoVeh.plate].id = v.id
                VehCoffre[InfoVeh.plate].infos = InfoVeh
                v.data = json.decode(v.data)
                if v.data ~= nil then 
                    if v.data["items"] ~= nil then 
                        VehCoffre[InfoVeh.plate].data = v.data 
                    else
                        VehCoffre[InfoVeh.plate].data = v.data 
                        VehCoffre[InfoVeh.plate].data["weapons"] = {}
                    end
                else
                    VehCoffre[InfoVeh.plate].data = {
                        ["weapons"] = {},
                        ["items"] = {},
                        ['accounts'] = {
                            money = 0,
                            black_money = 0
                        },
                    }
                end
            end
        end
        CoffreLoad = true 
        print("Ajout de "..CoffreLoadNumber.." coffre de véhicule dans le cache du serveur", "Coffre Véhicule")
    end)   

    MySQL.Async.fetchAll("SELECT * FROM owned_vehicles", {}, function(result)
        for k, v in pairs(result) do 
            if not OwnerVeh[v.plate] then 
                OwnerVeh[v.plate] = {}
                OwnerVeh[v.plate].plate = v.plate 
                OwnerVeh[v.plate].owner = v.owner 
            end
        end
    end)
end)

RegisterNetEvent("ronflex:recievecoffrevehserverside")
AddEventHandler("ronflex:recievecoffrevehserverside", function(plate)
    if VehCoffre[plate] then 
        TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate] )
    else
        return
    end
end)

CreateThread(function()
    while not CoffreLoad do 
        Wait(1)
    end
    local CunterSave = 0
    while true do 
        for k, v in pairs(VehCoffre) do 
            MySQL.Sync.execute("UPDATE coffre_veh set info = @info, data = @data WHERE id = @id", {
                ["@id"] = v.id,
                ["@info"] = json.encode(v.infos),
                ["@data"] = json.encode(v.data)
            })
        end
        CunterSave = CunterSave + 1
        Wait(10*60000)
        print("[^4"..CunterSave.."^0] Save de coffre de véhicule effecutée !", "^2Coffre Save^0")
    end
end)

RegisterCommand("savecoffreveh", function(source)
    if source == 0 then 
        for k, v in pairs(VehCoffre) do 
            MySQL.Sync.execute("UPDATE coffre_veh set info = @info, data = @data WHERE id = @id", {
                ["@id"] = v.id,
                ["@info"] = json.encode(v.infos),
                ["@data"] = json.encode(v.data)
            })
        end
        print("LES COFFRES DES VEHICULES ONT ETE SAVE CORRECTEMENT !")
    else
        return
    end
end)

CreateVehToBdd = function(plate, class)
    local xPlayer = ESX.GetPlayerFromId(source)
    local NewId = math.random(0, 9999999)
    local Infos = {
        plate = plate,
        maxweight = WeightWeh[class],
        weight = 0
    }
    VehCoffre[plate] = {}
    VehCoffre[plate].plate = plate 
    VehCoffre[plate].id = NewId 
    VehCoffre[plate].infos = Infos 
    VehCoffre[plate].data = {
        ["weapons"] = {},
        ["items"] = {},
        ['accounts'] = {
            money = 0,
            black_money = 0
        },
    }
    MySQL.Async.execute("INSERT INTO coffre_veh (info, id) VALUES (@info, @id)", {
        ["@info"] = json.encode(Infos),
        ["@id"] = NewId
    })
    return true 
end



RegisterNetEvent("ronflex:actionsitemveh", function(plate, class, action, count, name)
    local xPlayer = ESX.GetPlayerFromId(source)
    local VerifExistPlate = VehCoffre[plate] ~= nil and true or false 
    local VehNoOwner = OwnerVeh[plate] ~= nil and true or false 
    if VehNoOwner then 
        if xPlayer.identifier == OwnerVeh[plate].owner then 
            OwnerofVeh = true 
        else
            OwnerofVeh = false 
        end
    end

    local InfoItem = xPlayer.getInventoryItem(name)
    if action == "deposit" then 
        if OwnerofVeh == false then 
            xPlayer.showNotification("Vous ne pouvez pas déposer d'item dans le coffre de ce véhicule")
            return
        end
        if InfoItem.count >= tonumber(count) then 
            if not VerifExistPlate then 
                local CreateVeh = CreateVehToBdd(plate, class)
                if CreateVeh then 
                    local VerifWeigt = tonumber(VehCoffre[plate].infos.weight) + tonumber(InfoItem.weight*count) <= VehCoffre[plate].infos.maxweight and true or false 
                    if VerifWeigt then 
                        VehCoffre[plate].data["items"][InfoItem.name] = {}
                        VehCoffre[plate].data["items"][InfoItem.name].name = InfoItem.name 
                        VehCoffre[plate].data["items"][InfoItem.name].label = InfoItem.label 
                        VehCoffre[plate].data["items"][InfoItem.name].weight = tonumber(InfoItem.weight*count)
                        VehCoffre[plate].data["items"][InfoItem.name].count = tonumber(count)
                        VehCoffre[plate].infos.weight = tonumber(VehCoffre[plate].infos.weight) + tonumber(InfoItem.weight*count)
                        xPlayer.removeInventoryItem(name, count)
                        xPlayer.showNotification("Vous venez de déposé ~b~x"..count.." "..InfoItem.label.."~s~ dans le coffre du véhicule")
                        TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])
                    else
                        xPlayer.showNotification("Le coffre ne dispose pas d'asser de place pour déposer autant de ~b~"..InfoItem.label)
                    end
                end
            else
                local VerifWeigt = tonumber(VehCoffre[plate].infos.weight) + tonumber(InfoItem.weight*count) <= VehCoffre[plate].infos.maxweight and true or false 
                if VerifWeigt then 
                    if VehCoffre[plate].data["items"][InfoItem.name] then 
                        VehCoffre[plate].data["items"][InfoItem.name].weight = VehCoffre[plate].data["items"][InfoItem.name].weight + tonumber(InfoItem.weight*count)
                        VehCoffre[plate].data["items"][InfoItem.name].count = VehCoffre[plate].data["items"][InfoItem.name].count + tonumber(count)
                        VehCoffre[plate].infos.weight = tonumber(VehCoffre[plate].infos.weight) + tonumber(InfoItem.weight*count)
                    else
                        VehCoffre[plate].data["items"][InfoItem.name] = {}
                        VehCoffre[plate].data["items"][InfoItem.name].name = InfoItem.name 
                        VehCoffre[plate].data["items"][InfoItem.name].label = InfoItem.label 
                        VehCoffre[plate].data["items"][InfoItem.name].weight = tonumber(InfoItem.weight*count)
                        VehCoffre[plate].data["items"][InfoItem.name].count = tonumber(count)
                        VehCoffre[plate].infos.weight = tonumber(VehCoffre[plate].infos.weight) + tonumber(InfoItem.weight*count)
                        xPlayer.showNotification("Vous venez de déposé ~b~x"..count.." "..InfoItem.label.."~s~ dans le coffre du véhicule")
                    end
                    xPlayer.removeInventoryItem(name, count)
                    xPlayer.showNotification("Vous venez de déposé ~b~x"..count.." "..InfoItem.label.."~s~ dans le coffre du véhicule")
                    TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])
                else
                    xPlayer.showNotification("Le coffre ne dispose pas d'asser de place pour déposer autant de ~b~"..InfoItem.label)
                end
            end
        else
            DropPlayer(source, "Tentative de Cheat" )
        end
    elseif action == "remove" then 
        if OwnerofVeh == false then 
            xPlayer.showNotification("Vous ne pouvez pas retirer d'item dans le coffre de ce véhicule")
            return
        end
        if xPlayer.canCarryItem(InfoItem.name, count) then 
            if VehCoffre[plate].data["items"][InfoItem.name] ~= nil then 
                if VehCoffre[plate].data["items"][InfoItem.name].count >= tonumber(count) then 
                    VehCoffre[plate].data["items"][InfoItem.name].count = VehCoffre[plate].data["items"][InfoItem.name].count - tonumber(count)
                    VehCoffre[plate].data["items"][InfoItem.name].weight = VehCoffre[plate].data["items"][InfoItem.name].weight - tonumber(InfoItem.weight*count)
                    VehCoffre[plate].infos.weight = tonumber(VehCoffre[plate].infos.weight) - tonumber(InfoItem.weight*count)
                    xPlayer.showNotification("Vous venez de retiré ~g~x"..count.." "..InfoItem.label.."~s~ du coffre du véhicule")
                    xPlayer.addInventoryItem(InfoItem.name, count)
                  
                    if VehCoffre[plate].data["items"][InfoItem.name].count == 0 then 
                        VehCoffre[plate].data["items"][InfoItem.name] = nil 
                    end
                    TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])
                else
                    DropPlayer(source, "Tentative de Cheat" )
                end
            else
                DropPlayer(source, "Tentative de Cheat" )
            end
        else
            xPlayer.showNotification("Vous êtes trop lourd !")
        end
    end
end)

RegisterNetEvent("ronflex:actionsweaponsveh", function(plate, class, action, name, ammo, label, id)
    local xPlayer = ESX.GetPlayerFromId(source)
    local VerifExistPlate = VehCoffre[plate] ~= nil
    local VehNoOwner = OwnerVeh[plate] ~= nil
    local OwnerofVeh = false

    -- Vérifier si le joueur est propriétaire du véhicule
    if VehNoOwner and xPlayer.identifier == OwnerVeh[plate].owner then 
        OwnerofVeh = true
    end

    -- Debug: Afficher l'identifiant du joueur
    print("Player ID: " .. xPlayer.identifier)

    -- Vérifier l'inventaire du joueur
    local hasWeapon = false
    for i = 1, #xPlayer.inventory, 1 do
        if xPlayer.inventory[i].name == name then
            hasWeapon = true
            break
        end
    end

    -- Afficher un message si l'arme n'est pas trouvée dans l'inventaire
    if not hasWeapon then
        print("L'arme " .. name .. " n'est pas dans l'inventaire du joueur.")
    end

    if action == "deposit" then 


        -- Vérifier si l'arme est dans l'inventaire du joueur
        if hasWeapon then 
            if not VerifExistPlate then 
                local CreateVeh = CreateVehToBdd(plate, class)
                if not CreateVeh then
                    xPlayer.showNotification("Erreur lors de la création du coffre du véhicule.")
                    return
                end
            end

            -- Vérifier si l'arme est autorisée à être déposée
            if WeaponWeight[name] == nil then 
                xPlayer.showNotification("Vous ne pouvez pas déposer cette arme dans le coffre de ce véhicule")
                return
            end

            -- Calcul du poids
            local currentWeight = tonumber(VehCoffre[plate].infos.weight)
            local maxWeight = WeightWeh[class]
            local weaponWeight = tonumber(WeaponWeight[name])

            -- Vérifier la capacité restante du coffre
            if currentWeight + weaponWeight > maxWeight then
                xPlayer.showNotification("Le coffre ne dispose pas d'assez de place pour déposer ~b~"..label)
                return
            end

            -- Ajouter l'arme au coffre
            if not VehCoffre[plate].data["weapons"][name] then
                VehCoffre[plate].data["weapons"][name] = {
                    name = name,
                    ammo = ammo,
                    label = label,
                    weight = weaponWeight,
                    count = 1
                }
            else
                VehCoffre[plate].data["weapons"][name].count = VehCoffre[plate].data["weapons"][name].count + 1
                VehCoffre[plate].data["weapons"][name].weight = VehCoffre[plate].data["weapons"][name].weight + weaponWeight
            end

            VehCoffre[plate].infos.weight = currentWeight + weaponWeight
            xPlayer.removeWeapon(name)
            xPlayer.showNotification("Vous venez de déposer ~b~x1 "..label.."~s~ dans le coffre du véhicule")
            TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])
        else
            xPlayer.showNotification("Vous ne possédez pas cette arme ou elle est invalide.")
        end
    elseif action == "remove" then 


        -- Vérifier si l'arme existe dans le coffre
        local weaponData = VehCoffre[plate].data["weapons"][name]
        if weaponData and weaponData.count >= 1 then 
            weaponData.count = weaponData.count - 1
            weaponData.weight = weaponData.weight - WeaponWeight[name]
            VehCoffre[plate].infos.weight = VehCoffre[plate].infos.weight - WeaponWeight[name]
            
            xPlayer.addWeapon(name, weaponData.ammo)
            xPlayer.showNotification("Vous venez de retirer ~g~x1 "..label.."~s~ du coffre du véhicule")

            if weaponData.count == 0 then 
                VehCoffre[plate].data["weapons"][name] = nil 
            end

            TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])
        else
            xPlayer.showNotification("Cette arme n'existe pas dans le coffre ou vous tentez de tricher.")
        end
    end
end)







RegisterNetEvent("ronflex:actionsargentveh", function(plate, class, action, count, typee)
    local xPlayer = ESX.GetPlayerFromId(source)
    local VerifExistPlate = VehCoffre[plate] ~= nil and true or false 
    local VehNoOwner = OwnerVeh[plate] ~= nil and true or false 
    if VehNoOwner then 
        if xPlayer.identifier == OwnerVeh[plate].owner then 
            OwnerofVeh = true 
        else
            OwnerofVeh = false 
        end
    end
    if action == "deposit" then 
        if OwnerofVeh == false then 
            xPlayer.showNotification("Vous ne pouvez pas déposer d'item dans le coffre de ce véhicule")
            return
        end
        if xPlayer.getAccount(typee).money >= tonumber(count) then 
            if not VerifExistPlate then 
                local CreateVeh = CreateVehToBdd(plate, class)
                if CreateVeh then 
                    if VehCoffre[plate].data["accounts"][typee] then 
                        VehCoffre[plate].data["accounts"][typee] = VehCoffre[plate].data["accounts"][typee] + tonumber(count)
                    end
                    xPlayer.removeAccountMoney(typee, count)
                    xPlayer.showNotification("Vous venez de déposé ~b~ "..count.." $~s~ dans le coffre du véhicule")
                    TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])
                end
            else
                if VehCoffre[plate].data["accounts"][typee] then 
                    VehCoffre[plate].data["accounts"][typee] = VehCoffre[plate].data["accounts"][typee] + tonumber(count)
                end
                xPlayer.removeAccountMoney(typee, count)
                xPlayer.showNotification("Vous venez de déposé ~b~ "..count.." $~s~ dans le coffre du véhicule")
                TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])    
            end
        else
            xPlayer.showNotification("Vous n'avez pas les fonds nécéssaire pour faire cela")
        end
    elseif action == "remove" then 
        if OwnerofVeh == false then 
            xPlayer.showNotification("Vous ne pouvez pas retirer d'item dans le coffre de ce véhicule")
            return
        end
        if VehCoffre[plate].data["accounts"][typee] >= tonumber(count) then 
            VehCoffre[plate].data["accounts"][typee] = VehCoffre[plate].data["accounts"][typee] - tonumber(count)
            if VehCoffre[plate].data["accounts"][typee] == 0 then 
                VehCoffre[plate].data["accounts"][typee] = 0
            end
            xPlayer.addAccountMoney(typee, count)
            xPlayer.showNotification("Vous venez de retiré ~b~"..count.." $~s~ dans le coffre du véhicule")
            TriggerClientEvent("ronflex:recievecoffrevehclientside", source, VehCoffre[plate])    
        else
            DropPlayer(source, "Tentative de Cheat" )
        end
       
    end
end)