-- Variables pour le menu RageUI
OpenMenu = false
local mainMenu = RageUI.CreateMenu("Magasin", "Achetez des objets ici", 0, 0, nil, nil, 0, 255, 255, 255)
local subMenu = RageUI.CreateSubMenu(mainMenu, "Nourritures", "Achetez de la nourriture")
local subBoisson = RageUI.CreateSubMenu(mainMenu, "Boissons", "Achetez des boissons")
local subDivers = RageUI.CreateSubMenu(mainMenu, "Divers", "Achetez des objets divers")

-- Fermeture du menu principal
mainMenu.Closed = function()
    OpenMenu = false
end

-- Fonction d'ouverture du menu
function ShopMenu()
    if OpenMenu then
        OpenMenu = false
        RageUI.Visible(mainMenu, false)
        return
    else
        OpenMenu = true
        RageUI.Visible(mainMenu, true)

        -- Thread pour afficher les menus
        CreateThread(function()
            while OpenMenu do
                Wait(1)

                -- Affichage du menu principal
                RageUI.IsVisible(mainMenu, function()
                    -- Boutons pour les sous-menus
                    RageUI.Button("Nourritures", nil, {RightLabel = "→"}, true, {}, subMenu)
                    RageUI.Button("Boissons", nil, {RightLabel = "→"}, true, {}, subBoisson)
                    RageUI.Button("Divers", nil, {RightLabel = "→"}, true, {}, subDivers)
                end)

                -- Affichage du sous-menu Nourritures
                RageUI.IsVisible(subMenu, function()
                    for _, v in pairs(ServerConfigLTD.Nourritures) do
                        RageUI.Button(v.nom, nil, {RightLabel = "~g~" .. v.prix .. "$"}, true, {
                            onSelected = function()
                                -- Envoi de l'événement pour acheter l'item
                                TriggerServerEvent('Ramoune:BuyItem', v)
                            end
                        })
                    end
                end)

                -- Affichage du sous-menu Boissons
                RageUI.IsVisible(subBoisson, function()
                    for _, v in pairs(ServerConfigLTD.Boissons) do
                        RageUI.Button(v.nom, nil, {RightLabel = "~g~" .. v.prix .. "$"}, true, {
                            onSelected = function()
                                -- Envoi de l'événement pour acheter l'item
                                TriggerServerEvent('Ramoune:BuyItem', v)
                            end
                        })
                    end
                end)

                -- Affichage du sous-menu Divers
                RageUI.IsVisible(subDivers, function()
                    for _, v in pairs(ServerConfigLTD.Divers) do
                        RageUI.Button(v.nom, nil, {RightLabel = "~g~" .. v.prix .. "$"}, true, {
                            onSelected = function()
                                -- Envoi de l'événement pour acheter l'item
                                TriggerServerEvent('Ramoune:BuyItem', v)
                            end
                        })
                    end
                end)
            end
        end)
    end
end
