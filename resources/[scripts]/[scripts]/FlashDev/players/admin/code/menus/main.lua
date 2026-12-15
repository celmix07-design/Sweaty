local uuidInput = ""
local raisonInput = ""

local annonceTypes = {"Petite", "Grande"}
local selectedAnnonceIndex = 1 -- Index par défaut

local annonceJobsTypes = {"Légal", "Illégal"}
local selectedJobsAnnonceIndex = 1 -- Index par défaut

RegisterNetEvent('surveillance:announce')
AddEventHandler('surveillance:announce', function(title, message, sec)
	SetAudioFlag("LoadMPData", 1)
PlaySoundFrontend(-1, "Boss_Message_Orange", "GTAO_Boss_Goons_FM_Soundset", 1)
ESX.Scaleform.ShowFreemodeMessage(title, message, sec)
end)

function SendGtaStyleNotification(title, message, duration)
    TriggerEvent('surveillance:announce', title, message, duration)
end

function SendTxAdminNotification(message)
    SetNotificationTextEntry("STRING")
    AddTextComponentSubstringPlayerName(message)
    ThefeedSetBackgroundColorForNextPost(6) -- 6 pour jaune, tu peux changer le nombre pour d'autres couleurs
    DrawNotification(false, true)
end



function MenuMain()
    RageUI.Checkbox("Mode Staff", nil, adminStaffmode, {}, {
        onSelected = function(Index)
            adminStaffmode = Index
        end,
        onChecked = function()
            -- functionBoolRefresh()
            flashdevStaffMode = true
            TriggerServerEvent('flashdevAdmin:ChangeStaffMode', 'on')
            flashdevHelper:onStaffModeON()
        end,
        onUnChecked = function()
            flashdevHelper:onStaffModeOFF()
            if noclipActive then
                ExecuteCommand('flashdevNoclip')
            end
            flashdevStaffMode = false
            isNameShown = false
            TriggerServerEvent('flashdevAdmin:ChangeStaffMode', 'off')
            adminPseudo = false
            boolPseudo = false
            for i, v in pairs(flashdev.GamerTags) do
                RemoveMpGamerTag(v.tags)
            end
            flashdev.GamerTags = {};
            SetEntityVisible(PlayerPedId(), true)
            boolHud = false
            boolInvincible = false
            boolSuperjump = false
            boolCoords = false
            boolSupersprint = false
        end
    })
    if adminStaffmode then
        if flashdevHelper:getAcces(player, 'subPlayers') then
            RageUI.Button('Voir la liste des joueurs en ligne', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                onSelected = function()
                    -- flashdevAdmin:retrievePlayers OLD
                end
            }, adminPlayers)
        else
            RageUI.Button('Voir la liste des joueurs en ligne', nil, {}, false, {})
        end
        if flashdevHelper:getAcces(player, 'subReports') then
            RageUI.Button('Liste des reports ', nil, {RightLabel = flashdevConfig.RightLabel}, true, {}, adminReports)
        else
            RageUI.Button('Liste des reports ', nil, {}, false, {})
        end
        if flashdevHelper:getAcces(player, 'subPersonnel') then
            RageUI.Button('Options personnel', nil, { RightLabel = flashdevConfig.RightLabel }, true, {}, adminPerso)
        else
            RageUI.Button('Options personnel', nil, {}, false, {})
        end
        if flashdevHelper:getAcces(player, 'subPersonnel') then
            RageUI.Button('Mettre un joueur sous surveillance', nil, { RightLabel = "Mettre" }, true, {
                onSelected = function()

                    local uuidInput = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez l'uuid du joueur à mettre en surveillance", '', 20)


                    if uuidInput then

                        raisonInput = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez la raison de la surveillance", '', 20)
                        
                        if raisonInput and raisonInput ~= "" then

                            ExecuteCommand("surveillance " .. uuidInput .. " " .. raisonInput)
                        else
                            print("Erreur : la raison de la surveillance est requise.")
                        end
                    else
                        print("Erreur : L'UUID doit être composé de 3 lettres suivies de 3 chiffres.")
                    end
                end
            })
        end
        if flashdevHelper:getAcces(player, 'subPersonnel') then
            RageUI.Button('Gérer les props', nil, { RightLabel = flashdevConfig.RightLabel }, true, {}, propss)
        else
            RageUI.Button('Options personnel', nil, {}, false, {})
        end
