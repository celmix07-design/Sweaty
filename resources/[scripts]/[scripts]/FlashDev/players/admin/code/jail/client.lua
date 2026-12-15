local jailCoords = vector3(-2178.37, 5190.43, 15.99)
local jailExitCoords = vector3(429.3, -975.3, 30.7)
local maxDistance = 100

local jail = {
    open = false,
    isInJail = false
}

-- Anti-triche et restrictions
Citizen.CreateThread(function()
    while true do
        Wait(0)
        if jail.isInJail then
            -- Désactiver les dégâts
            SetEntityCanBeDamaged(PlayerPedId(), false)
            SetPlayerCanDoDriveBy(PlayerId(), false)
            DisablePlayerFiring(PlayerId(), true)
            DisableControlAction(0, 140, true) -- Désactive les coups de poing
            DisableControlAction(0, 141, true) -- Désactive les coups de pied
            DisableControlAction(0, 142, true) -- Désactive les coups de tête
            
            -- Empêcher le spawn de véhicules
            DisableControlAction(0, 75, true) -- Désactive la touche F pour sortir du véhicule
            
            -- Bloquer la touche TAB
            DisableControlAction(0, 37, true) -- 37 est le code pour TAB
            
            -- Vérifier si le joueur est dans un véhicule
            if IsPedInAnyVehicle(PlayerPedId(), false) then
                DeleteEntity(GetVehiclePedIsIn(PlayerPedId(), false))
                TriggerServerEvent('flashdev:jail:cheatAttempt', 'vehicle_spawn')
            end
            
            -- Vérifier la position et la santé
            local health = GetEntityHealth(PlayerPedId())
            if health > 200 then
                SetEntityHealth(PlayerPedId(), 200)
                TriggerServerEvent('flashdev:jail:cheatAttempt', 'health_cheat')
            end
        end
    end
end)

-- Vérification initiale du statut jail
Citizen.CreateThread(function()
    while true do
        Wait(0)
        if NetworkIsPlayerActive(PlayerId()) then
            Callback.triggerServerCallback('flashdev:getJail', function(data)
                if data and data[1] and data[1].time then
                    openjailMenu(data[1])
                end
            end)
            break
        end
    end
end)

mainMenujail = RageUI.CreateMenu('Jail', 'MENU DE PRISON')
mainMenujail.Closable = false

RegisterNetEvent('flashdev:SendClientToJail')
AddEventHandler('flashdev:SendClientToJail', function(data)
    if data then
        jail.isInJail = true
        SetEntityCoords(PlayerPedId(), 
            jailCoords.x,
            jailCoords.y,
            jailCoords.z
        )
        openjailMenu(data)
    end
end)

local time = 0

function boolCountjailTime(timeGet)
    if not timeGet then return end
    time = tonumber(timeGet)
    if not time then return end

    CreateThread(function()
        while jail.open and time > 0 do
            Wait(60000) -- Attendre 60 secondes (1 minute)
            if time <= 0 then
                jail.open = false
                TriggerServerEvent('flashdev:finishjailTime')
            else
                time = time - 1
                TriggerServerEvent('flashdev:updatejailTime')
            end
        end
    end)
end

RegisterNetEvent('flashdev:finishjailTime')
AddEventHandler('flashdev:finishjailTime', function()
    jail.open = false
    jail.isInJail = false
    
    -- Réactiver les contrôles
    SetEntityCanBeDamaged(PlayerPedId(), true)
    SetPlayerCanDoDriveBy(PlayerId(), true)
    
    -- Téléporter le joueur au point de sortie
    SetEntityCoords(PlayerPedId(), 
        jailExitCoords.x,
        jailExitCoords.y,
        jailExitCoords.z
    )
    
    RageUI.CloseAll()
    
    if flashdevConfig.GiveVehicleOnExit then
        Wait(1000)
        flashdevHelper:spawnVehicle(flashdevConfig.GiveVehicleOnExit)
    end
end)

RegisterNetEvent('flashdev:UnJailPlayer')
AddEventHandler('flashdev:UnJailPlayer', function()
    jail.isInJail = false
    jail.open = false
    
    -- Réactiver la touche TAB
    EnableControlAction(0, 37, true)
    
    -- Si le joueur est dans un véhicule, le supprimer
    if IsPedInAnyVehicle(PlayerPedId(), false) then
        DeleteEntity(GetVehiclePedIsIn(PlayerPedId(), false))
    end
    
    SetEntityCoords(PlayerPedId(), 
        jailExitCoords.x,
        jailExitCoords.y,
        jailExitCoords.z
    )
end)

function DrawTextBottom(text, scale, r, g, b, a, yPos)
    SetTextFont(0)
    SetTextProportional(1)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextDropShadow(10, 0, 0, 0, 255)
    SetTextOutline()
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextCentre(1)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(0.5, yPos or 0.90)
end

function padWithZero(value)
    return value < 10 and "0" .. tostring(value) or tostring(value)
end

function openjailMenu(data)
    if not data or not data.time then return end
    
    jail.open = true
    boolCountjailTime(tonumber(data.time))

    CreateThread(function()
        while jail.open do
            Wait(0)
            
            -- Vérifier si le joueur quitte la zone de prison
            local playerPos = GetEntityCoords(PlayerPedId())
            if #(playerPos - jailCoords) > maxDistance then
                SetEntityCoords(PlayerPedId(), 
                    jailCoords.x,
                    jailCoords.y,
                    jailCoords.z
                )
            end

            -- Convertir le temps restant
            local days, hours, minutes = convertToDaysHoursMinutes(time)

            -- Afficher le temps restant
            local jailTextLine1 = "Temps restant en jail : " .. padWithZero(days) .. " jours"
            local jailTextLine2 = padWithZero(hours) .. " heures et " .. padWithZero(minutes) .. " minutes"
            
            -- Afficher la raison
            if data.raison then
                local jailTextLine3 = "Raison : " .. data.raison
                DrawTextBottom(jailTextLine3, 0.4, 255, 255, 255, 255, 0.96)
            end

            DrawTextBottom(jailTextLine1, 0.5, 255, 255, 255, 255)
            DrawTextBottom(jailTextLine2, 0.5, 255, 255, 255, 255, 0.94)
        end
    end)
end

function convertToDaysHoursMinutes(totalMinutes)
    if not totalMinutes then return 0, 0, 0 end
    totalMinutes = tonumber(totalMinutes)
    if not totalMinutes then return 0, 0, 0 end
    
    local days = math.floor(totalMinutes / 1440)
    local hours = math.floor((totalMinutes % 1440) / 60)
    local minutes = totalMinutes % 60
    return days, hours, minutes
end

-- Vérifier le statut de jail à la connexion
RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    TriggerServerEvent('flashdev:checkJailStatus')
end)

-- Vérifier le statut de jail au spawn
AddEventHandler('playerSpawned', function()
    TriggerServerEvent('flashdev:checkJailStatus')
end)
