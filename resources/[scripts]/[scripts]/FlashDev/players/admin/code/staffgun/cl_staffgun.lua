delGunStaffActive = false

function GetPlayerIdFromPed(id)
    local toreturn = 0
    for i = 0,900000 do
        if NetworkIsPlayerActive(i) then
            if GetPlayerPed(i) == id then
                toreturn = GetPlayerServerId(i)
                break
            end
        end
    end
    return toreturn 
end

function boolStaffGun()
    CreateThread(function()
        local result2, entity2
        while delGunStaffActive do
            SetWeaponDamageModifier(flashdevConfig.StaffGunName, 0.0)
            SetAmmoInClip(PlayerPedId(), flashdevConfig.StaffGunName, 6)
            Wait(5)
            if IsControlJustReleased(0, 24) then
                    result2, entity2 = GetEntityPlayerIsFreeAimingAt(PlayerId())
                    if entity2 ~= 0 then
                        if IsEntityAVehicle(entity2) then -- Véhicule
                            showVehicleMenu(entity2)
                        elseif IsEntityAPed(entity2) and IsPedAPlayer(entity2) then -- Joueur
                            targetPlayer = GetPlayerIdFromPed(entity2)
                            if PlayersList then
                                for k, v in pairs(PlayersList) do
                                    if v.source == targetPlayer then
                                        selectedPlayer = k
                                    end
                                end
                                if PlayersList then
                                    if open then
                                        RageUI.NextMenu = adminGestPlayer
                                    else
                                        open = false
                                        RageUI.NextMenu = adminGestPlayer
                                        OpenMenu()
                                    end
                                end
                            end
                        elseif GetVehiclePedIsIn(entity2, false) ~= 0 then
                            showVehicleMenu(GetVehiclePedIsIn(entity2, false))
                        else
                            vehmenuOpen = false
                            RageUI.CloseAll()
                            RageUI.Visible(mainMenuVeh, false)
                        end
                end
            end
        end
    end)
end

local vehmenuOpen = false
local mainMenuVeh = RageUI.CreateMenu(flashdevConfig.MenuTitle, 'MENU GESTION VEHICULE')

