--[[
    Fichier: CVehicles.lua
    Description: Gestion côté client des véhicules de la boutique
    Auteur: Cascade
    Date: 19/03/2025
]]--

ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local LastVeh = nil
local InVehicle = false

local index = {
    list = 1
}

local Button = 1

local Action = {
    '~p~Visualiser~s~',
    '~g~Acheter~s~'
}

function OpenBoutiqueVehicles(aCoins)
    local BoutiqueSub = RageUI.CreateMenu('Véhicules', "Voici notre Catalogue")
    local lastPos = GetEntityCoords(PlayerPedId())
    local rot = 1.0
    SetEntityCoords(PlayerPedId(), vector3(-75.063827514648,-826.48791503906,329.72653198242))
    SetEntityHeading(PlayerPedId(), 346.431)
    TriggerServerEvent('BoutiqueBucket:SetEntitySourceBucket', true)
    RageUI.Visible(BoutiqueSub, not RageUI.Visible(BoutiqueSub))

    while BoutiqueSub do
        Citizen.Wait(5)
        RageUI.IsVisible(BoutiqueSub, function()
            for k,v in pairs(BoutiqueVehicles) do
                -- Vérifier que v.model et v.price sont définis
                if v.model and v.price then
                    RageUI.List(v.label..' • ~p~'..v.price.. '~s~', Action, index.list, nil, {}, true, {
                        onActive = function()
                            FreezeEntityPosition(PlayerPedId(), true)
                            SetEntityVisible(PlayerPedId(), false, 0)
                            SetWeatherTypeNow('EXTRASUNNY')
                            NetworkOverrideClockTime(4, 0, 0)
                            SetFollowPedCamViewMode(4)
                            if LastVeh ~= nil then
                                rot = rot + 0.10
                                SetEntityHeading(LastVeh, rot)
                            end
                        end,
                        onListChange = function(Index, Item)
                            index.list = Index
                            Button = Index
                        end,
                        onSelected = function()
                            if Button == 1 then
                                -- Spawning Vehicle
                                if ESX.Game.IsSpawnPointClear(vector3(-75.160865783691,-819.11956787109,326.17510986328), 155) then
                                    ESX.Game.SpawnVehicle(v.model, vector3(-75.160865783691,-819.11956787109,326.17510986328), 155.858, function(vehicle)
                                        LastVeh = vehicle
                                        FreezeEntityPosition(vehicle, true)
                                        SetVehicleDoorsLocked(vehicle, 2)
                                        SetEntityInvincible(vehicle, true)
                                        SetVehicleFixed(vehicle)
                                        SetVehicleDirtLevel(vehicle, 0.0)
                                        SetVehicleEngineOn(vehicle, true, true, true)
                                        SetVehicleLights(vehicle, 2)
                                        SetVehicleCustomPrimaryColour(vehicle, 33,33,33)
                                        SetVehicleCustomSecondaryColour(vehicle, 33,33,33)
                                    end)
                                else
                                    DeleteEntity(LastVeh)
                                    ESX.Game.SpawnVehicle(v.model, vector3(-75.16219, -819.2629, 325.1755), 355.858, function(vehicle)
                                        LastVeh = vehicle
                                        FreezeEntityPosition(vehicle, true)
                                        SetVehicleDoorsLocked(vehicle, 2)
                                        SetEntityInvincible(vehicle, true)
                                        SetVehicleFixed(vehicle)
                                        SetVehicleDirtLevel(vehicle, 0.0)
                                        SetVehicleEngineOn(vehicle, true, true, true)
                                        SetVehicleLights(vehicle, 2)
                                        SetVehicleCustomPrimaryColour(vehicle, 33,33,33)
                                        SetVehicleCustomSecondaryColour(vehicle, 33,33,33)
                                    end)
                                end
                            elseif Button == 2 then
                                -- Tentative d'achat
                                print("^2[BOUTIQUE CLIENT] Tentative d'achat du véhicule: " .. v.model .. " pour " .. v.price .. " points^7")
                                TriggerServerEvent('bdv:boutique:BuyVehicle', v.model, v.price, v.label)
                                RageUI.CloseAll()
                                ESX.ShowNotification("~b~Traitement de votre achat en cours...")
                            end
                        end
                    })
                else
                    print("^1[ERROR] Missing model or price for vehicle entry in BoutiqueVehicles^7")
                end
            end

        end, function()
        end)

        if not RageUI.Visible(BoutiqueSub) then
            DeleteEntity(LastVeh)
            FreezeEntityPosition(PlayerPedId(), false)
            SetEntityVisible(PlayerPedId(), true, 0)
            SetEntityCoords(PlayerPedId(), lastPos)
            SetFollowPedCamViewMode(1)
            TriggerServerEvent('BoutiqueBucket:SetEntitySourceBucket', false)
            NetworkOverrideClockTime(16, 0, 0)
            BoutiqueSub = RMenu:DeleteType('BoutiqueSub', true)
            OpenBoutique()
        end
    end
end

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

RegisterNetEvent('bdv:boutique:spawnVehicle')
AddEventHandler('bdv:boutique:spawnVehicle', function(model, plate)
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    
    -- Debug: Afficher les informations reçues
    print("Spawning vehicle: " .. model .. " with plate: " .. plate)
    
    Citizen.Wait(500)
    
    local spawnCoords = coords
    if ESX.Game.IsSpawnPointClear(coords, 5.0) == false then
        spawnCoords = vector3(coords.x + 5.0, coords.y + 5.0, coords.z)
    end
    
    ESX.Game.SpawnVehicle(model, spawnCoords, 0.0, function(vehicle)
        if DoesEntityExist(vehicle) then
            -- Debug: Véhicule créé avec succès
            print("Vehicle spawned successfully with ID: " .. vehicle)
            
            SetEntityAsMissionEntity(vehicle, true, true)
            SetVehicleNumberPlateText(vehicle, plate)
            SetVehicleEngineOn(vehicle, true, true, false)
            SetVehicleDirtLevel(vehicle, 0.0)
            
            TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
            
            Citizen.Wait(1000)
            
            local vehicleProps = ESX.Game.GetVehicleProperties(vehicle)
            vehicleProps.plate = plate
            
            print("Vehicle properties prepared, sending to server")
            print("Model: " .. model .. ", Hash: " .. vehicleProps.model)
            
            TriggerServerEvent('bdv:boutique:setVehicleOwned', vehicleProps)
            
            ESX.ShowNotification('~g~Votre véhicule a été livré!')
            ESX.ShowNotification('~b~Le véhicule a également été ajouté à votre garage')
        else
            -- Debug: Échec de création du véhicule
            print("Failed to spawn vehicle: " .. model)
            ESX.ShowNotification('~r~Erreur lors de la création du véhicule')
        end
    end)
end)

-- Ajouter un test d'événement
Citizen.CreateThread(function()
    Citizen.Wait(5000)
    
    print("^3[BOUTIQUE CLIENT] Test d'envoi d'événement au serveur...^7")
    TriggerServerEvent('bdv:boutique:TestEventFromClient', "Test de communication client-serveur")
    
    Citizen.Wait(1000)
    print("^3[BOUTIQUE CLIENT] Test d'envoi d'événement simple...^7")
    TriggerServerEvent('bdv:boutique:TestSimple')
    
    Citizen.Wait(1000)
    print("^3[BOUTIQUE CLIENT] Test d'envoi d'événement d'achat (nouveau)...^7")
end)