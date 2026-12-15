function MenuPlayers()
    RageUI.List("Rechercher un joueur par", flashdevRechercheSys, flashdevRechercheSysIndex, nil, {RightLabel = ""}, true, {
        onListChange = function(Index)
            flashdevRechercheSysIndex = Index
            flashdevRecherche = flashdevRechercheSysIndex
        end,
        onSelected = function(Index)
            --{"Pseudo", "ID", "Prénom", "Nom"}   
            if flashdevRecherche == 1 then
                flashdevRechercheEcrit = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez le pseudo du joueur que vous souhaitez rechercher", '', 20)
            elseif flashdevRecherche == 2 then
                flashdevRechercheEcrit = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez le l'id du joueur que vous souhaitez rechercher", '', 20)
            elseif flashdevRecherche == 3 then
                flashdevRechercheEcrit = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez le métier du joueur que vous souhaitez rechercher", '', 20)
            elseif flashdevRecherche == 4 then
                flashdevRechercheEcrit = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez l'UUID du joueur que vous souhaitez rechercher", '', 20)
            end
            if not flashdevRechercheEcrit then
                flashdevRechercheEcrit = nil
                flashdevHelper:clientNotification('~g~La recherche a été annulé !')
            end
            if flashdevRechercheEcrit ~= nil then
                flashdevHelper:clientNotification('~g~Recherche configuré sur "'..flashdevRechercheEcrit..'"')
            end
        end
    })
    RageUI.Checkbox("Afficher uniquement les staffs", nil, flashdevShowStaff, {}, {
        onSelected = function(Index)
            flashdevShowStaff = Index
        end
    })
    if flashdevRechercheEcrit then
        RageUI.Button('~r~Annuler la recherche', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                flashdevRechercheEcrit = nil
            end		
        })
    end
    if flashdevRechercheEcrit then
        Separator('Résulatat(s) de votre recherche')
    elseif flashdevShowStaff then
        Separator('Staff(s) connecté(s)')
    end
    if PlayersList then
        for k, v in pairs(PlayersList) do
            if flashdevShowInZone then
                for _, player in ipairs(GetActivePlayers()) do
                    if GetPlayerServerId(player) == v.source then
                        if flashdevRechercheEcrit then
                            if flashdevRecherche == 1 then
                                if string.find(v.name, flashdevRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            elseif flashdevRecherche == 2 then
                                if string.find(v.source, flashdevRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            elseif flashdevRecherche == 3 then
                                if string.find(v.job1, flashdevRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            elseif flashdevRecherche == 4 then
                                if string.find(v.uid, flashdevRechercheEcrit) then
                                    if colorsText[v.rankColor] then
                                        RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    else
                                        RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                            onSelected = function()
                                                selectedPlayer = k
                                            end
                                        }, adminGestPlayer)
                                    end
                                end
                            end
                        else
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    end
                end
            elseif flashdevShowStaff then
                if flashdevRechercheEcrit then
                    if flashdevRecherche == 1 then
                        if string.find(v.name, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    elseif flashdevRecherche == 2 then
                        if string.find(v.source, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    elseif flashdevRecherche == 3 then
                        if string.find(v.job1, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    elseif flashdevRecherche == 4 then
                        if string.find(v.uid, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            else
                                if v.rankName ~= 'user' then
                                    RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                        onSelected = function()
                                            selectedPlayer = k
                                        end
                                    }, adminGestPlayer)
                                end
                            end
                        end
                    end
                else
                    if colorsText[v.rankColor] then
                        if v.rankName ~= 'user' then
                            RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                onSelected = function()
                                    selectedPlayer = k
                                end
                            }, adminGestPlayer)
                        end
                    else
                        if v.rankName ~= 'user' then
                            RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                onSelected = function()
                                    selectedPlayer = k
                                end
                            }, adminGestPlayer)
                        end
                    end
                end
            else
                if flashdevRechercheEcrit then
                    if flashdevRecherche == 1 then
                        if string.find(v.name, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    elseif flashdevRecherche == 2 then
                        if string.find(v.source, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    elseif flashdevRecherche == 3 then
                        if string.find(v.job1, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    elseif flashdevRecherche == 4 then
                        if string.find(v.uid, flashdevRechercheEcrit) then
                            if colorsText[v.rankColor] then
                                RageUI.Button(v.name..' '..colorsText[v.rankColor]..''..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            else
                                RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                                    onSelected = function()
                                        selectedPlayer = k
                                    end
                                }, adminGestPlayer)
                            end
                        end
                    end
                else
                    if colorsText[v.rankColor] then
                        RageUI.Button(colorsText[v.rankColor].."["..v.source.. " - " ..v.uid.. "] "..v.name, nil, {RightLabel = ""}, true, {
                            onSelected = function()
                                selectedPlayer = k
                            end
                        }, adminGestPlayer)
                        
                        
                    else
                        RageUI.Button(v.name..' '..v.rankLabel,nil, {RightLabel = v.source..' '..flashdevConfig.RightLabel}, true, {
                            onSelected = function()
                                selectedPlayer = k
                            end
                        }, adminGestPlayer)
                    end
                end
            end
        end
    end
end



function InfosPlayers(playerId)
    local playerData = ESX.GetPlayerData()
    local playerJob = playerData.job and playerData.job.label or "Inconnu"
    local playerGrade = playerData.job and playerData.job.grade_label or "Inconnu"
    
    -- Supposons que le job 2 est stocké dans un champ 'job2' dans playerData
    local playerJob2 = playerData.job2 and playerData.job2.label or "Inconnu"
    local playerGrade2 = playerData.job2 and playerData.job2.grade_label or "Inconnu"
    
    local s = PlayersList[selectedPlayer]
    local playerUuid = s and s.uid or "UUID non disponible"
    local serverId = GetPlayerServerId(PlayerId()) -- Récupère l'ID du joueur côté serveur

    RageUI.Separator("______________")
    RageUI.Separator("~y~Informations du Joueur")
    RageUI.Button("ID : " .. serverId, nil, {}, true, {})
    RageUI.Button("UUID : " .. playerUuid, nil, {}, true, {})
    RageUI.Separator("______________")
    RageUI.Separator("~g~Informations Financières")
    -- Argent en banque
    for i = 1, #playerData.accounts, 1 do
        if playerData.accounts[i].name == 'bank' then
            RageUI.Button('Argent en banque: ~b~' .. playerData.accounts[i].money .. "$", nil, {}, true, {})
        end
    end
    
    -- Argent en liquide
    for i = 1, #playerData.accounts, 1 do
        if playerData.accounts[i].name == 'money' then
            RageUI.Button('Argent en liquide: ~g~' .. playerData.accounts[i].money .. "$", nil, {}, true, {})
        end
    end

    -- Argent non déclaré
    for i = 1, #playerData.accounts, 1 do
        if playerData.accounts[i].name == 'black_money' then
            RageUI.Button('Argent non déclaré: ~r~' .. playerData.accounts[i].money .. "$", nil, {}, true, {})
        end
    end
    RageUI.Separator("______________")
    RageUI.Separator("~b~Emploi")
    RageUI.Button("Job Légal : " .. playerJob, nil, {}, true, {})
    RageUI.Button("Grade Légal : " .. playerGrade, nil, {}, true, {})
    RageUI.Button("Job Illégal : " .. playerJob2, nil, {}, true, {})
    RageUI.Button("Grade Illégal : " .. playerGrade2, nil, {}, true, {})
end









RegisterNetEvent('flashdevstaff:ReceiveGPS')
AddEventHandler('flashdevstaff:ReceiveGPS', function(coords)
    SetNewWaypoint(coords.x, coords.y)
end)

RegisterNetEvent('flashdevstaff:ReceivePrivateMessage')
AddEventHandler('flashdevstaff:ReceivePrivateMessage', function(message)
    local title = "~q~Message Staff"
    local duration = 5 -- durée de 5 secondes
    TriggerEvent('surveillance:announce', title, message, duration)
end)


function menuGestPlayer()
    local s = PlayersList[selectedPlayer]
    local playerId = PlayerId() -- Récupère l'ID du joueur local
local serverId = GetPlayerServerId(playerId) -- Récupère l'ID du joueur côté serveur
    if s then
        RageUI.Button(""..serverId.." | "..s.uid.." | "..GetPlayerName(playerId), nil, {RightLabel = ""}, true, {
            onSelected = function()
            end
        })
        RageUI.Button("Me téléporter au joueur", nil, {RightLabel = "→"}, true, {
            onSelected = function()
                TriggerServerEvent('flashdevAdmin:Teleport', 'goto', s.source)
            end
        })
        if flashdevHelper:getAcces(player, 'teleportation') then
            RageUI.List("Téléportation", flashdevTeleportation, (flashdevTeleportation.Index or 1), false, {}, true, {
                onListChange = function(Index)
                    flashdevTeleportation.Index = Index
                end,
                onSelected = function(Index)
                    if flashdevTeleportation.Index == 1 then
                        TriggerServerEvent('flashdevAdmin:Teleport', 'goto', s.source)
                    elseif flashdevTeleportation.Index == 2 then
                        TriggerServerEvent('flashdevAdmin:Teleport', 'bring', s.source)
                    else
                        TriggerServerEvent('flashdevAdmin:Teleport', 'bringback', s.source)
                    end
                end
            })
        RageUI.Button("Réanimer", nil, {RightLabel = "→"}, true, {
            onSelected = function()
                         ExecuteCommand('revive '..s.source)
            end
        })
        RageUI.Button("Soigner", nil, {RightLabel = "→"}, true, {
            onSelected = function()
                         ExecuteCommand('heal '..s.source)
            end
        })
        RageUI.Button("Point GPS sur la map", nil, {RightLabel = "→"}, true, {
            onSelected = function()
                TriggerServerEvent('flashdevstaff:SetGPS', s.source)
            end
        })

        RageUI.Button("Envoyer un message privé", nil, {RightLabel = "→"}, true, {
            onSelected = function()
                -- Utilise KeyboardInput pour obtenir le message de l'utilisateur
                local message = KeyboardInput('flashdevMsg', "Entrer le message privé que vous souhaitez envoyer.", '', 50)
                
                if message and message ~= "" then
                    TriggerServerEvent('flashdevstaff:SendPrivateMessage', s.source, message)
                end
            end
        })
        RageUI.Button('Voir les informations du joueur', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onSelected = function()
                -- flashdevAdmin:retrievePlayers OLD
            end
        }, infoPlayers)
        end
        if flashdevHelper:getAcces(player, 'spectate') then
            RageUI.Checkbox("Spectate le joueur", nil, spectate, {}, {
                onSelected = function(Index)
                    spectate = Index
                end,
                onChecked = function()
                    spectate = true
                    boolSpect(s.source, PlayersList[selectedPlayer], s.name)
                end,
                onUnChecked = function()
                    spectate = false
                end
            })
        else
            RageUI.Button('Spectate le joueur', nil, {}, false, {})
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
                    DrawMarker(21, vehiclePos.x, vehiclePos.y, vehiclePos.z + 1.3, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 255, 0, 0, 255, true, true, p19, true)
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

        RageUI.Button('Sanction(s) du joueur', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onSelected = function()
                sanctionSelectedId = s.source
                sanctionSelectedName = s.name
                Callback.triggerServerCallback('flashdevAdmin:getSanctionsOfPlayer', function(list)
                    adminSanctions = list
                end, s.uid)
            end		
        }, adminGestPlayerSanctions)
        RageUI.Button('Voir l\'inventaire du joueur', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onSelected = function()
                sanctionSelectedId = s.source
                sanctionSelectedName = s.name
                Callback.triggerServerCallback('flashdevAdmin:getInventoryOfPlayer', function(list, list2)
                    adminInventory = list
                    adminInventory2 = list2
                end, s.source)
            end		
        }, adminGestPlayerInventory)
        if flashdevHelper:getAcces(player, 'give') then
            RageUI.Button('Donner un item au joueur', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                onSelected = function()
                    sanctionSelectedId = s.source
                    sanctionSelectedName = s.name
                    Callback.triggerServerCallback('flashdevAdmin:getItems', function(list)
                        itemsList = list
                    end)
                    -- local flashdevMsg = KeyboardInput('flashdevMsg', "Entrez le "..c.."nom~s~ de l", '', 70)
                    -- local flashdevMsg2 = KeyboardInput('flashdevMsg', "Entrez le "..c.."message~s~ que vous souahitez envoyer", '', 70)
                    -- givePlayer(s.source, flashdevMsg, flashdevMsg2)
                end		
            }, adminGestPlayerItems)
        end
        flashdevHelper:CustomMenuPlayers(PlayersList[selectedPlayer])
        for k, v in pairs(flashdevMenus.players) do
            if v.type == 'button' then
                if v.perm then
                    if flashdevHelper:getAcces(player, v.perm) then
                        if subMenu then
                            RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                                onActive = function()
                                    v.onActive()
                                end,
                                onSelected = function()
                                    v.onSelected()
                                end
                            }, subMenu)
                        else
                            RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                                onActive = function()
                                    v.onActive()
                                end,
                                onSelected = function()
                                    v.onSelected()
                                end
                            })
                        end
                    else
                        RageUI.Button(v.name, v.desc, {}, false, {})
                    end
                else
                    if subMenu then
                        RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                            onActive = function()
                                v.onActive()
                            end,
                            onSelected = function()
                                v.onSelected()
                            end
                        }, subMenu)
                    else
                        RageUI.Button(v.name, v.desc, v.rightLabel, true, {
                            onActive = function()
                                v.onActive()
                            end,
                            onSelected = function()
                                v.onSelected()
                            end
                        })
                    end
                end
            elseif v.type == 'separator' then
                RageUI.Separator(v.name)
            else
                RageUI.Button('~r~Erreur de configuration', nil, {}, false, {})
            end
        end
    else
        RageUI.Separator()
        RageUI.Separator('~r~Ce joueur n\'est plus connecté')
        RageUI.Separator()
    end