function showVehicleMenu(veh)
    local vehicle = veh
    local doorOptions = {"Avant gauche", "Avant droite", "Arrière gauche", "Arrière droite", "Capot", "Coffre"}
    local windowOptions = {"Fenêtre avant gauche", "Fenêtre avant droite", "Fenêtre arrière gauche", "Fenêtre arrière droite"}
    local rotationHorizontalOptions = {-45, -30, -15, 0, 15, 30, 45}  -- Rotation horizontale en degrés
    local rotationVerticalOptions = {-15, -10, -5, 0, 5, 10, 15}       -- Simulation d'inclinaison en degrés
    local selectedDoor = 1
    local selectedWindow = 1
    local selectedRotationHorizontal = 4  -- Index pour 0 degrés par défaut
    local selectedRotationVertical = 4    -- Index pour 0 degrés par défaut

    if vehmenuOpen then
        vehmenuOpen = false
        RageUI.CloseAll()
        RageUI.Visible(mainMenuVeh, false)
        Wait(10)
    end
    vehmenuOpen = true
    RageUI.Visible(mainMenuVeh, true)
    CreateThread(function()
        while vehmenuOpen do
            Wait(1)
            RageUI.IsVisible(mainMenuVeh, function()
                -- Option pour ouvrir/fermer les portes et fenêtres
                RageUI.List("Portes", doorOptions, selectedDoor, nil, {}, true, {
                    onListChange = function(index)
                        selectedDoor = index
                    end,
                    onSelected = function()
                        local doorIndex = selectedDoor - 1
                        local isOpen = GetVehicleDoorAngleRatio(vehicle, doorIndex) > 0.1
                        if isOpen then
                            SetVehicleDoorShut(vehicle, doorIndex, false)
                        else
                            SetVehicleDoorOpen(vehicle, doorIndex, false, false)
                        end
                    end
                })
                
                RageUI.List("Fenêtres", windowOptions, selectedWindow, nil, {}, true, {
                    onListChange = function(index)
                        selectedWindow = index
                    end,
                    onSelected = function()
                        local windowIndex = selectedWindow - 1
                        if IsVehicleWindowIntact(vehicle, windowIndex) then
                            RollDownWindow(vehicle, windowIndex)
                        else
                            RollUpWindow(vehicle, windowIndex)
                        end
                    end
                })

                -- Option pour tourner le véhicule en horizontal
                RageUI.List("Tourner le véhicule (Horizontal)", rotationHorizontalOptions, selectedRotationHorizontal, nil, {}, true, {
                    onListChange = function(index)
                        selectedRotationHorizontal = index
                    end,
                    onSelected = function()
                        local degrees = rotationHorizontalOptions[selectedRotationHorizontal]
                        local heading = GetEntityHeading(vehicle)
                        SetEntityHeading(vehicle, heading + degrees)
                    end
                })

                -- Simulation d'inclinaison (vertical)
                RageUI.List("Incliner le véhicule (Vertical)", rotationVerticalOptions, selectedRotationVertical, nil, {}, true, {
                    onListChange = function(index)
                        selectedRotationVertical = index
                    end,
                    onSelected = function()
                        local pitch = rotationVerticalOptions[selectedRotationVertical]
                        local currentRotation = GetEntityRotation(vehicle, 2)  -- Récupère la rotation actuelle
                        SetEntityRotation(vehicle, currentRotation.x + pitch, currentRotation.y, currentRotation.z, 2, true) -- Ajuste la rotation verticale
                    end
                })

                if flashdevHelper:getAcces(player, 'delVeh') then
                    RageUI.Button("Supprimer le véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                        onActive = function()
                            local vehiclePos = GetEntityCoords(vehicle)
                            DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 255, 0, 160, 255, true, true, p19, true)
                        end,
                        onSelected = function()
                            local confirmation = KeyboardInput('flashdevconfirm',"Etes-vous sûr de supprimer ce véhicule ? (oui/non)", "", 20)
                            if confirmation and confirmation:lower() == "oui" then
                                if DoesEntityExist(vehicle) then
                                    deleteVeh(vehicle)
                                end
                            else
                                ESX.ShowNotification("Suppression annulée.")
                            end
                        end
                    })
                else
                    RageUI.Button('Supprimer le véhicule', nil, {}, false, {})
                end
                if flashdevHelper:getAcces(player, 'repairVeh') then
                    RageUI.Button("Réparer le véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                        onActive = function()
                            local vehiclePos = GetEntityCoords(vehicle)
                            DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 255, 0, 160, 255, true, true, p19, true)
                        end,
                        onSelected = function()
                            local confirmation = KeyboardInput('flashdevconfirm',"Etes-vous sûr de vouloir réparer ce véhicule ? (oui/non)", "", 20)
                            if confirmation and confirmation:lower() == "oui" then
                                if DoesEntityExist(vehicle) then
                                    repairVeh(vehicle)
                                end
                            else
                                ESX.ShowNotification("Réparation annulée.")
                            end
                        end
                    })
                else
                    RageUI.Button('Réparer le véhicule', nil, {}, false, {})
                end
                
                if flashdevHelper:getAcces(player, 'retournerVeh') then
                    RageUI.Button("Retourner le véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                        onActive = function()
                            local playerPed = PlayerPedId()
                            local playerCoords = GetEntityCoords(playerPed)
                            local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                            local vehiclePos = GetEntityCoords(vehicle)
                            DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 255, 0, 160, 255, true, true, p19, true)
                        end,
                        onSelected = function()
                            local confirmation = KeyboardInput('flashdevconfirm',"Etes-vous sûr de vouloir retourner ce véhicule ? (oui/non)", "", 20)
                            if confirmation and confirmation:lower() == "oui" then
                                local playerPed = PlayerPedId()
                                local playerCoords = GetEntityCoords(playerPed)
                                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                                --local modelName = KeyboardInput('flashdevPlate', "Veuillez entrer la plaque~s~ du véhicule", '', 8)
                
                                if DoesEntityExist(vehicle) then
                                    retournerVeh(vehicle, modelName)
                                end
                            else
                                ESX.ShowNotification("Retour annulé.")
                            end
                        end
                    })
                else
                    RageUI.Button('Retourner le véhicule', nil, {}, false, {})
                end
                
                if flashdevHelper:getAcces(player, 'fuelVeh') then
                    RageUI.Button("Faire le plein du véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                        onActive = function()
                            local playerPed = PlayerPedId()
                            local playerCoords = GetEntityCoords(playerPed)
                            local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                            local vehiclePos = GetEntityCoords(vehicle)
                            DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 255, 0, 0, 255, true, true, p19, true)
                        end,
                        onSelected = function()
                            local confirmation = KeyboardInput('flashdevconfirm',"Etes-vous sûr de vouloir faire le plein de ce véhicule ? (oui/non)", "", 20)
                            if confirmation and confirmation:lower() == "oui" then
                                local playerPed = PlayerPedId()
                                local playerCoords = GetEntityCoords(playerPed)
                                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                                --local modelName = KeyboardInput('flashdevPlate', "Veuillez entrer la plaque~s~ du véhicule", '', 8)
                
                                if DoesEntityExist(vehicle) then
                                    gazVeh(vehicle, modelName)
                                end
                            else
                                ESX.ShowNotification("Action annulée.")
                            end
                        end
                    })
                else
                    RageUI.Button('Faire le plein du véhicule', nil, {}, false, {})
                end
                
            end)
        end
    end)
end