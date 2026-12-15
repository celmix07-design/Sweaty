RegisterNetEvent('receiveflashdevAdminUID')
AddEventHandler('receiveflashdevAdminUID', function(uid)
    uidReceived = uid
end)

local ID = GetPlayerServerId(PlayerId())
TriggerServerEvent('getflashdevAdminUIDfromID', ID)

function MenuReportsMain()
    local s = PlayersList[selectedPlayer]
    local playerId = PlayerId() -- Récupère l'ID du joueur local
    local serverId = GetPlayerServerId(playerId) -- Récupération de l'ID du joueur côté serveur

    if Reports then
        if ReportsInfos.Waiting == 0 and ReportsInfos.Taked == 0 then
            -- Ne rien faire ici, peut-être un message ou un log ?
        else
            for k, v in pairs(Reports) do
                local reportButtonLabel = '[' .. v.source .. ' - ' .. uidReceived .. '] ' .. v.name .. ' → ' .. v.raison .. " ~c~(" .. v.id .. ")~s~"

                if adminReportsWaiting then
                    if v.state == 'waiting' then
                        RageUI.Button(reportButtonLabel, nil, 
                        {RightLabel = flashdevConfig.RightLabel}, true, {
                            onSelected = function()
                                selectedReport = v
                            end		
                        }, adminReportsActions)
                    
                    elseif v.takedBy == GetPlayerName(playerId) then
                        RageUI.Button(reportButtonLabel, nil, 
                        {RightLabel = flashdevConfig.RightLabel}, true, {
                            onSelected = function()
                                selectedReport = v
                            end		
                        }, adminReportsActions)
                    end
                else
                    if v.state == 'waiting' then
                        RageUI.Button(reportButtonLabel, nil, 
                        {RightLabel = flashdevConfig.RightLabel}, true, {
                            onSelected = function()
                                selectedReport = v
                            end		
                        }, adminReportsActions)
                    elseif v.state == 'taked' then
                        RageUI.Button(reportButtonLabel, nil, 
                        {RightLabel = flashdevConfig.RightLabel}, true, {
                            onSelected = function()
                                selectedReport = v
                            end		
                        }, adminReportsActions)
                    end
                end
            end
        end
    else
        RageUI.Separator('')
        RageUI.Separator('~r~Chargement des reports en cours...')
        RageUI.Separator('')
    end
end