end

function menuGestPlayerItems()
    if flashdevHelper:getAcces(player, 'give') then
        RageUI.Button('Donner un item au joueur', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onSelected = function()
                local flashdevMsg = KeyboardInput('flashdevMsg', "Entrez le "..c.."nom~s~ de l'item", '', 20)
                local flashdevMsg2 = KeyboardInput('flashdevMsg', "Entrez la "..c.."quantité~s~ que vous souhaitez give", '', 3)
                givePlayer(sanctionSelectedId, flashdevMsg, flashdevMsg2)
            end		
        })
        if itemsList then
            RageUI.List("Filtrer par lettre", LettresItems, LettresItemsIndex, nil, {}, true, {
                onListChange = function(Index)
                    LettresItemsIndex = Index
                end
            })
            Separator('Liste des items')
            if LettresItemsIndex == 1 then
                for k, v in pairs(itemsList) do
                    RageUI.Button(v.label..' ~c~('..v.name..')', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                        onSelected = function()
                            local flashdevMsg2 = KeyboardInput('flashdevMsg', "Entrez la "..c.."quantité~s~ que vous souhaitez give", '', 3)
                            givePlayer(sanctionSelectedId, v.name, flashdevMsg2)
                        end
                    })
                end
            else
                for k, v in pairs(itemsList) do
                    local premierCaractere = string.sub(v.label, 1, 1)
                    if string.lower(premierCaractere) == LettresItems[LettresItemsIndex] then
                        RageUI.Button(v.label..' ~c~('..v.name..')', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                            onSelected = function()
                                local flashdevMsg2 = KeyboardInput('flashdevMsg', "Entrez la "..c.."quantité~s~ que vous souhaitez give", '', 3)
                                givePlayer(sanctionSelectedId, v.name, flashdevMsg2)
                            end
                        })
                    end
                end 
            end
        else
            RageUI.Button('Filtrer par lettre', nil, {}, false, {})
            Separator('Liste des items')
            RageUI.Separator('')
            RageUI.Separator('~r~Chargement des items...')
            RageUI.Separator('')
        end
    else
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
        RageUI.Separator('Anti-triche flashdevAdmin :)')
    end
