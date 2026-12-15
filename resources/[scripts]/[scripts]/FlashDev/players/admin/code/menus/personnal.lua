local colour_index= {
	primary = {1,5},
	secondary = {1,5}
}

local selectedPrimaryColor = {
	r = 0,
	g = 0,
	b = 0,
}

function MenuPersonnalMain()
    if flashdevHelper:getAcces(player, 'revive') then
        RageUI.Button("Se Revive", nil, {}, true, {
            onSelected = function()
                ExecuteCommand('revive me') -- Remplace 'revive' par la commande réelle pour le revive dans ton serveur
            end
        })
    else
        RageUI.Button('Se Revive', nil, {}, false, {})
    end
    if flashdevHelper:getAcces(player, 'heal') then
        RageUI.Button("Se Heal", nil, {}, true, {
            onSelected = function()
                ExecuteCommand('heal me') -- Remplace 'revive' par la commande réelle pour le revive dans ton serveur
            end
        })
    else
        RageUI.Button('Se Heal', nil, {}, false, {})
    end
    if flashdevHelper:getAcces(player, 'pseudos') then
        RageUI.Checkbox("Afficher/Cacher les ID", nil, adminPseudo, {}, {
            onSelected = function(Index)
                adminPseudo = Index
            end,
            onChecked = function()
                flashdevHelper:displayNames(true)
            end,
            onUnChecked = function()
                flashdevHelper:displayNames(false)
            end
        })	
    else
        RageUI.Button('Afficher/Cacher les ID', nil, {}, false, {})
    end
    RageUI.Button("Activer/Désactiver Noclip", "Appuyez pour activer ou désactiver le noclip", {}, true, {
        onSelected = function()
            toggleNoclip()
        end
    })
    if flashdevHelper:getAcces(player, 'blips') then
        RageUI.Checkbox("Afficher/Cacher les blips", nil, adminShowBlipsPlayers, { }, {
            onSelected = function(Index)
                adminShowBlipsPlayers = Index
            end,
            onChecked = function()
                adminBlips()
            end,
            onUnChecked = function()
                adminBlips()
            end
        })
    else
        RageUI.Button('Afficher/Cacher les blips', nil, {}, false, {})
    end
    RageUI.Checkbox("Cacher/Afficher la barre d'information", nil, adminHud, { }, {
        onSelected = function(Index)
            adminHud = Index
        end,
        onChecked = function()
            boolHudInfos()
        end,
        onUnChecked = function()
            boolHud = false
        end
    })
    if flashdevHelper:getAcces(player, 'heal') then
        RageUI.Checkbox("Se rendre invisible", nil, adminInvisibility, { }, {
            onSelected = function(Index)
                adminInvisibility = Index
                if adminInvisibility then
                    SetEntityVisible(PlayerPedId(), false)
                else
                    SetEntityVisible(PlayerPedId(), true)
                end
            end
        })
    end
    if flashdevHelper:getAcces(player, 'spawnVeh') then
        RageUI.Button("Spawn avec le nom", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onSelected = function()
                local modelName = KeyboardInput('flashdevCreateVehicle', "Veuillez entrer le "..ServerConfig.color.."nom~s~ du véhicule", '', 30)
                flashdevHelper:spawnVehicle(modelName)
            end
        })
    end

    local selectedVehicleIndex = 1

    if flashdevHelper:getAcces(player, 'heal') then
        local vehicles = {"sultan"}

        RageUI.List("Spawn un véhicule", vehicles, selectedVehicleIndex, nil, {RightLabel = ''}, true, {
            onListChange = function(index)
                -- Met à jour `selectedVehicleIndex` quand l'option change
                selectedVehicleIndex = index
            end,
            onSelected = function()
                local selectedVehicle = vehicles[selectedVehicleIndex]
                -- Spawn le véhicule sélectionné
                flashdevHelper:spawnVehicle(selectedVehicle)
            end
        })
    end

    if flashdevHelper:getAcces(player, 'heal') then
        RageUI.Button("Supprimer le véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onActive = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                local vehiclePos = GetEntityCoords(vehicle)
                DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 255, 0, 0, 255, true, true, p19, true)
            end,
            onSelected = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)

                if DoesEntityExist(vehicle) then
                    deleteVeh(vehicle)
                end
            end
        })
    end
    if flashdevHelper:getAcces(player, 'repairVeh') then
        RageUI.Button("Réparer le véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onActive = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                local vehiclePos = GetEntityCoords(vehicle)
                DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 255, 0, 0, 255, true, true, p19, true)
            end,
            onSelected = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)

                if DoesEntityExist(vehicle) then
                    repairVeh(vehicle)
                end
            end
        })
    end
    if flashdevHelper:getAcces(player, 'heal') then
        RageUI.Button("Faire le plein du véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onActive = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                local vehiclePos = GetEntityCoords(vehicle)
                DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 255, 0, 0, 255, true, true, p19, true)
            end,
            onSelected = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                --local modelName = KeyboardInput('flashdevPlate', "Veuillez entrer la "..c.."plaque~s~ du véhicule", '', 8)

                if DoesEntityExist(vehicle) then
                    gazVeh(vehicle, modelName)
                end
            end
        })
    end
    if flashdevHelper:getAcces(player, 'heal') then
        RageUI.Button("Retourner le véhicule", nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onActive = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                local vehiclePos = GetEntityCoords(vehicle)
                DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 255, 0, 0, 255, true, true, p19, true)
            end,
            onSelected = function()
                local playerPed = PlayerPedId()
                local playerCoords = GetEntityCoords(playerPed)
                local vehicle = ESX.Game.GetClosestVehicle(playerCoords)
                --local modelName = KeyboardInput('flashdevPlate', "Veuillez entrer la "..c.."plaque~s~ du véhicule", '', 8)

                if DoesEntityExist(vehicle) then
                    retournerVeh(vehicle, modelName)
                end
            end
        })
    end

    

    if flashdevHelper:getAcces(player, 'invincible') then
        RageUI.Checkbox("Se rendre invincible", nil, adminInvinsible, { }, {
            onSelected = function(Index)
                adminInvinsible = Index
            end,
            onChecked = function()
                boolInvincibleflashdev()
            end,
            onUnChecked = function()
                boolInvincible = false
            end
        })
    end
    if flashdevHelper:getAcces(player, 'superpower') then
        RageUI.Checkbox("Activer le super saut", nil, adminJump, { }, {
            onSelected = function(Index)
                adminJump = Index
            end,
            onChecked = function()
                boolSuperjumpflashdev()
            end,
            onUnChecked = function()
                boolSuperjump = false
            end
        })
    end
    if flashdevHelper:getAcces(player, 'superpower') then
        RageUI.Checkbox("Activer le super sprint", nil, adminSprint, { }, {
            onSelected = function(Index)
                adminSprint = Index
            end,
            onChecked = function()
                boolSupersprintflashdev()
            end,
            onUnChecked = function()
                boolSupersprint = false
            end
        })
    end
    if flashdevHelper:getAcces(player, 'heal') then
        RageUI.Checkbox("Afficher les coordonnées", nil, adminCoords, { }, {
            onSelected = function(Index)
                adminCoords = Index
            end,
            onChecked = function()
                boolCoordsflashdev()
            end,
            onUnChecked = function()
                boolCoords = false
            end
        })
    end
    if flashdevHelper:getAcces(player, 'heal') then
        RageUI.Button('Se téléporter au marker', nil, { RightLabel = flashdevConfig.RightLabel }, true, {
            onSelected = function()
                local plyPed = PlayerPedId()
                local waypointHandle = GetFirstBlipInfoId(8)
    
                if DoesBlipExist(waypointHandle) then
                    Citizen.CreateThread(function()
                        local waypointCoords = GetBlipInfoIdCoord(waypointHandle)
                        local foundGround, zCoords, zPos = false, -500.0, 0.0
    
                        while not foundGround do
                            zCoords = zCoords + 10.0
                            RequestCollisionAtCoord(waypointCoords.x, waypointCoords.y, zCoords)
                            Wait(10)
                            foundGround, zPos = GetGroundZFor_3dCoord(waypointCoords.x, waypointCoords.y, zCoords)
    
                            if not foundGround and zCoords >= 2000.0 then
                                foundGround = true
                            end
                        end
    
                        SetPedCoordsKeepVehicle(plyPed, waypointCoords.x, waypointCoords.y, zPos)
                        flashdevHelper:clientNotification("~g~Vous avez été téléporté !")
                    end)
                else
                    flashdevHelper:clientNotification("~r~Aucun marker sur la carte !")
                end
            end
        })
    
        flashdevHelper:CustomMenuVehicle()
        
        for k, v in pairs(flashdevMenus.vehicle) do
            if v.type == 'button' then
                local hasAccess = not perm or (perm and flashdevHelper:getAcces(player, perm))
                if hasAccess then
                    if subMenu then
                        RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                            onActive = function() v.onActive() end,
                            onSelected = function() v.onSelected() end
                        }, subMenu)
                    else
                        RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                            onActive = function() v.onActive() end,
                            onSelected = function() v.onSelected() end
                        })
                    end
                else
                    RageUI.Button(v.name, v.desc, {}, false, {})
                end
            elseif v.type == 'separator' then
                RageUI.Separator(v.name)
            else
                RageUI.Button('~r~Erreur de configuration', nil, {}, false, {})
            end
        end
    end
end    