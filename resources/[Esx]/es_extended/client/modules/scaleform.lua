Citizen.CreateThread(function()
    local isDead = false
    local respawnTime = 600 -- Temps de respawn en secondes (10 minutes)
    local respawnTimer = 0
    local respawnCoords = vector3(200.0, 200.0, 200.0)  -- Coordonnées de respawn (à modifier selon votre préférence)

    while true do
        Citizen.Wait(0)
        local letSleep = 0
        local player = PlayerId()

        if NetworkIsPlayerActive(player) then
            local playerPed = PlayerPedId()

            if IsPedFatallyInjured(playerPed) and not isDead then
                letSleep = false
                isDead = true
                respawnTimer = respawnTime  -- Initialiser le timer de respawn

                local killerEntity, deathCause = GetPedSourceOfDeath(playerPed), GetPedCauseOfDeath(playerPed)
                local killerClientId = NetworkGetPlayerIndexFromPed(killerEntity)

                if killerEntity ~= playerPed and killerClientId and NetworkIsPlayerActive(killerClientId) then
                    PlayerKilledByPlayer(GetPlayerServerId(killerClientId), killerClientId, deathCause)
                else
                    PlayerKilled(deathCause)
                end
            elseif not IsPedFatallyInjured(playerPed) and isDead then
                letSleep = false
                isDead = false
                respawnTimer = 0  -- Réinitialiser le timer si le joueur n'est plus mort
            end

            -- Gérer le compte à rebours pour le respawn uniquement si le joueur est mort
            if isDead then
                if respawnTimer > 0 then
                    respawnTimer = respawnTimer - 1  -- Décrémenter le timer chaque seconde
                    DisplayRespawnTimer(respawnTimer)  -- Afficher le timer à l'écran
                elseif respawnTimer <= 0 then
                    -- Respawn et téléportation du joueur
                    RespawnPlayer(playerPed, respawnCoords)
                    isDead = false  -- Réinitialiser l'état du joueur après respawn
                end
            end
        end
        if letSleep then
            Citizen.Wait(1000)
        end
    end
end)

function PlayerKilledByPlayer(killerServerId, killerClientId, deathCause)
    local victimCoords = GetEntityCoords(PlayerPedId())
    local killerCoords = GetEntityCoords(GetPlayerPed(killerClientId))
    local distance = #(victimCoords - killerCoords)

    local data = {
        victimCoords = {x = ESX.Math.Round(victimCoords.x, 1), y = ESX.Math.Round(victimCoords.y, 1), z = ESX.Math.Round(victimCoords.z, 1)},
        killerCoords = {x = ESX.Math.Round(killerCoords.x, 1), y = ESX.Math.Round(killerCoords.y, 1), z = ESX.Math.Round(killerCoords.z, 1)},

        killedByPlayer = true,
        deathCause = deathCause,
        distance = ESX.Math.Round(distance, 1),

        killerServerId = killerServerId,
        killerClientId = killerClientId
    }

    TriggerEvent('esx:onPlayerDeath', data)
    TriggerServerEvent('esx:onPlayerDeath', data)
end

function PlayerKilled(deathCause)
    local playerPed = PlayerPedId()
    local victimCoords = GetEntityCoords(playerPed)

    local data = {
        victimCoords = {x = ESX.Math.Round(victimCoords.x, 1), y = ESX.Math.Round(victimCoords.y, 1), z = ESX.Math.Round(victimCoords.z, 1)},

        killedByPlayer = false,
        deathCause = deathCause
    }

    TriggerEvent('esx:onPlayerDeath', data)
    TriggerServerEvent('esx:onPlayerDeath', data)
end

-- Affiche le timer de respawn à l'écran
function DisplayRespawnTimer(time)
    local minutes = math.floor(time / 60)
    local seconds = time % 60
    local timeText = string.format("Temps avant le respawn: %02d:%02d", minutes, seconds)
    
    SetTextFont(4)
    SetTextProportional(true)
    SetTextScale(0.5, 0.5)
    SetTextColour(255, 255, 255, 255)
    SetTextOutline()
    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(timeText)
    EndTextCommandDisplayText(0.5, 0.9)  -- Affiche au centre de l'écran
end

-- Respawn le joueur et téléporte à un point
function RespawnPlayer(playerPed, coords)
    -- Réinitialiser la santé du joueur
    SetEntityHealth(playerPed, GetEntityMaxHealth(playerPed))

    -- Téléporter le joueur au point de respawn
    SetEntityCoords(playerPed, coords.x, coords.y, coords.z, false, false, false, true)
    SetEntityInvincible(playerPed, false)  -- Retirer l'invincibilité
    ClearPedTasksImmediately(playerPed)  -- Effacer les actions du joueur
end