end

function menuGestPlayerInventory()
    local s = PlayersList[selectedPlayer]
    if s then
        if colorsText[s.rankColor] then
            RageUI.Separator(s.name..' ~s~'..colorsText[s.rankColor]..''..s.rankLabel)
            RageUI.Separator('UUID : '..c..''..s.uid..'') 
        else
            RageUI.Separator(s.name..' ~s~[Joueur]')
            RageUI.Separator('UUID : '..c..''..s.uid..'') 
        end
        Separator('Inventaire du joueur')
        if adminInventory and adminInventory2 then
            for k, v in pairs(adminInventory) do
                if v.count ~= 0 then
                    RageUI.List(v.label..' '..c..'x'..v.count..' ~c~('..v.name..')', flashdevGestinventory, (flashdevGestinventory.Index or 1), false, {}, true, {
                        onListChange = function(Index)
                            flashdevGestinventory.Index = Index
                        end,
                        onSelected = function(Index)
                            if flashdevGestinventory.Index == 1 then
                                if flashdevHelper:getAcces(player, 'prendre') then
                                    -- prendre
                                    local flashdevInventory = KeyboardInput('flashdevMsg', "Entrez le "..c.."nombre~s~ de "..v.label.." que vous voulez prendre", '', 5)
                                    if tonumber(flashdevInventory) then
                                        if tonumber(flashdevInventory) > v.count then
                                            flashdevHelper:clientNotification('~r~Impossible de prendre plus de '..v.label)
                                        else
                                            TriggerServerEvent('flashdev:GestInventoryPlayer', 'rob', tonumber(flashdevInventory), v, sanctionSelectedId)
                                        end
                                    else
                                        flashdevHelper:clientNotification('~r~Vous devez entrer un nombre !')
                                    end
                                else
                                    flashdevHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                            else
                                if flashdevHelper:getAcces(player, 'delete') then
                                    -- suppr
                                    local flashdevInventory = KeyboardInput('flashdevMsg', "Entrez le "..c.."nombre~s~ de "..v.label.." que vous voulez supprimer", '', 5)
                                    if tonumber(flashdevInventory) then
                                        if tonumber(flashdevInventory) > v.count then
                                            flashdevHelper:clientNotification('~r~Impossible de prendre plus de '..v.label)
                                        else
                                            TriggerServerEvent('flashdev:GestInventoryPlayer', 'delete', tonumber(flashdevInventory), v, sanctionSelectedId)
                                        end
                                    else
                                        flashdevHelper:clientNotification('~r~Vous devez entrer un nombre !')
                                    end
                                else
                                    flashdevHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                            end
                        end
                    })
                end
            end
            for k, v in pairs(adminInventory2) do
                if v.name then
                    RageUI.List(v.label..' '..c..'x'..v.ammo..' ~c~('..v.name..')', flashdevGestinventory, (flashdevGestinventory.Index or 1), false, {}, true, {
                        onListChange = function(Index)
                            flashdevGestinventory.Index = Index
                        end,
                        onSelected = function(Index)
                            if flashdevGestinventory.Index == 1 then
                                -- prendre
                                if flashdevHelper:getAcces(player, 'prendre') then
                                    TriggerServerEvent('flashdev:GestInventoryPlayer', 'rob2', v.ammo, v, sanctionSelectedId)
                                else
                                    flashdevHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                                -- local flashdevInventory = KeyboardInput('flashdevMsg', "Entrez le "..c.."nombre~s~ de "..v.label.." que vous voulez prendre", '', 5)
                                -- if tonumber(flashdevInventory) then
                                --     if tonumber(flashdevInventory) > v.count then
                                --         flashdevHelper:clientNotification('~r~Impossible de prendre plus de '..v.label)
                                --     else
                                --         TriggerServerEvent('flashdev:GestInventoryPlayer', 'rob', tonumber(flashdevInventory), v, sanctionSelectedId)
                                --     end
                                -- else
                                --     flashdevHelper:clientNotification('~r~Vous devez entrer un nombre !')
                                -- end
                            else
                                -- suppr
                                if flashdevHelper:getAcces(player, 'delete') then
                                    TriggerServerEvent('flashdev:GestInventoryPlayer', 'delete2', v.ammo, v, sanctionSelectedId)
                                else
                                    flashdevHelper:clientNotification('~r~Vous avez pas la permission !')
                                end
                                -- local flashdevInventory = KeyboardInput('flashdevMsg', "Entrez le "..c.."nombre~s~ de "..v.label.." que vous voulez supprimer", '', 5)
                                -- if tonumber(flashdevInventory) then
                                --     if tonumber(flashdevInventory) > v.count then
                                --         flashdevHelper:clientNotification('~r~Impossible de prendre plus de '..v.label)
                                --     else
                                --         TriggerServerEvent('flashdev:GestInventoryPlayer', 'delete', tonumber(flashdevInventory), v, sanctionSelectedId)
                                --     end
                                -- else
                                --     flashdevHelper:clientNotification('~r~Vous devez entrer un nombre !')
                                -- end
                            end
                        end
                    })
                else
                    RageUI.Button('Arme inconnue ?', 'Cette arme n\'a pas été reconnu', {}, false, {})
                end
            end
        else
            RageUI.Separator()
            RageUI.Separator('~r~Chargement de l\'inventaire')
            RageUI.Separator()
        end
    else
        RageUI.Separator()
        RageUI.Separator('~r~Ce joueur n\'est plus connecté')
        RageUI.Separator()
    end
end