function MenuReportsActions()
    selectedPlayer = selectedReport
    local s = selectedReport -- Ajout de "local" pour définir s correctement
    local playerId = PlayerId() -- Récupère l'ID du joueur local
    local serverId = GetPlayerServerId(playerId) -- Récupère l'ID du joueur côté serveur
    if s then

        RageUI.Button('Report numéro : ' .. s.id, nil, {RightLabel = ""}, true, {})


        RageUI.Button("ID/UUID/Nom : " ..serverId.." | "..s.uid.." | "..GetPlayerName(playerId), nil, {RightLabel = ""}, true, {})

        RageUI.Button("Message : " .. s.raison, nil, {RightLabel = ""}, true, {})
        RageUI.Separator('_______________')
        RageUI.Button("Me téléporter au joueur", nil, {RightLabel = "→"}, true, {
            onSelected = function()
                TriggerServerEvent('flashdevAdmin:Teleport', 'goto', s.source)
            end
        })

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
        RageUI.Button('Voir les informations du joueur', nil, {RightLabel = flashdevConfig.RightLabel}, true, {}, infoPlayers)


        RageUI.Checkbox("Spectate le joueur", nil, spectate, {}, {
            onSelected = function(Index)
                spectate = Index
            end,
            onChecked = function()
                spectate = true
                boolSpect(s.source, selectedPlayer, s.name)
            end,
            onUnChecked = function()
                spectate = false
            end
        })

        RageUI.Button('Donner un véhicule au joueur', nil, {RightBadge = RageUI.BadgeStyle.Car}, true, {
            onSelected = function()
                local car = KeyboardInput('flashdevMsg', "Entrez le nom du véhicule", '', 32)
                if car and car ~= '' then
                    if not IsModelInCdimage(car) then
                        flashdevHelper:clientNotification('~r~Ce véhicule n\'existe pas !')
                    else
                        TriggerServerEvent('flashdevAdmin:GiveCarToPlayer', s.source, car)
                    end
                else
                    flashdevHelper:clientNotification('~r~Vous avez annulé l\'action')
                end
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

        RageUI.Button('Cloturer le report', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                s.state = 'finish'
                s.takedBy = GetPlayerName(PlayerId())
                TriggerServerEvent('flashdev:updateReport', 'finish', s)
                RageUI.GoBack()
            end		
        })


        flashdevHelper:CustomMenuPlayers(selectedPlayer)

        for k, v in pairs(flashdevMenus.players) do
            if v.type == 'button' then
                if perm then
                    if flashdevHelper:getAcces(player, perm) then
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
        RageUI.Separator('')
        RageUI.Separator('~r~Vérification des informations...')
        RageUI.Separator('')
    end


    -- if nlcReportType == 'Finish' then
    --     RageUI.Button('Retour a la liste des reports', nil, {RightLabel = nlcRight}, true, {
    --         onSelected = function()
    --             nlcReportList = nil
    --             TriggerServerEvent('flashdev:GetReportList')
    --         end		
    --     }, adminReports)
    --     RageUI.Separator('')
    --     RageUI.Separator('~r~Ce report déjà été traité.')
    --     RageUI.Separator('')
    -- end
    -- if nlcReportType == 'Waiting' then
    --     RageUI.Separator('Pseudo : ~g~'..s.name..' ~c~('..s.source..')~s~ | ID Report : ~b~'..s.id)
    --     if nlcTakedOrNot then
    --         RageUI.Button('Cloturer ce report', nil, {RightLabel = nlcRight}, true, {
    --             onSelected = function()
    --                 nlcReportEnCours = 'aucun'
    --                 TriggerServerEvent('flashdev:UpdateReportState', s.id, 'Finish', s.identifier, s.source)
    --                 nlcReportList = nil
    --                 TriggerServerEvent('flashdev:GetReportList')
    --             end		
    --         }, adminReports)
    --     else
    --         RageUI.Button('Prendre en charge ce report', 'Ce report a besoin d\'être pris en charge', {RightLabel = nlcRight}, true, {
    --             onSelected = function()
    --                 nlcTakedOrNot = true
    --                 nlcReportType = 'Taked'
    --                 nlcReportEnCours = s.id
    --                 TriggerServerEvent('flashdev:UpdateReportState', s.id, 'Taked', s.identifier, s.source)
    --                 if IsPedSittingInAnyVehicle(PlayerPedId()) then
    --                     DeleteVehicle(GetVehiclePedIsIn(PlayerPedId()))
    --                 end
    --             end		
    --         })
    --     RageUI.Button('Cloturer ce report', nil, {RightLabel = nlcRight}, true, {
    --         onSelected = function()
    --             TriggerServerEvent('flashdev:UpdateReportState', s.id, 'Finish', s.identifier, s.source)
    --             nlcReportList = nil
    --             TriggerServerEvent('flashdev:GetReportList')
    --         end		
    --     }, adminReports)
    --     end
    -- elseif nlcReportType == 'Taked' then
    --     RageUI.Button('Cloturer ce report', nil, {RightLabel = nlcRight}, true, {
    --         onSelected = function()
    --             TriggerServerEvent('flashdev:UpdateReportState', s.id, 'Finish', s.identifier, s.source)
    --             nlcReportList = nil
    --             TriggerServerEvent('flashdev:GetReportList')
    --         end		
    --     }, adminReports)

    --     RageUI.Separator('Pseudo : ~g~'..s.name..' ~c~('..s.source..')~s~ | ID Report : ~b~'..s.id)
    --     RageUI.List("Téléporte le joueur", flashdevTeleportation, (flashdevTeleportation.Index or 1), false, {}, true, {
    --         onListChange = function(Index)
    --             flashdevTeleportation.Index = Index
    --         end,
    --         onSelected = function(Index)
    --             if flashdevTeleportation.Index == 1 then
    --                 ExecuteCommand('goto '..s.source)
    --             else
    --                 ExecuteCommand('bring '..s.source)
    --             end
    --         end
    --     })
    --     RageUI.List("Action sur le joueurs", flashdevAction, (flashdevAction.Index or 1), false, {}, true, {
    --         onListChange = function(Index)
    --             flashdevAction.Index = Index
    --         end,
    --         onSelected = function(Index)
    --             if flashdevAction.Index == 1 then
    --                 ExecuteCommand('revive '..s.source)
    --             elseif flashdevAction.Index == 2 then
    --                 ExecuteCommand('heal '..s.source)
    --             elseif flashdevAction.Index == 3 then
    --                 ExecuteCommand('slay '..s.source)
    --             elseif flashdevAction.Index == 4 then
    --                 local flashdevRaison = KeyboardInput('flashdevMsg', "Entrez la "..c.."raison~s~ du kick", '', 60)
    --                 local flashdevConfirm = KeyboardInput('flashdevMsg', "Entrez \""..c.."oui\"~s~ pour confirmer le kick", '', 3)
    --                 if flashdevConfirm == 'oui' then
    --                     if flashdevRaison ~= '' or flashdevRaison ~= nil then
    --                         ExecuteCommand('kick '..s.source..' '..flashdevRaison)
    --                     else
    --                         ExecuteCommand('kick '..s.source.. ' Aucune raison spécifié')
    --                     end
    --                 else
    --                     flashdevHelper:clientNotification('~g~Vous avez annulé le kick !')
    --                 end
    --             end
    --         end
    --     })
    --     RageUI.List('Téléportations rapide', flashdevConfig.FastTravel, IndexFasttravel, nil, {}, true, {
    --         onListChange = function(Index, Item)
    --             IndexFasttravel = Index;
    --         end,
    --         onSelected = function(Index, Item)
    --             --SetEntityCoords(PlayerPedId(), Item.Position)
    --             TriggerServerEvent('flashdev:SetPedToCoords', GetPlayerServerId(PlayerId()), s.source, Item.Position)
    --         end
    --     })
    -- end
end

--[[
        if nlcReportList ~= nil then
        RageUI.Button('Actualiser la liste des reports', nil, {RightLabel = nlcRight}, true, {
            onSelected = function()
                nlcReportList = nil
                TriggerServerEvent('flashdev:GetReportList')
            end		
        })
        if json.encode(nlcReportList) == '[]' then
            RageUI.Separator()
            RageUI.Separator('~g~Aucun report enregistrée')
            RageUI.Separator()
        else
            if nlcReportList ~= nil then 
                if nlcReportCount == 0 then
                    RageUI.Separator('Reports actifs : ~g~0 ~c~| ~s~Pris en charge : ~y~?')
                else
                    RageUI.Separator('Reports actifs : ~r~'..nlcReportCount..' ~c~| ~s~Pris en charge : ~y~?')
                end
            else
                RageUI.Separator('Reports actifs : ~g~. ~c~| ~s~Pris en charge : ~y~.')
            end
            RageUI.Checkbox("Cacher les pris en charge", nil, nlcHideTaked, {}, {
                onSelected = function(Index)
                    nlcHideTaked = Index
                end
            })
            RageUI.Checkbox("Cacher les reports réglés", nil, nlcRegleReport, {}, {
                onSelected = function(Index)
                    nlcRegleReport = Index
                end
            })
            if nlcReportList ~= nil and nlcReportEnCours ~= 'aucun' then
                if nlcHideTaked or nlcRegleReport then
                    RageUI.Separator('↓ Gestion de votre report ↓')
                else
                    RageUI.Separator('↓ Gestion des reports ↓')
                end
                for y,z in pairs(nlcReportList) do
                    if z.id == nlcReportEnCours and z.state == 'Taked' then
                        RageUI.Button('~y~[CHARGE] ~s~'..z.id..' → '..z.name, "Auteur du report : ~y~"..z.name.."~s~\nPris en charge par : ~y~Vous~s~\nRaison : ~y~"..z.report, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
                            onSelected = function()
                                nlcReportType = z.state
                                nlcSelectedReport = z
                            end		
                        }, adminReportsActions)
                    end
                end
            end
            if nlcReportEnCours == 'aucun' then
                RageUI.Separator('↓ Gestion des reports ↓')
            end
            for k,v in pairs(nlcReportList) do
                if v.state == 'Waiting' then
                    RageUI.Button('~r~[ATTENTE] ~s~'..v.id..' → '..v.name, "Auteur du report : ~r~"..v.name.."~s~\nRaison : ~r~"..v.report, {RightLabel = nlcRight}, true, {
                        onSelected = function()
                            nlcReportType = v.state
                            nlcSelectedReport = v
                            nlcTakedOrNot = false
                        end		
                    }, adminReportsActions)
                elseif v.state == 'Taked' then
                    if not nlcHideTaked then
                        if v.staffName ~= nil then
                            RageUI.Button('~y~[CHARGE] ~s~'..v.id..' → '..v.name, "Auteur du report : ~y~"..v.name.."~s~\nPris en charge par : ~y~"..v.name.."~s~\nRaison : ~y~"..v.report, {RightLabel = nlcRight}, true, {
                                onSelected = function()
                                    nlcReportType = v.state
                                    nlcSelectedReport = v
                                end		
                            }, adminReportsActions)
                        else
                            RageUI.Button('~y~[CHARGE] ~s~'..v.id..' → '..v.name, "Auteur du report : ~y~"..v.name.."~s~\nPris en charge par : ~y~?~s~\nRaison : ~y~"..v.report, {RightLabel = nlcRight}, true, {
                                onSelected = function()
                                    nlcReportType = v.state
                                    nlcSelectedReport = v
                                end		
                            }, adminReportsActions)
                        end
                    end
                elseif v.state == 'Finish' and not nlcRegleReport then
                    if v.staffName ~= nil then
                        RageUI.Button('~g~[TERMINE] ~s~'..v.id..' → '..v.name, "Auteur du report : ~g~"..v.name.."~s~\nPris en charge par : ~g~"..v.name.."~s~\nRaison : ~g~"..v.report, {RightLabel = nlcRight}, true, {
                            onSelected = function()
                                nlcReportType = v.state
                                nlcReportId = v.id
                                nlcSelectedReport = k
                            end		
                        }, adminReportsActions)
                    else
                        RageUI.Button('~g~[TERMINE] ~s~'..v.id..' → '..v.name, "Auteur du report : ~g~"..v.name.."~s~\nPris en charge par : ~g~?~s~\nRaison : ~g~"..v.report, {RightLabel = nlcRight}, true, {
                            onSelected = function()
                                nlcReportType = v.state
                                nlcReportId = v.id
                                nlcSelectedReport = k
                            end		
                        }, adminReportsActions)
                    end
                end
            end
        end
    else
        RageUI.Separator()
        RageUI.Separator('~r~Chargement des reports en cours')
        RageUI.Separator()
    end
]]