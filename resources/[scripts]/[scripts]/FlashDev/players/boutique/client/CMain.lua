ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local DynaCoins = 0
local BoutiqueMain = nil

ESX.TriggerServerCallback('bdv:boutique:getPoints', function(result)
    DynaCoins = result
end)

RegisterNetEvent('boutique:updatePoints')
AddEventHandler('boutique:updatePoints', function()
    ESX.TriggerServerCallback('bdv:boutique:getPoints', function(result)
        DynaCoins = result
    end)
end)

-- Fonction pour ouvrir la boutique
function OpenBoutique()
    if BoutiqueMain then
        RageUI.Visible(BoutiqueMain, not RageUI.Visible(BoutiqueMain))
        return
    end

    BoutiqueMain = RageUI.CreateMenu('Boutique', "Boutique")
    local adminboutique = RageUI.CreateMenu('Boutique', "Boutique")
    local Proprietes = RageUI.CreateSubMenu(BoutiqueMain, 'Boutique', "Propriétés")
    local playerServerId = GetPlayerServerId(PlayerId())

    RageUI.Visible(BoutiqueMain, true)

    -- Demander l'UUID du joueur au serveur via le callback
    ESX.TriggerServerCallback('getUUID', function(playerUUID)
        Citizen.CreateThread(function()
            while BoutiqueMain do
                Citizen.Wait(5)
                RageUI.IsVisible(BoutiqueMain, function()

                    if playerUUID then
                        RageUI.Separator("UUID : ~r~" .. playerUUID)
                    else
                        RageUI.Separator("UUID non trouvé")
                    end
                    
                    RageUI.Separator("Sweaty Coins : ~p~"..DynaCoins.."")
                    RageUI.Separator("")

                    RageUI.Button('Armes', nil, {RightLabel = "→", }, true, {
                        onSelected = function()
                            OpenBoutiqueWeapon(DynaCoins)
                        end
                    })

                    RageUI.Button('Véhicules', nil, {RightLabel = "→"}, true, {
                        onSelected = function()
                            OpenBoutiqueVehicles(DynaCoins)
                        end
                    })

                    RageUI.Button('Grade', nil, {RightLabel = "→"}, true, {
                        onSelected = function()
                            OpenBoutiqueVip()
                        end
                    })

                    RageUI.Button('Propriétés', nil, {RightLabel = ""}, true, {
                        onSelected = function()
                            OpenProprietes()
                        end
                    })

                    RageUI.Button('Divers', nil, {RightLabel = "→"}, true, {
                        onSelected = function()
                            OpenDiversBdv()
                        end
                    })

                    RageUI.Button('Informations', nil, {RightLabel = "→"}, true, {
                        onSelected = function()
                            OpenInformationBdv()
                        end
                    })

                end, function()
                end)

                if not RageUI.Visible(BoutiqueMain) then
                    BoutiqueMain = RMenu:DeleteType('BoutiqueMain', true)
                end
            end
        end)
    end)
end

-- Commande pour ouvrir la boutique
RegisterCommand("f1", function()
    OpenBoutique()
end, false)


RegisterKeyMapping('F1', 'Menu ~p~Boutique', 'keyboard', 'F1')

function OpenDiversBdv()
    local DivesrBdv = RageUI.CreateMenu('Boutique', "Grades")
    RageUI.Visible(DivesrBdv, not RageUI.Visible(DivesrBdv))
    while DivesrBdv do
        Citizen.Wait(5)
        RageUI.IsVisible(DivesrBdv, function()

            RageUI.Button('Jeton customisation de véhicule', nil, {RightLabel = "1000 Sweaty Coins", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/SweatyLife")
                end
            })
                
            RageUI.Button('Véhicule Exclusif Unique', nil, {RightLabel = "25000 Sweaty Coins", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })

            RageUI.Separator("")

            RageUI.Button('Point d\'armes de gang/orga Légéres', nil, {RightLabel = "10000 Sweaty Coins", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    TriggerServerEvent("bdv:boutique:buypack1")
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })

            RageUI.Button('Point d\'armes de gang/orga Lourdes', nil, {RightLabel = "15000 Sweaty Coins", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    TriggerServerEvent("bdv:boutique:buypack2")
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })
            
            RageUI.Button('Point d\'armes de gang/orga Complet', nil, {RightLabel = "20000 Sweaty Coins", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    TriggerServerEvent("bdv:boutique:buypack3")
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })

            RageUI.Separator("")

            RageUI.Button('~b~Main Team Bleu', nil, {RightLabel = "→", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })

            RageUI.Button('~y~Main Team Jaune', nil, {RightLabel = "→", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })

            RageUI.Button('~o~Main Team Orange', nil, {RightLabel = "→", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })
            
        end, function()
        end)

        if not RageUI.Visible(DivesrBdv) then
            DivesrBdv = RMenu:DeleteType('DivesrBdv', true)
        end
    end
end

function OpenInformationBdv()
    local InfoBdv = RageUI.CreateMenu('Boutique', "Grades")
    RageUI.Visible(InfoBdv, not RageUI.Visible(InfoBdv))
    while InfoBdv do
        Citizen.Wait(5)
        RageUI.IsVisible(InfoBdv, function()

            RageUI.Button('UUID : ~r~'..GetPlayerServerId(PlayerId())..'','', nil, {}, true, {
                onSelected = function()
                end
            })


            RageUI.Button('Grade : default', nil, {}, true, {
                onSelected = function()
                end
            })

            RageUI.Button('Sweaty Coins : ~y~'..DynaCoins..'','', nil, {}, true, {
                onSelected = function()
                end
            })
                
            RageUI.Button('Contact : discord.gg/sweatylife', nil, {}, true, {
                onSelected = function()
                end
            }) 
            
        end, function()
        end)

        if not RageUI.Visible(InfoBdv) then
            InfoBdv = RMenu:DeleteType('InfoBdv', true)
        end
    end
end

function OpenGradeForBdv()
    local GradeForBdv = RageUI.CreateMenu('Boutique', "Grades")
    RageUI.Visible(GradeForBdv, not RageUI.Visible(GradeForBdv))
    while GradeForBdv do
        Citizen.Wait(5)
        RageUI.IsVisible(GradeForBdv, function()
                
            RageUI.Button('Grade ~y~VIP~s (1 Mois)~', nil, {RightLabel = "2500 Sweaty Coins", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    ESX.ShowNotification("Vous avez acheté le VIP pour ~g~1 Mois")
                end
            })

            
        end, function()
        end)

        if not RageUI.Visible(GradeForBdv)  then
            GradeForBdv = RMenu:DeleteType('GradeForBdv', true)
        end
    end
end


function OpenProprietes()
    local Proprietes = RageUI.CreateMenu('Boutique', "Grades")
    RageUI.Visible(Proprietes, not RageUI.Visible(Proprietes))
    while Proprietes do
        Citizen.Wait(5)
        RageUI.IsVisible(Proprietes, function()
                
            RageUI.Button('Bunker', nil, {RightLabel = "15000 Sweaty Coins", }, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    ESX.ShowNotification("Merci de faire un ticket sur le discord ! .gg/sweatylife")
                end
            })

            
        end, function()
        end)

        if not RageUI.Visible(Proprietes)  then
            Proprietes = RMenu:DeleteType('Proprietes', true)
        end
    end
end