--[[        if flashdevHelper:getAcces(player, 'subPersonnel') then
            RageUI.Button('Zone Légal', nil, { RightLabel = flashdevConfig.RightLabel }, true, {}, zonelegal)
        else
            RageUI.Button('Options personnel', nil, {}, false, {})
        end
        if flashdevHelper:getAcces(player, 'subPersonnel') then
            RageUI.Button('Zone Illégal', nil, { RightLabel = flashdevConfig.RightLabel }, true, {}, zoneillegal)
        else
            RageUI.Button('Options personnel', nil, {}, false, {})
        end]]
        if player.rank == 'owner' then
            RageUI.List("Faire une annonce", annonceTypes, selectedAnnonceIndex, nil, {}, true, {
                onListChange = function(index)
                    selectedAnnonceIndex = index 
                end,
            
                onSelected = function()

                    local message = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez le message de l'annonce", '', 100)
                    
                    if message then

                        local playerId = PlayerId()
                        local adminName = GetPlayerName(playerId) 
                        
                  
                        if adminName and adminName ~= "" then
                            if selectedAnnonceIndex == 1 then

                                TriggerEvent('txcl:showAnnouncement', message, adminName)

                            elseif selectedAnnonceIndex == 2 then
                             
                                SendGtaStyleNotification("~b~ANNONCE", message, 5)

                            end
                        else
                            print("Erreur: Le pseudo de l'admin est invalide.")
                        end
                    else
                        print("Aucun texte d'annonce saisi.")
                    end
                end
                
                
            })
        end

        if player.rank == 'owner' then
            RageUI.List("Annonce ~g~Légal~s~/~r~Illégal", annonceJobsTypes, selectedJobsAnnonceIndex, nil, {}, true, {
                onListChange = function(index)
                    selectedJobsAnnonceIndex = index 
                end,
                onSelected = function()
                    -- Demande le nom du job
                    local jobName = KeyboardInput('flashdev_RECHERCHE_SYS', "Entrez le nom du job", '', 50)
                    if jobName and jobName ~= "" then
                            local playerId = PlayerId()
                            local adminName = GetPlayerName(playerId)
        
                            if adminName and adminName ~= "" then
                                if selectedJobsAnnonceIndex == 1 then
                                    -- Notification pour annonce légale
                                    SendGtaStyleNotification("~g~Légal", 'Le job ~g~"' .. jobName .. '" ~w~est disponible à la reprise !', 5)

                                elseif selectedJobsAnnonceIndex == 2 then
                                    -- Notification pour annonce illégale
                                    SendGtaStyleNotification("~r~Illégal", "Le job ~r~" .. jobName .. " ~w~est disponible à la reprise !", 5)
                                end
                            else
                                print("Erreur: Le pseudo de l'admin est invalide.")
                            end
                    else
                        print("Nom du job invalide ou non saisi.")
                    end
                end
            })
        end
        
        
        if player.rank == 'owner' then
            RageUI.Button('Options Anticheat', nil, { RightLabel = flashdevConfig.RightLabel }, true, {}, anticheatt)
        end
        
        if player.rank == 'owner' then
            RageUI.Button('Gérer les builders', nil, { RightLabel = "~r~SOON" }, true, {}, sssssssss) -- builders
        end

        if player.rank == 'owner' then
            RageUI.Button('Gestion du Serveur', nil, { RightLabel = flashdevConfig.RightLabel }, true, {}, gestionserv)
        end

--[[        if player.rank == 'owner' then
            RageUI.Button('Gérer les Ranks', nil, { RightLabel = flashdevConfig.RightLabel }, true, {}, ranks)
        end]]
        
        
    end
end
