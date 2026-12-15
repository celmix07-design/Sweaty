local load = true
local isRolling = false
local roueSpawn = false
local AntiSpamRoue = false

local tb = {}
local baseCoords = 29.8
local groundCoords = 29.392116928101

-- Table des récompenses par défaut (sera remplacée par les données du serveur)
local rewards = {
    [1] = {name = "Véhicule", type = "vehicle", value = "DB204sBlackHorse", label = "BlackHorse"},
    [2] = {name = "Argent", type = "money", value = 50000, label = "50,000$"},
    [3] = {name = "Argent", type = "money", value = 25000, label = "25,000$"},
    [4] = {name = "Argent", type = "money", value = 10000, label = "10,000$"},
    [5] = {name = "Argent", type = "money", value = 5000, label = "5,000$"},
    [6] = {name = "Arme", type = "weapon", value = "WEAPON_PISTOL", label = "Pistolet"},
    [7] = {name = "Item", type = "item", value = "bread", label = "Pain", count = 10},
    [8] = {name = "Item", type = "item", value = "water", label = "Eau", count = 10},
    [9] = {name = "Item", type = "item", value = "bandage", label = "Bandage", count = 5},
    [10] = {name = "Argent", type = "money", value = 1000, label = "1,000$"},
    [11] = {name = "Rien", type = "nothing", value = 0, label = "Rien"},
    [12] = {name = "Argent", type = "money", value = 2000, label = "2,000$"},
    [13] = {name = "Argent", type = "money", value = 3000, label = "3,000$"},
    [14] = {name = "Item", type = "item", value = "lockpick", label = "Crochet", count = 3},
    [15] = {name = "Item", type = "item", value = "repairkit", label = "Kit de réparation", count = 2},
    [16] = {name = "Argent", type = "money", value = 15000, label = "15,000$"},
    [17] = {name = "XP", type = "xp", value = 500, label = "500 XP"},
    [18] = {name = "XP", type = "xp", value = 1000, label = "1000 XP"},
    [19] = {name = "VIP", type = "vip", value = 7, label = "VIP 7 jours"},
    [20] = {name = "Argent", type = "money", value = 100000, label = "100,000$"}
}

-- Événement pour synchroniser les récompenses avec le serveur
RegisterNetEvent('roue:syncRewards')
AddEventHandler('roue:syncRewards', function(serverRewards)
    if serverRewards and type(serverRewards) == "table" then
        rewards = serverRewards
        print("Récompenses de la roue synchronisées avec le serveur: " .. #serverRewards .. " récompenses.")
        
        -- Mettre à jour le modèle du véhicule si nécessaire
        if rewards[1] and rewards[1].type == "vehicle" then
            currentVehicleRewardModel = rewards[1].value
            
            -- Si la roue est déjà générée, mettre à jour le véhicule
            if roueSpawn and veh then
                DeleteEntity(veh)
                
                local model = GetHashKey(currentVehicleRewardModel)
                RequestModel(model)
                while not HasModelLoaded(model) do Wait(1) end
                veh = CreateVehicle(model, vector3(226.07943725586, -877.56732177734, groundCoords + 0.2), 90.0, false, false)
                
                if veh then
                    FreezeEntityPosition(veh, true)
                    SetVehicleDoorsLocked(veh, 2)
                    SetEntityInvincible(veh, true)
                    SetVehicleFixed(veh)
                    SetVehicleDirtLevel(veh, 0.0)
                    SetVehicleEngineOn(veh, true, true, true)
                    SetVehicleLights(veh, 2)
                end
            end
        end
    end
end)

local roue, base, triangle, socle, veh = nil, nil, nil, nil, nil
local currentVehicleRewardModel = 'DBChevyCorvetteC6T'

function deleteRoue()
    if roue then DeleteEntity(roue) end
    if triangle then DeleteEntity(triangle) end
    if base then DeleteEntity(base) end
    if socle then DeleteEntity(socle) end
    if veh then DeleteEntity(veh) end
    
    roue, base, triangle, socle, veh = nil, nil, nil, nil, nil
    roueSpawn = false
end

function startSpin()
    Citizen.CreateThread(function()
        if not roue then return end
        
        -- Sélection aléatoire d'une position (1-20)
        local pos = math.random(1, 20)
        local currentRotation = GetEntityRotation(roue)
        SetEntityRotation(roue, 0.0, 0.0, 160.0, 2, true)

        local deg = 0.0
        local inc = 1.0

        -- Première étape : accélération
        for i = 1, 200 do
            if not roue then return end
            SetEntityRotation(roue, 0.0, -deg, 160.0, 2, true)
            deg = deg + inc

            if inc < 4.0 then
                inc = inc + 0.2
            end

            Citizen.Wait(5)
        end

        -- Deuxième étape : décélération jusqu'à la position finale
        local targetRotation = (360 - (pos * (360 / 20))) % 360
        while math.abs(deg % 360 - targetRotation) > 5.0 do
            if not roue then return end
            SetEntityRotation(roue, 0.0, -deg, 160.0, 2, true)
            deg = deg + inc
            inc = inc * 0.98  -- Ralentissement progressif
            Citizen.Wait(5)
        end

        -- Position finale exacte
        SetEntityRotation(roue, 0.0, -targetRotation, 160.0, 2, true)
        
        isRolling = false
        
        -- Notification de la récompense
        local reward = rewards[pos]
        ESX.ShowNotification("~g~Félicitations ! Vous avez gagné : ~y~" .. reward.label)
        
        -- Envoi au serveur pour attribution de la récompense
        TriggerServerEvent('store:RoueReward', pos)
    end)
end

function GenerateRoue()
    if roueSpawn then return end

    -- Roue
    local model = GetHashKey('vw_prop_vw_luckywheel_02a')
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(1) end
    roue = CreateObject(model, vector3(234.31323242188, -880.28216552734, (baseCoords)), false, false)
    
    -- Base
    model = GetHashKey("vw_prop_vw_luckywheel_01a")
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(1) end
    base = CreateObject(model, vector3(234.31323242188, -880.28216552734, (baseCoords-0.3)), false, false)
    
    -- Triangle
    model = GetHashKey("vw_prop_vw_jackpot_on")
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(1) end
    triangle = CreateObject(model, vector3(234.31323242188, -880.28216552734, (baseCoords+2.5)), false, false)
    
    -- Socle
    model = GetHashKey("vw_prop_vw_casino_podium_01a")
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(1) end
    socle = CreateObject(model, vector3(226.07943725586, -877.56732177734, groundCoords), false, false)

    -- Vérification que tous les objets ont été créés
    if not roue or not base or not triangle or not socle then
        deleteRoue()
        ESX.ShowNotification("~r~Erreur lors de la création de la roue")
        return
    end

    -- Définir les rotations
    SetEntityRotation(roue, 0.0, 0.0, 160.0, 2, true)
    SetEntityRotation(base, 0.0, 0.0, 160.0, 2, true)
    SetEntityRotation(triangle, 0.0, 0.0, 160.0, 2, true)

    -- Figer les objets
    FreezeEntityPosition(roue, true)
    FreezeEntityPosition(base, true)
    FreezeEntityPosition(triangle, true)
    FreezeEntityPosition(socle, true)

    -- Véhicule
    model = GetHashKey(currentVehicleRewardModel)
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(1) end
    veh = CreateVehicle(model, vector3(226.07943725586, -877.56732177734, groundCoords + 0.2), 90.0, false, false)
    
    if veh then
        FreezeEntityPosition(veh, true)
        SetVehicleDoorsLocked(veh, 2)
        SetEntityInvincible(veh, true)
        SetVehicleFixed(veh)
        SetVehicleDirtLevel(veh, 0.0)
        SetVehicleEngineOn(veh, true, true, true)
        SetVehicleLights(veh, 2)
    end

    roueSpawn = true
end

Citizen.CreateThread(function()
    local rot = 1.0
    while true do
        if roueSpawn and socle ~= nil and veh ~= nil then
            rot = rot - 0.15
            SetEntityRotation(socle, GetEntityPitch(socle), GetEntityRoll(socle), rot, 3, 1)
            SetEntityHeading(veh, rot)
        else
            Wait(2500)
        end
    Wait(5)
    end
end)

Citizen.CreateThread(function()
    while not load do 
        Wait(0)
    end
    while true do
        local basePos = vector3(236.00059509277, -880.18023681641, 30.492071151733)
        local dist = #(basePos - GetEntityCoords(ESX.PlayerData.ped))
        if roueSpawn then
            if dist > 150.0 then
                deleteRoue()
                Wait(2500)
            else
                if dist <= 2.0 and not isRolling then
                    ESX.ShowHelpNotification('~g~Roue de la Fortune ~n~~w~Appuie sur ~g~E~w~ pour tourner la roue') 
                    if IsControlJustPressed(0, 51) then
                        if not AntiSpamRoue then
                            AntiSpamRoue = true
                            Citizen.SetTimeout(5000, function()
                            AntiSpamRoue = false
                            end)
                            RequestRoueTourne()
                        else
                            ESX.ShowNotification("Veuillez attendre avant de relancer la roue")
                        end
                    end
                end
            end
        else
            if dist < 150.0 then
                GenerateRoue()
            end
            Wait(2500)
        end
        Wait(5)
    end
end)

-- Spawn automatique de la roue au démarrage
Citizen.CreateThread(function()
    while not ESX do Wait(10) end
    while not ESX.PlayerData do Wait(10) end
    
    -- Attendre que le joueur soit complètement chargé
    Wait(2000)
    
    -- Génération initiale de la roue
    GenerateRoue()
    
    -- Boucle pour maintenir la roue
    while true do
        local playerCoords = GetEntityCoords(ESX.PlayerData.ped)
        local basePos = vector3(234.31323242188, -880.28216552734, baseCoords)
        local dist = #(basePos - playerCoords)
        
        if dist <= 150.0 and not roueSpawn then
            GenerateRoue()
            Wait(1000)
        elseif dist > 150.0 and roueSpawn then
            deleteRoue()
            Wait(1000)
        end
        
        Wait(5000) -- Vérification toutes les 5 secondes
    end
end)

function RequestRoueTourne()
    local pos = GetEntityCoords(ESX.PlayerData.ped)
    local basePos = vector3(236.00059509277, -880.18023681641, 30.492071151733)
    local dist = #(basePos - pos)
    ESX.TriggerServerCallback('store:RequestRoueStart', function(response)
        if response then
            if response == "can" then
                isRolling = true

                local _lib = 'anim_casino_a@amb@casino@games@lucky7wheel@female'
                if IsPedMale(ESX.PlayerData.ped) then
                    _lib = 'anim_casino_a@amb@casino@games@lucky7wheel@male'
                end
                local lib, anim = _lib, 'enter_right_to_baseidle'
                ESX.Streaming.RequestAnimDict(lib, function()
                    TaskGoStraightToCoord(ESX.PlayerData.ped,  basePos.x, basePos.y, (baseCoords),  1.0,  -1,  107.2,  0.0)
                    local hasMoved = false
                    while not hasMoved do
                        local coords = GetEntityCoords(ESX.PlayerData.ped)
                        if coords.x >= (basePos.x - 0.01) and coords.x <= (basePos.x + 0.01) and coords.y >= (basePos.y - 0.01) and coords.y <= (basePos.y + 0.01) then
                            hasMoved = true
                        end
                        Citizen.Wait(0)
                    end
                    TaskPlayAnim(ESX.PlayerData.ped, lib, anim, 8.0, -8.0, -1, 0, 0, false, false, false)
                    TaskPlayAnim(ESX.PlayerData.ped, lib, 'armraisedidle_to_spinningidle_high', 8.0, -8.0, -1, 0, 0, false, false, false)
                    startSpin()
                end)
            elseif response == "aleardy" then
                ESX.ShowNotification('~r~Quelqu\'un est déjà entrain de tourner la roue !')
            elseif response == "limit" then
                ESX.ShowNotification('~r~Vous avez atteint votre limite quotidienne de tours !\n~w~Limite: 1 tour/jour')
            elseif response == "notfound" then
                ESX.ShowNotification('~r~Vous n\'avez pas de ticket !')
            end
        end
    end)
end

Citizen.CreateThread(function()
     local blip = AddBlipForCoord(236.00059509277, -880.18023681641, 30.492071151733)
     SetBlipSprite (blip, 681)
     SetBlipDisplay(blip, 4)
     SetBlipScale  (blip, 1.0)
     SetBlipColour (blip, 26)
     SetBlipAsShortRange(blip, true)
   
     BeginTextCommandSetBlipName("STRING")
     AddTextComponentString("Roue de la fortune")
     EndTextCommandSetBlipName(blip)
end)