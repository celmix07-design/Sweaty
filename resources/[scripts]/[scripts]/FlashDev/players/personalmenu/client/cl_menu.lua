openMenuF5 = function()

    local mainf5 = RageUI.CreateMenu("", "Menu intéraction")
    
    --Menu Principaux

    local invetory = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")
    local portefeuille = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")
    local vetmenu = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")
    local vehicle = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")
    local radio = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")
    local diversmenu = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")
    local pubs = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")
    local Passe = RageUI.CreateSubMenu(mainf5, "", "Bienvenue sur notre passe")
    local allinvent = RageUI.CreateSubMenu(mainf5, "", "Menu intéraction")

    local vip = RageUI.CreateSubMenu(mainf5, "", "Menu VIP")
    local PedsSubMenu = RageUI.CreateSubMenu(vip, "", "Peds disponibles")
    local PropsSubMenu = RageUI.CreateSubMenu(vip, "", "Props disponibles")
    local DeletePropsSubMenu = RageUI.CreateSubMenu(vip, "", "Suppression props")
    local PedsSubCusMenu = RageUI.CreateSubMenu(vip, "", "Personnalisation")
    local CustomMenu = RageUI.CreateSubMenu(vip, "", "Bienvenue sur notre boutique")

    local actioninventory = RageUI.CreateSubMenu(invetory, "", "Menu intéraction")
    local actionweapon = RageUI.CreateSubMenu(allinvent, "", "Menu intéraction")
    local gestion = RageUI.CreateSubMenu(portefeuille, "", "Menu intéraction")
    local gestionjob = RageUI.CreateSubMenu(gestion, "", "Menu intéraction")
    local gestionjob2 = RageUI.CreateSubMenu(gestion, "", "Menu intéraction")
    local gestionlicense = RageUI.CreateSubMenu(portefeuille, "", "Menu intéraction")
    local warn = RageUI.CreateSubMenu(diversmenu, "", "Menu intéraction")
    local entreprise = RageUI.CreateSubMenu(diversmenu, "", "Menu intéraction")
    local key = RageUI.CreateSubMenu(diversmenu, "", "Menu intéraction")
    local weapon = RageUI.CreateSubMenu(diversmenu, "", "Menu intéraction")
    local gf = RageUI.CreateSubMenu(diversmenu, "", "Menu intéraction")
    mainf5.Closed = function()end 
    radio.EnableMouse = true
    CustomMenu.onIndexChange = function(index)
        if (selected ~= nil) then
            GiveWeaponComponentToPed(PlayerPedId(), GetHashKey(selected.name), selected.components[index].hash)
            if (selected.components[index - 1] ~= nil) and (selected.components[index - 1].hash ~= nil) then
                RemoveWeaponComponentFromPed(PlayerPedId(), GetHashKey(selected.name), selected.components[index - 1].hash)
            end
            if (index == 1) then
                RemoveWeaponComponentFromPed(PlayerPedId(), GetHashKey(selected.name), selected.components[#selected.components].hash)
            end
        end
    end

    RageUI.Visible(mainf5, not RageUI.Visible(mainf5))

    -- Variables to store player's last position before entering gunfight zone
    local lastPosition = nil
    local inGunfightZone = false

    while mainf5 do
        Wait(5)

        RageUI.IsVisible(mainf5, function()

            local viptext = GetVIP() == 1 or GetVIP() == true and 'Premium' or 'Aucun'

            RageUI.Button("Inventaire", "Accéder à votre inventaire", {RightLabel = ">"}, true, {}, allinvent)

            RageUI.Button("Vêtements", "Actions sur vos vêtements", {RightLabel = ">"}, true, {}, vetmenu)

            RageUI.Button("Animation", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    ExecuteCommand("menuanimation")
                end
            })

            RageUI.Button("Menu Peds", "Vos Peds", {RightLabel = ">"}, true, {}, vetmenu)

            RageUI.Button("Entreprise Ouvertes", "Animation sur votre Personnage", {RightLabel = ">"}, true, {}, entreprise)

            if GetSafeZone() then
                RageUI.Button("Aller dans une zone gunfight", "Accedez a la Zone GunFight", {RightLabel = ">"}, true, {}, gf)
            else
                RageUI.Button("Aller dans une zone gunfight", "Vous devez entre dans une Zone Safe", {RightLabel = ">"}, false, {}, gf)
            end

            RageUI.Button("Aller dans la zone AimLab", "Vos Peds", {RightLabel = ">"}, true, {}, vetmenu)

            if IsPedSittingInAnyVehicle(PlayerPedId()) then 
                RageUI.Button('Gestion véhicule', 'Actions sur le véhicule', {RightLabel = ">"}, true, {}, vehicle)
            end


            RageUI.Button("Divers", "Actions diverses", {RightLabel = ">"}, true, {}, diversmenu)
        end, function()
        end)

        RageUI.IsVisible(gestion, function()
            if ESX.PlayerData.job.grade_name == "boss" then 
                RageUI.Button("Gestion Entreprise", nil, {RightLabel = ">"}, true, {
                    onSelected = function()
                        GetSocietyMoney()
                    end
                }, gestionjob)
            end

            -- if ESX.PlayerData.job2.grade_name == "boss" then 
            --     RageUI.Button("Gestion Organisation", nil, {RightLabel = ">"}, true, {}, gestionjob2)
            -- end
        end, function()
        end)

        RageUI.IsVisible(gf, function()
                RageUI.Button("Casse d'avions", nil, {RightLabel = ">"}, true, {
                    onSelected = function()
                        if not inGunfightZone then
                            lastPosition = GetEntityCoords(PlayerPedId())
                            inGunfightZone = true
                        end
                        SetEntityCoords(PlayerPedId(), 2505.1496582031, 4980.5, 44.560768127441, false, false, false, false)
                    end
                })
                RageUI.Button("Ferme", nil, {RightLabel = ">"}, true, {
                    onSelected = function()
                        if not inGunfightZone then
                            lastPosition = GetEntityCoords(PlayerPedId())
                            inGunfightZone = true
                        end
                        SetEntityCoords(PlayerPedId(), 0, 0, 0, false, false, false, false)
                    end
                })
                RageUI.Button("Bateaux", nil, {RightLabel = ">"}, true, {
                    onSelected = function()
                        if not inGunfightZone then
                            lastPosition = GetEntityCoords(PlayerPedId())
                            inGunfightZone = true
                        end
                        SetEntityCoords(PlayerPedId(), 0, 0, 0, false, false, false, false)
                    end
                })
                
                RageUI.Separator("↓ Quitter la zone ↓")
                
                RageUI.Button("Retourner à ma position précédente", nil, {RightLabel = ">"}, inGunfightZone, {
                    onSelected = function()
                        if lastPosition ~= nil then
                            SetEntityCoords(PlayerPedId(), lastPosition.x, lastPosition.y, lastPosition.z, false, false, false, false)
                            inGunfightZone = false
                            ESX.ShowNotification("~g~Vous avez quitté la zone gunfight")
                        else
                            ESX.ShowNotification("~r~Aucune position précédente enregistrée")
                        end
                    end
                })
        end, function()
        end)

        RageUI.IsVisible(allinvent, function()
            RageUI.Button("Portefeuille", nil, {RightLabel = "👛"}, true, {
                onSelected = function()
                end
            }, portefeuille)
            RageUI.Button("Clés  "..tostring(count), nil, {RightLabel = "🔑"}, true, {
                onSelected = function()
                    ExecuteCommand("key")
                    RageUI.CloseAll()
                end
            })
            RageUI.Button("Items "..GetCurrentWeight() + 0.0 .. '/' .. ESX.PlayerData.maxWeight + 0.0, nil, {RightLabel = "📦"}, true, {
                onSelected = function()
                end
            }, invetory)
            RageUI.Button("Armes", nil, {RightLabel = "🔫"}, true, {
                onSelected = function()
                end
            }, weapon)
            RageUI.Button("Armes Permanentes", nil, {RightLabel = "🏆"}, true, {
                onSelected = function()
                    GetSocietyMoney()
                end
            }, invetory)
        end, function()
        end)

        RageUI.IsVisible(weapon, function()

            if #Player.WeaponData > 0 then
                for i = 1, #Player.WeaponData, 1 do
                    if HasPedGotWeapon(PlayerPedId(), Player.WeaponData[i].hash, false) then
                        local ammo = GetAmmoInPedWeapon(PlayerPedId(), Player.WeaponData[i].hash)
                        RageUI.Button(""..Player.WeaponData[i].label..' ('..ammo..') ', nil, { RightLabel = "" }, true, {
                            onSelected = function()
                                ammoo = ammo 
                                name = Player.WeaponData[i].name 
                                label = Player.WeaponData[i].label
                            end
                        }, actionweapon)
                    end
                end
            else
                RageUI.Separator("~r~Aucune Armes")
            end
        end, function()
        end)

        RageUI.IsVisible(invetory, function()
            ESX.PlayerData = ESX.GetPlayerData()

            if PNLRPMenu.Item then 
                if #ESX.PlayerData.inventory > 0 then
                    for k, v in pairs(ESX.PlayerData.inventory) do 
                        if v.count > 0 then 
                            RageUI.Button(""..v.label.." ("..v.count..")", nil,  {RightLabel = ""}, not itemCooldown, {
                                onSelected = function()
                                    count = v.count 
                                    label  = v.label
                                    name = v.name
                                    remove = v.canRemove
                                    Wait(100)
                                end
                            }, actioninventory)
                        end
                    end
                else
                    RageUI.Separator("Aucun Item")
                end
            end

            if PNLRPMenu.Weapon then 
                if #Player.WeaponData > 0 then 
                    for i = 1, #Player.WeaponData, 1 do
                        if HasPedGotWeapon(PlayerPedId(), Player.WeaponData[i].hash, false) then
                            local ammo = GetAmmoInPedWeapon(PlayerPedId(), Player.WeaponData[i].hash)
                            RageUI.Button(""..Player.WeaponData[i].label, nil, { RightLabel = "Munition(s) : x"..ammo }, true, {
                                onSelected = function()
                                    ammoo = ammo 
                                    name = Player.WeaponData[i].name 
                                    label = Player.WeaponData[i].label
                                end
                            }, actionweapon)
                        end
                    end
                else
                    RageUI.Separator("~r~Aucune Armes")
                end
            end

            if PNLRPMenu.Vetement then 
                if ClothesPlayer ~= nil  then 
                    RageUI.Separator("Vetement")
                    for k, v in pairs(ClothesPlayer) do 
                        if v.label ~= nil and v.type == "vetement" and v.equip ~= "n" then 
                            RageUI.List("> Tenue "..v.label, {"Equiper", "Renomer", "Supprimer", "Donner"}, PNLRPMenu.IndexVetement, nil, {}, true, {
                                onListChange = function(Index)
                                    PNLRPMenu.IndexVetement = Index
                                end,
                                onSelected = function(Index)
                                    if Index == 1 then 
                                        ExecuteCommand("me équipe une tenue")
                                        TriggerEvent("skinchanger:getSkin", function(skin)
                                            TriggerEvent("skinchanger:loadClothes", skin, json.decode(v.skin))
                                        end)
                                        TriggerEvent("skinchanger:getSkin", function(skin)
                                           TriggerServerEvent("esx_skin:save", skin)
                                        end)
                                    elseif Index == 2 then 
                                        local newname = KeyboardInput("Nouveau nom","Nouveau nom", "", 15)
                                        if newname then 
                                           TriggerServerEvent("ewen:RenameTenue", v.id, newname)
                                        end
                                    elseif Index == 3 then 
                                       TriggerServerEvent('ronflex:deletetenue', v.id)
                                    elseif Index == 4 then 
                                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                                        if closestDistance ~= -1 and closestDistance <= 3 then
                                            local closestPed = GetPlayerPed(closestPlayer)
                                           TriggerServerEvent("ronflex:donnertenue", GetPlayerServerId(closestPlayer), v.id)
                                            RageUI.CloseAll()
                                        else
                                            ESX.ShowNotification("Personne aux alentours")
                                        end
                                    end
                                end,
                              
                            })
                        end
                    end
                else
                    RageUI.Separator("Aucune Tenue")
                end
            end

            if PNLRPMenu.AccesoiresMenu then 
                if ClothesPlayer ~= nil then 
                    RageUI.Separator("Accesoires")
                    if not ClothesPlayer ~= nil then
                        for k, v in pairs(ClothesPlayer) do 
                            if v.label ~= nil and v.type ~= "vetement" then 
                                RageUI.List("> "..v.type..' '..v.label, {"Equiper", "Renomer", "Supprimer", "Donner"}, PNLRPMenu.IndexVetement, nil, {}, true, {
                                    onListChange = function(Index)
                                        PNLRPMenu.IndexVetement = Index
                                    end,
                                    onSelected = function(Index)
                                        if Index == 1 then 
                                            ExecuteCommand("me équipe un "..v.type)
                                            TriggerEvent("skinchanger:getSkin", function(skin)
                                                TriggerEvent("skinchanger:loadClothes", skin, json.decode(v.skin))
                                            end)
                                            TriggerEvent("skinchanger:getSkin", function(skin)
                                               TriggerServerEvent("esx_skin:save", skin)
                                            end)
                                        elseif Index == 2 then 
                                            local newname = KeyboardInput("Nouveau nom","Nouveau nom", "", 15)
                                            if newname then 
                                               TriggerServerEvent("ewen:RenameTenue", v.id, newname)
                                            end
                                        elseif Index == 3 then 
                                            ExecuteCommand("me supprime le/la "..v.type.." ")
                                            TriggerServerEvent('ronflex:deletetenue', v.id)
                                        elseif Index == 4 then 
                                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                                            if closestDistance ~= -1 and closestDistance <= 3 then
                                                local closestPed = GetPlayerPed(closestPlayer)
                                               TriggerServerEvent("ronflex:donnertenue", GetPlayerServerId(closestPlayer), v.id)
                                                RageUI.CloseAll()
                                            else
                                                ESX.ShowNotification("Personne aux alentours")
                                            end
                                        end
                                    end
                                })
                            end
                        end
                    end
                else
                    RageUI.Separator("Aucun Accésoire")
                end
            end

        end, function()
        end)

        RageUI.IsVisible(actioninventory, function()

            RageUI.Separator("Nom : "..tostring(label).." ~s~/ Quantité : ~g~"..tostring(count).."")

            if PermanentItem[name] ~= nil then 
                RageUI.Separator("Vous ne pouvez pas donner cette item")

            else

                RageUI.Button("> Utilser", nil, {RightLabel = ">"}, not itemCooldown, {
                    onSelected = function()
                        itemCooldown = true
                        typee = "use"
                        TriggerServerEvent('esx:useItem', name)
                        ExecuteCommand("me utilise x1 "..label)
                        count = count - 1
                        if count < 0 then 
                            RageUI.GoBack()
                        end
                        Citizen.SetTimeout(1500, function() itemCooldown = false end)
                    end
                })

                RageUI.Button("> Donner", nil, {RightLabel = ">"}, not itemCooldown, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end,
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        local check, quantity = CheckQuantity(KeyboardInput("", "Indiquer le nombre à donner", "", 20))
                        if check then 
                            local closestPed = GetPlayerPed(closestPlayer)
                            if tonumber(quantity) > tonumber(count) then 
                                ESX.ShowNotification('Vous n\'en n\'avez pas asser')
                            else
                                --if not ESX.ContribItem(name) then 
                                    itemCooldown = true
                                    TriggerServerEvent('esx:giveInventoryItem', GetPlayerServerId(closestPlayer), 'item_standard', name, quantity)
                                    ExecuteCommand("me donne un/une "..label.." à la personne")
                                    RageUI.GoBack()
                                    Citizen.SetTimeout(1500, function() itemCooldown = false end)
                                --else
                                    --ESX.ShowNotification('Vous ne pouvez pas donner cette objets')
                                --end
                            end
                        else
                            ESX.ShowNotification('Arguments Manquants !')
                        end
                    end
                })
            end
            
        end , function()
        end)

        RageUI.IsVisible(actionweapon, function()
            RageUI.Separator("Nom : "..tostring(label).." ~s~/ Balles : ~g~"..tostring(ammoo).."")

            if PermanantWeapon[name] ~= nil then 
                RageUI.Separator("Vous ne pouvez pas donner cette arme")

            else
                RageUI.Button("> Donner", nil, {RightLabel = ">"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end,
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
    
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            local closestPed = GetPlayerPed(closestPlayer)
                            TriggerServerEvent("esx:giveInventoryItem", GetPlayerServerId(closestPlayer), "item_weapon", name, nil)
                            RageUI.CloseAll()
                        else
                            ESX.ShowNotification("Personne aux alentours")
                        end
                    end
                })
            end

        end, function()
        end)

        RageUI.IsVisible(portefeuille, function()

            local player, closestplayer = ESX.Game.GetClosestPlayer()

            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'black_money'  then
                    RageUI.Button('Argent Sale: ~r~'..ESX.PlayerData.accounts[i].money.."$", nil, {RightLabel = ""}, true, {
                        onActive = function()
                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                            if closestDistance ~= -1 and closestDistance <= 3 then
                                PlayerMakrer(closestPlayer)
                            end
                        end,
                        onSelected = function()
                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                            local check, quantity = CheckQuantity(KeyboardInput("Nombres d'argent que vous voulez donner", '', '', 100))
                            if check then 
                                local closestPed = GetPlayerPed(closestPlayer)
                                if not IsPedSittingInAnyVehicle(closestPed) then
                                    TriggerServerEvent('esx:giveInventoryItem', GetPlayerServerId(closestPlayer), 'item_account', "black_money", quantity)
                                    RageUI.GoBack()
                                else
                                    ESX.ShowNotification("Vous ne pouvez pas faire ceci dans un véhicule !")
                                end
                            else
                                ESX.ShowNotification("Arguments Inssufisant")
                            end
                        end
                    })
                end
            end

            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'money'  then
                    RageUI.Button('Liquide: ~g~'..ESX.PlayerData.accounts[i].money.."$", nil, {RightLabel = ""}, true, {
                        onActive = function()
                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                            if closestDistance ~= -1 and closestDistance <= 3 then
                                PlayerMakrer(closestPlayer)
                            end
                        end,
                        onSelected = function()
                            local check, quantity = CheckQuantity(KeyboardInput("Nombres d'argent que vous voulez donner", '', '', 100))
                            if check then 
                                local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()

                                if closestDistance ~= -1 and closestDistance <= 3 then
                                    local closestPed = GetPlayerPed(closestPlayer)
                                    if not IsPedSittingInAnyVehicle(closestPed) then
                                        TriggerServerEvent('esx:giveInventoryItem', GetPlayerServerId(closestPlayer), 'item_account', "money", quantity)
                                        RageUI.GoBack()
                                    else
                                        ESX.ShowNotification("Vous ne pouvez pas faire ceci dans un véhicule !")
                                    end
                                else
                                    ESX.ShowNotification('Aucun joueur proche !')
                                end
                            else
                                ESX.ShowNotification("Arguments Inssufisant")
                            end
                        end
                    })
                end
            end

            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'bank'  then
                    RageUI.Button('Dynacoins: ~y~'..DynaCoins.."", nil, {RightLabel = ""}, true, {})
                end
            end

            if ESX.PlayerData.job.grade_name == "boss" or ESX.PlayerData.job2.grade_name == "boss" then
                RageUI.Button("Gestion", nil, {RightLabel = ">"}, true, {}, gestion)
            end

            RageUI.Separator("")
            RageUI.Button('Metiers : '..ESX.PlayerData.job.label..' - '..ESX.PlayerData.job.grade_label, nil, {RightLabel = nil}, true, {}, portefeuille)
            RageUI.Button('Organisation : '..ESX.PlayerData.job2.label..' - '..ESX.PlayerData.job2.grade_label, nil, {RightLabel = nil}, true, {}, portefeuille)
            RageUI.Separator("")
            RageUI.Button("Montrer sa carte d'identité", nil, {RightLabel = '>'}, true, {
                onActive = function()
                    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                    if closestDistance ~= -1 and closestDistance <= 3 then
                        PlayerMakrer(closestPlayer)
                    end
                end,
                onSelected = function()
                    TriggerEvent('PNLRP:RequestShowCard', 'player')
                end
            })

            RageUI.Button("Regarder sa carte d'identité", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    TriggerEvent('PNLRP:RequestShowCard', 'me')
                end
            })

        end, function()
        end)

        RageUI.IsVisible(vehicle, function()

            local pVeh = GetVehiclePedIsUsing(PlayerPedId())

            RageUI.Button("Allumer / Eteindre le moteur", nil, {RightLabel = PNLRPMenu.Statut}, true, {
                onSelected = function()
                    if GetIsVehicleEngineRunning(pVeh) then
                        PNLRPMenu.Statut = "Eteint"

                        SetVehicleEngineOn(pVeh, false, false, true)
                        SetVehicleUndriveable(pVeh, true)
                    elseif not GetIsVehicleEngineRunning(pVeh) then
                        PNLRPMenu.Statut = "~g~Allumé"

                        SetVehicleEngineOn(pVeh, true, false, true)
                        SetVehicleUndriveable(pVeh, false)
                    end
                end
            })

            RageUI.List("Ouvrir / Fermer porte", {"Avant gauche", "Avant Droite", "Arrière Gauche", "Arrière Droite", "Capot", "Coffre"}, PNLRPMenu.Indexdoor, nil, {}, true, {
                onListChange = function(index)
                    PNLRPMenu.Indexdoor = index 
                end,
                onSelected = function(index)
                    
                    if index == 1 then
                        if not PNLRPMenu.DoorState.FrontLeft then
                            PNLRPMenu.DoorState.FrontLeft = true
                            SetVehicleDoorOpen(pVeh, 0, false, false)
                        elseif PNLRPMenu.DoorState.FrontLeft then
                            PNLRPMenu.DoorState.FrontLeft = false
                            SetVehicleDoorShut(pVeh, 0, false, false)
                        end
                    elseif index == 2 then
                        if not PNLRPMenu.DoorState.FrontRight then
                            PNLRPMenu.DoorState.FrontRight = true
                            SetVehicleDoorOpen(pVeh, 1, false, false)
                        elseif PNLRPMenu.DoorState.FrontRight then
                            PNLRPMenu.DoorState.FrontRight = false
                            SetVehicleDoorShut(pVeh, 1, false, false)
                        end
                    elseif index == 3 then
                        if not PNLRPMenu.DoorState.BackLeft then
                            PNLRPMenu.DoorState.BackLeft = true
                            SetVehicleDoorOpen(pVeh, 2, false, false)
                        elseif PNLRPMenu.DoorState.BackLeft then
                            PNLRPMenu.DoorState.BackLeft = false
                            SetVehicleDoorShut(pVeh, 2, false, false)
                        end
                    elseif index == 4 then
                        if not PNLRPMenu.DoorState.BackRight then
                            PNLRPMenu.DoorState.BackRight = true
                            SetVehicleDoorOpen(pVeh, 3, false, false)
                        elseif PNLRPMenu.DoorState.BackRight then
                            PNLRPMenu.DoorState.BackRight = false
                            SetVehicleDoorShut(pVeh, 3, false, false)
                        end
                    elseif index == 5 then 
                        if not PNLRPMenu.DoorState.Hood then
                            PNLRPMenu.DoorState.Hood = true
                            SetVehicleDoorOpen(pVeh, 4, false, false)
                        elseif PNLRPMenu.DoorState.Hood then
                            PNLRPMenu.DoorState.Hood = false
                            SetVehicleDoorShut(pVeh, 4, false, false)
                        end
                    elseif index == 6 then 
                        if not PNLRPMenu.DoorState.Trunk then
                            PNLRPMenu.DoorState.Trunk = true
                            SetVehicleDoorOpen(pVeh, 5, false, false)
                        elseif PNLRPMenu.DoorState.Trunk then
                            PNLRPMenu.DoorState.Trunk = false
                            SetVehicleDoorShut(pVeh, 5, false, false)
                        end
                    end
                end
            })

            RageUI.Button("Fermer toutes les portes", nil, {RightLabel =  ">"}, true, {
                onSelected = function ()
                    for door = 0, 7 do
                        SetVehicleDoorShut(pVeh, door, false)
                    end
                end
            })

            RageUI.List("Limitateur", PNLRPMenu.voiture_limite, PNLRPMenu.LimitateurIndex, nil, {}, true, {
                onListChange = function(i, item)
                    PNLRPMenu.LimitateurIndex = i
                end,

                onSelected = function(i, item)
                    if i == 1 then
                        SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), 50.0/3.6)
                        ESX.ShowNotification("Limitateur de vitesse défini sur 50 km/h")
                    elseif i == 2 then  
                        SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), 80.0/3.6)
                        ESX.ShowNotification("Limitateur de vitesse défini sur 80 km/h")
                    elseif i == 3  then
                        SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), 130.0/3.6)
                        ESX.ShowNotification("Limitateur de vitesse défini sur 130 km/h")
                    elseif i == 4 then
                        local speed = KeyboardInput("Indiquer la vitesse", "Indiquer la viteese", "", 10)
                        if speed ~= nil or speed ~= tostring("") then 
                            SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), ESX.Math.Round(speed, 1)/3.6)
                            ESX.ShowNotification("Limitateur de vitesse défini sur "..speed..'km/h')
                        else
                            return
                        end
                    elseif i == 5 then 
                        SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), 10000.0/3.6)    
                        ESX.ShowNotification("Limitateur de vitesse désactivé")
                    end
                end
            })
        end, function()
        end)

        RageUI.IsVisible(entreprise, function()
            if ESX.GetPlayerData().job.name ~= 'unemployed' then
                RageUI.Checkbox("• ~r~Ouvrir ou fermer son entreprise", "Vous permet d'annoncer votre status dans le Status Entreprise vous devez le mettre obligatoirement si vous êtes présent à votre jobs en cas d'oublie ou d'abus vous serrez lourdement sanctionnée ", settings.service, {}, {
                    onChecked = function()
                        TriggerServerEvent('sCore:UpdateEntreprise', ESX.GetPlayerData().job.name, true)
                        settings.service = true
                    end,
                    onUnChecked = function()
                        TriggerServerEvent('sCore:UpdateEntreprise', ESX.GetPlayerData().job.name, false)
                        settings.service = false
                    end,
                    onSelected = function(Index)
                        settings.service = Index
                    end
                })
            end

            RageUI.Separator("_________________")

            for k,v in pairs(EntrePrises) do
                RageUI.Button(v.label, nil, {RightLabel = (v.status == 1 and "~g~Ouvert" or "~r~Fermé")}, true, {
                    onSelected = function()
                        ESX.TriggerServerCallback("Core:GetSocietyInfo", function(response)
                      --      ENTREPRISE_MOUNT = response.money;
                        end, v.name)

                        while ENTREPRISE_MOUNT == nil do
                            Citizen.Wait(5)
                        end
                    end
                })
            end


        end, function()
        end)

        RageUI.IsVisible(vetmenu, function()


            RageUI.List(" Vetement", {"Haut", "Bas", "Chaussures", "Sac", "Giltet par balle"}, PNLRPMenu.IndexClothes, nil, {LeftBadge = RageUI.BadgeStyle.Clothes}, true, {
                onListChange = function(index)
                    PNLRPMenu.IndexClothes = index 
                end, 
                onSelected = function(index)
                    ESX.TriggerServerCallback("esx_skin:getPlayerSkin", function(skin)
                        TriggerEvent("skinchanger:getSkin", function(skina)
                            if index == 1 then 
                                if skin.torso_1 ~= skina.torso_1 then
                                    ExecuteCommand("me remet son Haut")
                                    TriggerEvent("skinchanger:loadClothes", skina, { ["torso_1"] = skin.torso_1, ["torso_2"] = skin.torso_2, ["tshirt_1"] = skin.tshirt_1, ["tshirt_2"] = skin.tshirt_2, ["arms"] = skin.arms })
                                else
                                    ExecuteCommand("me retire son Haut")
                                    if skin.sex == 0 then
                                        TriggerEvent("skinchanger:loadClothes", skina, { ["torso_1"] = 15, ["torso_2"] = 0, ["tshirt_1"] = 15, ["tshirt_2"] = 0, ["arms"] = 15 })
                                    else
                                        TriggerEvent("skinchanger:loadClothes", skina, { ["torso_1"] = 15, ["torso_2"] = 0, ["tshirt_1"] = 15, ["tshirt_2"] = 0, ["arms"] = 15 })
                                    end
                                end
                            elseif index == 2 then 
                                if skin.pants_1 ~= skina.pants_1 then
                                    ExecuteCommand("me remet son Pantalon")
                                    TriggerEvent("skinchanger:loadClothes", skina, { ["pants_1"] = skin.pants_1, ["pants_2"] = skin.pants_2 })
                                else
                                    ExecuteCommand("me retire son Pantalon")
                                    if skin.sex == 0 then
                                        TriggerEvent("skinchanger:loadClothes", skina, { ["pants_1"] = 102, ["pants_2"] = 0 })
                                    else
                                        TriggerEvent("skinchanger:loadClothes", skina, { ["pants_1"] = 15, ["pants_2"] = 0 })
                                    end
                                end
                            elseif index == 3 then 
                                if skin.shoes_1 ~= skina.shoes_1 then
                                    ExecuteCommand("me remet ses Chaussures")
                                    TriggerEvent("skinchanger:loadClothes", skina, { ["shoes_1"] = skin.shoes_1, ["shoes_2"] = skin.shoes_2 })
                                else
                                    if skin.sex == 0 then
                                        ExecuteCommand("me enlève ses Chaussures")
                                        TriggerEvent("skinchanger:loadClothes", skina, { ["shoes_1"] = 99, ["shoes_2"] = 0 })
                                    else
                                        TriggerEvent("skinchanger:loadClothes", skina, { ["shoes_1"] = 51, ["shoes_2"] = 0 })
                                    end
                                end
                            elseif index == 4 then
                                if skin.bags_1 ~= skina.bags_1 then
                                    ExecuteCommand("me retire son Sac")
                                    TriggerEvent("skinchanger:loadClothes", skina, { ["bags_1"] = skin.bags_1, ["bags_2"] = skin.bags_2 })
                                else
                                    ExecuteCommand("me retire son Sac")
                                    TriggerEvent("skinchanger:loadClothes", skina, { ["bags_1"] = 0, ["bags_2"] = 0 })
                                end
                            elseif index == 5 then 
                                if skin.bproof_1 ~= skina.bproof_1 then
                                    ExecuteCommand("me retire son Gilet par balle")
                                    TriggerEvent("skinchanger:loadClothes", skina, { ["bproof_1"] = skin.bproof_1, ["bproof_2"] = skin.bproof_2 })
                                else
                                    ExecuteCommand("me retire son Gilet par balle")
                                    TriggerEvent("skinchanger:loadClothes", skina, { ["bproof_1"] = 0, ["bproof_2"] = 0 })
                                end
                            end
                        end)
                    end)
                end
            })

            RageUI.List(' Accesoires', {"Masque","Chapeau", "Lunette", "Boucle d'oreilles", "Chaine", "Montre", "Bracelet"}, PNLRPMenu.Indexaccesories, nil, {LeftBadge = RageUI.BadgeStyle.Mask}, true, {
                onListChange = function(Index)
                    PNLRPMenu.Indexaccesories = Index;
                end,

                onSelected = function(Index)
                    if Index == 1 then
                        Wait(250)
                        setAccess('mask', plyPed)
                    elseif Index == 2 then
                        Wait(250)
                        setAccess('helmet', plyPed)
                    elseif Index == 3 then
                        Wait(250)
                        setAccess('glasses', plyPed)
                    elseif Index == 4 then
                        Wait(250)
                        setAccess('ears', plyPed)
                    elseif Index == 5 then
                        Wait(250)
                        setAccess('chain', plyPed)
                    elseif Index == 6 then
                        Wait(250)
                        setAccess('watches', plyPed)
                    elseif Index == 7 then
                        Wait(250)
                        setAccess('bracelets', plyPed)
                    end
                end
            })

        end, function()
        end)

        RageUI.IsVisible(radio, function()

            RageUI.Button("Allumer / Eteindre", "Vous permet d'allumer ou d'éteindre la radio", {RightLabel = ">"}, true, {
                onSelected = function()
                    if not PNLRPMenu.TickRadio then 
                        PNLRPMenu.TickRadio = true 
                        pma:setVoiceProperty("radioEnabled", true)
                        ESX.ShowNotification("Radio Allumé !")
                    else
                        PNLRPMenu.TickRadio = false
                        pma:setRadioChannel(0)
                        pma:setVoiceProperty("radioEnabled", false)
                        ESX.ShowNotification("Radio Eteinte !")
                    end
                end
            })

            if PNLRPMenu.TickRadio then
                RageUI.Separator("Radio: ~g~Allumée")

                if PNLRPMenu.Bruitages then 
                    RageUI.Separator("Bruitages: ~g~Activés")
                else
                    RageUI.Separator("Bruitages: Désactivés")
                end

                if PNLRPMenu.VolumeRadio*100 <= 20 then 
                    ColorRadio = "~g~" 
                elseif PNLRPMenu.VolumeRadio*100 <= 45 then 
                    ColorRadio ="" 
                elseif PNLRPMenu.VolumeRadio*100 <= 65 then 
                    ColorRadio ="~o~" 
                elseif PNLRPMenu.VolumeRadio*100 <= 100 then 
                    ColorRadio ="" 
                end 

                RageUI.Separator("Volume: "..ColorRadio..ESX.Math.Round(PNLRPMenu.VolumeRadio*100).."~s~ %")

                RageUI.Button("Se connecter à une fréquence ", "Choissisez votre fréquence", {RightLabel = PNLRPMenu.Frequence}, true, {
                    onSelected = function()
                                local verif, Frequence = CheckQuantity(KeyboardInput("Frequence", "Frequence", "", 10))
                                local PlayerData = ESX.GetPlayerData(_source)
                                local restricted = {}
                                
                                if Frequence > 500 then
                                    return
                                end
                                
                                for i,v in pairs(PNLRPMenu.jobChannels) do
                                    if Frequence >= v.min and Frequence <= v.max then
                                        table.insert(restricted, v)
                                    end
                                end
                            
                                if #restricted > 0 then
                                    for i,v in pairs(restricted) do
                                        if PlayerData.job.name == v.job and Frequence >= v.min and Frequence <= v.max then
                                            PNLRPMenu.Frequence = tostring(Frequence)
                                            pma:setRadioChannel(Frequence)
                                            ESX.ShowNotification("Fréquence définie sur "..Frequence.." MHZ")
                                            currentChannel = Frequence
                                            break
                                        elseif i == #restricted then
                                            ESX.ShowNotification('Echec de la connexion a la fréquence')
                                            break
                                        end
                                    end
                                else
                                    PNLRPMenu.Frequence = tostring(Frequence)
                                    pma:setRadioChannel(Frequence)
                                    ESX.ShowNotification("Fréquence définie sur "..Frequence.." MHZ")
                                    currentChannel = Frequence
                                end
                    end
                })

                RageUI.Button("Se déconnecter de la fréquence", "Vous permet de déconnecter de votre fréquence actuelle", {RightLabel = ">"}, true, {
                    onSelected = function()
                        pma:setRadioChannel(0)
                        PNLRPMenu.Frequence = "0"
                        ESX.ShowNotification("Vous vous êtes déconnecter de la fréquence")
                    end
                })

                RageUI.Button("Activer les bruitages", "Vous permet d'activer les bruitages'", {RightLabel = ">"}, true, {
                    onSelected = function()
                        if PNLRPMenu.Bruitages then 
                            PNLRPMenu.Bruitages = false
                            pma:setVoiceProperty("micClicks", false)
                            ESX.ShowNotification("Bruitages radio désactives")
                        else
                            PNLRPMenu.Bruitages = true 
                            ESX.ShowNotification("Bruitages radio activés")
                            pma:setVoiceProperty("micClicks", true)
                        end
                    end
                })
            else
                RageUI.Separator("Radio: Eteinte")
            end

        end, function()
            RageUI.PercentagePanel(PNLRPMenu.VolumeRadio, 'Volume', '0%', '100%', {
                onProgressChange = function(Percentage)
                    PNLRPMenu.VolumeRadio = Percentage
                    pma:setRadioVolume(Percentage)
                end
            }, 5) 
        end)

        RageUI.IsVisible(pubs, function()

            RageUI.Button("Twt", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    local message = KeyboardInput('Veuillez mettre le messsage à envoyer', '', '', 50)
                    if message ~= nil and message ~= "" then
                       TriggerServerEvent('Twt', message)
                    end
                end
            })

            RageUI.Button("Twt Anonyme", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    local message = KeyboardInput('Veuillez mettre le messsage à envoyer', '', '', 50)
                    if message ~= nil and message ~= "" then
                       TriggerServerEvent('Ano', message)
                    end
                end
            })

        if (ESX.PlayerData.job and ESX.PlayerData.job.name ~= 'unemployed') then
            RageUI.Button("Pub entreprise", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    local info = 'Entreprise'
                    local message = KeyboardInput('Veuillez mettre le messsage à envoyer', '', '', 50)
                    if message ~= nil and message ~= "" then
                       TriggerServerEvent('Entreprise', message)
                    end
                end
            })
        end

        end, function()
        end)

        RageUI.IsVisible(diversmenu, function()

            RageUI.List('FPS Boost : ' ..PNLRPMenu.FPSBootList[PNLRPMenu.FPSBoot], PNLRPMenu.FPSBootList, PNLRPMenu.FPSBoot, nil, {}, true, {
                onListChange = function(index)
                    PNLRPMenu.FPSBoot = index
                end,
                onSelected = function(index)
                  if index == 1 then
                  SetTimecycleModifier()
                  ClearTimecycleModifier()
                  ClearExtraTimecycleModifier()
                  elseif index == 2 then
                      SetTimecycleModifier('tunnel')
                      RopeDrawShadowEnabled(false)
                  elseif index == 3 then
                      SetTimecycleModifier('MP_Powerplay_blend')
                      SetExtraTimecycleModifier('reflection_correct_ambient')    
                      RopeDrawShadowEnabled(false)
                  elseif index == 4 then
                      SetTimecycleModifier('yell_tunnel_nodirect')
                  end
              end
              })

            RageUI.Button('Conduite Automatique', nil, {RightLabel = "~y~VIP"}, true, {
                onSelected = function()
                    if GetVIP() then
                    ExecuteCommand("ConduiteAuto")
                    ESX.ShowNotification("⭐ Vous etes conduit a votre point !")
                else
                    ESX.ShowNotification("❌ Vous n'etes pas VIP")
                end
                end
            })

            RageUI.Button("Ouvrir Rockstar Editor", "Ouvrir Rockstar Editor", {RightLabel = ">"}, true, {
                onSelected = function()
                    ExecuteCommand("rec")
                end
            })

            RageUI.Button("Synchroniser mon personnage", "Synchroniser mon personnage", {RightLabel = ">"}, true, {
                onSelected = function()
                    TriggerServerEvent("esx_skin:save", skin)
                    ESX.ShowNotification("🐉 Votre Personnage a etait Synchroniser") 
                end
            })

            RageUI.List("~r~Quitter ", {"Métier", "Organisation"}, PNLRPMenu.LeaveJob, nil, {}, true, {
                onListChange = function(Index)
                    PNLRPMenu.LeaveJob = Index
                end,
                onSelected = function(Index)
                    if Index == 1 then 
                        exports['request_ui']:displayRequestttt(
                            "Dynasty",
                            'Voulez-vous quitter votre job',
                            function()
                                TriggerServerEvent("kamarovontop:leaveJob")
                            end,
                            function()
                                ESX.ShowNotification("Vous avez annulé l'action")
                            end
                        )
                    elseif Index == 2 then
                        exports['request_ui']:displayRequestttt(
                            "Dynasty",
                            'Voulez-vous quitter votre organisation',
                            function()
                                TriggerServerEvent("kamarovontop:leaveJob2")
                            end,
                            function()
                                ESX.ShowNotification("Vous avez annulé l'action")
                            end
                        )
                    end
                end
            })

            RageUI.Button("~r~Se suicider", "Se suicider", {RightLabel = ">"}, true, {
                onSelected = function()
                    ExecuteCommand("suicide")
                end
            })

        end, function()
        end)

        RageUI.IsVisible(warn, function()

            RageUI.Button("Normal", false , {RightLabel = ">"} , true , {
                onSelected = function()
                   TriggerServerEvent('tenuearmes')
                end
            })
            RageUI.Button("Gang", false , {RightLabel = ">"} , true , {
                onSelected = function()
                   TriggerServerEvent('tenuearmes2')
                end
            })
            RageUI.Button("Cowboy", false , {RightLabel = ">"} , true , {
                onSelected = function()
                   TriggerServerEvent('tenuearmes3')
                end
            })
            

        end, function()
        end)
        
        RageUI.IsVisible(gestionjob, function()
        
            if ESX.PlayerData.job.grade_name == "boss" then 
                RageUI.Button("Gestion Entreprise", nil, {RightLabel = ">"}, true, {
                    onSelected = function()
                        GetSocietyMoney()
                    end
                }, gestionjob)
            end

            -- if ESX.PlayerData.job2.grade_name == "boss" then 
            --     RageUI.Button("Gestion Organisation", nil, {RightLabel = ">"}, true, {}, gestionjob2)
            -- end
        end, function()
        end)

        RageUI.IsVisible(gestionjob2, function()

            if ESX.PlayerData.job2.grade_name == "boss" then 

                RageUI.Separator("[Organisation]")

                RageUI.Button("Recruter un employé", nil, {RightLabel = ">"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_recruterplayer2", GetPlayerServerId(closestPlayer), ESX.PlayerData.job2.name)
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })

                RageUI.Button("Virer un employé", nil, {RightLabel = ">"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_virerplayer2", GetPlayerServerId(closestPlayer))
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })

                RageUI.Button("Promouvroir un employé", nil, {RightLabel = ">"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_promouvoirplayer2", GetPlayerServerId(closestPlayer))
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })

                RageUI.Button("Rétrograder un employé", nil, {RightLabel = ">"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_destituerplayer2", GetPlayerServerId(closestPlayer))
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })
            end

        end, function()
        end)
        
        RageUI.IsVisible(gestionlicense, function()

            RageUI.Separator("↓ Carte D'identité ↓")
            

        
        end, function()
        end)

        RageUI.IsVisible(vip, function()
            RageUI.Button("Liste des peds", nil, {RightLabel = ""}, true, {
            }, PedsSubMenu);
            
            RageUI.Button("Personnalisation", nil, {RightLabel = ""}, true, {
            }, PedsSubCusMenu);

            RageUI.Button('Customisation d\'armes', nil, {RightLabel = ""}, true, {
            }, CustomMenu)
                
            RageUI.Button("Full custom vehicule", nil, {RightLabel = ""}, true, {
                onSelected = function()
                    if IsPedSittingInAnyVehicle(PlayerPedId()) then
                        local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                        VehicleCustom(NetworkGetNetworkIdFromEntity(vehicle))
                    else
                        ESX.ShowNotification('Tu dois attendre 6 heurs BG')
                    end
                end 
            });

            RageUI.List("Options", {"Reset personnage", "Choisir manuellement", "Informations"}, Options.List1, nil, {}, true, {
                onListChange = function(i, Item)
                    Options.List1 = i;
                end,
                onSelected = function(i, Item)
                    if Options.List1 == 2 then
                        Citizen.Wait(200)
                        InputPed()
                    end
                    if Options.List1 == 1 then
                        ResetPed()
                        Citizen.Wait(200)
                    end
                    if Options.List1 == 3 then
                        ESX.ShowNotification("Plus d'informations sur Discord !\n~g~discord.gg/PNLRP") 
                        RageUI.CloseAll()
                    end
                end,
            })
        end, function()
        end)

        RageUI.IsVisible(PedsSubCusMenu, function ()
            local ped = PlayerPedId()

            RageUI.List("Visage", {"1", "2", "3"}, Customs.List1, nil, {}, true, {
                onListChange = function(i, Item)
                    Customs.List1 = i;
                end,
                onActive = function()
                    if Customs.List1 == 1 then
                        SetCus(ped, 0, 0, 0, 0)
                    end
                    if Customs.List1 == 2 then
                        SetCus(ped, 0, 0, 1, 0)
                    end
                    if Customs.List1 == 3 then
                        SetCus(ped, 0, 1, 1, 0)
                    end
                end, 
            })

            RageUI.List("Cheveux", {"1", "2", "3", "4"}, Customs.List2, nil, {}, true, {
                onListChange = function(i, Item)
                    Customs.List2 = i;
                end,
                onActive = function()
                    if Customs.List2 == 1 then
                        SetCus(ped, 2, 0, 0, 0)
                    end
                    if Customs.List2 == 2 then
                        SetCus(ped, 2, 1, 1, 0)
                    end
                    if Customs.List2 == 3 then
                        SetCus(ped, 2, 2, 1, 0)
                    end
                    if Customs.List2 == 4 then
                        SetCus(ped, 2, 3, 1, 0)
                    end
                end, 
            })

            RageUI.List("Haut", {"1", "2", "3", "4", "5", "6"}, Customs.List4, nil, {}, true, {
                onListChange = function(i, Item)
                    Customs.List4 = i;
                end,
                onActive = function()
                    if Customs.List4 == 1 then
                        SetCus(ped, 3, 0, 0, 0)
                    end
                    if Customs.List4 == 2 then
                        SetCus(ped, 3, 0, 1, 0)
                    end
                    if Customs.List4 == 3 then
                        SetCus(ped, 3, 0, 2, 0)
                    end
                    if Customs.List4 == 4 then
                        SetCus(ped, 3, 1, 0, 0)
                    end
                    if Customs.List4 == 5 then
                        SetCus(ped, 3, 1, 1, 0)
                    end
                    if Customs.List4 == 6 then
                        SetCus(ped, 3, 1, 2, 0)
                    end
                end, 
            })

            RageUI.List("Bas", {"1", "2", "3", "4"}, Customs.List5, nil, {}, true, {
                onListChange = function(i, Item)
                    Customs.List5 = i;
                end,
                onActive = function()
                    if Customs.List5 == 1 then
                        SetCus(ped, 4, 0, 0, 0)
                    end
                    if Customs.List5 == 2 then
                        SetCus(ped, 4, 0, 1, 0)
                    end
                    if Customs.List5 == 3 then
                        SetCus(ped, 4, 1, 0, 0)
                    end
                    if Customs.List5 == 4 then
                        SetCus(ped, 4, 1, 1, 0)
                    end
                end, 
            })

            RageUI.List("Chapeau", {"1", "2", "3", "4", "5", "6"}, Customs.List8, nil, {}, true, {
                onListChange = function(i, Item)
                    Customs.List8 = i;
                end,
                onActive = function()
                    if Customs.List8 == 1 then
                        Clear(ped, 0)
                    end
                    if Customs.List8 == 2 then
                        SetProp(ped, 0, 0, 0, 0)
                    end
                    if Customs.List8 == 3 then
                        SetProp(ped, 0, 0, 1, 0)
                    end
                    if Customs.List8 == 4 then
                        SetProp(ped, 0, 0, 2, 0)
                    end
                    if Customs.List8 == 5 then
                        SetProp(ped, 0, 1, 0, 0)
                    end
                    if Customs.List8 == 6 then
                        SetProp(ped, 0, 1, 1, 0)
                    end
                end, 
            })

            RageUI.List("Lunettes", {"1", "2", "3", "4"}, Customs.List7, nil, {}, true, {
                onListChange = function(i, Item)
                    Customs.List7 = i;
                end,
                onActive = function()
                    if Customs.List7 == 1 then
                        Clear(ped, 1)
                    end
                    if Customs.List7 == 2 then
                        SetProp(ped, 1, 0, 0, 0)
                    end
                    if Customs.List7 == 3 then
                        SetProp(ped, 1, 0, 1, 0)
                    end
                    if Customs.List7 == 4 then
                        SetProp(ped, 1, 1, 0, 0)
                    end
                end, 
            })
        end, function()
        end)

        RageUI.IsVisible(PedsSubMenu, function()
            for _, v in pairs (pedmodel) do

                RageUI.Button(v.name, nil, {RightBadge = RageUI.BadgeStyle.None}, not Couldown, {
                    onActive = function()--              --   --
                        RenderSprite("vip", v.picturemodel, 445, 344, 260, 417, 500)
                    end,   
                    onSelected = function()
                        ESX.ShowNotification("Chargement en cours ...")
                        Citizen.Wait(200)
                        SpawnPed(v.model)
                        local model = v.model
                        local _src = source
                        TriggerEvent('couldown')
                    end 
                });
            end
        end, function()
        end)

        RageUI.IsVisible(PropsSubMenu, function()
            RageUI.List("Trier", {"~h~Props | Civil", "~h~Props | Illégal"}, itemIndex, nil, {}, true, {
                onListChange = function(Index, Items)
                    itemIndex = Index
                end,
                    onSelected = function()
                end,
            })
            if itemIndex == 1 then
                for _, v in pairs (legalprops) do
                    RageUI.Button(v.nameprops, nil, {RightBadge = RageUI.BadgeStyle.None}, true, {
                        onSelected = function()
                            local _src = source
                            SpawnObj(v.modelprops)
                            local nameprops = v.nameprops
                        end 
                    });
                end
            else
                for _, v in pairs (illegalprops) do
                    RageUI.Button(v.nameprops, nil, {RightBadge = RageUI.BadgeStyle.None}, true, {
                        onSelected = function()
                            local _src = source
                            SpawnObj(v.modelprops)
                            local nameprops = v.nameprops
                        end 
                    });
                end
            end 
        end, function()
        end)
                
        RageUI.IsVisible(DeletePropsSubMenu, function()
            for k,v in pairs(object) do
                if GoodName(GetEntityModel(NetworkGetEntityFromNetworkId(v))) == 0 then table.remove(object, k) end
                RageUI.Button("Props : "..GoodName(GetEntityModel(NetworkGetEntityFromNetworkId(v))).." ["..v.."]", nil, {}, true, {
                    onActive = function()
                        local entity = NetworkGetEntityFromNetworkId(v)
                        local ObjCoords = GetEntityCoords(entity)
                        DrawMarker(20, ObjCoords.x, ObjCoords.y, ObjCoords.z+1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 33, 172, 235, 255, 1, 0, 2, 1, nil, nil, 0)
                    end,
                    onSelected = function()
                        RemoveObj(v, k)
                    end 
                });
            end
        end, function()
        end)

        

        RageUI.IsVisible(CustomMenu, function() 
            if (selected) then
                if (ESX.Table.SizeOf(selected) > 0) then
                    for i, v in pairs(selected.components) do
                        RageUI.Button(v.label, nil, { RightLabel = ">" }, true, {
                            onSelected = function()
                                TriggerServerEvent('vip:on-process-checkout-weapon-custom', selected.name, v.hash)
                                ESX.ShowNotification('Vous avez pris '..v.label)
                            end,
                        })
                    end
                else
                    RageUI.Separator("Aucune personnalisation disponible")
                end
            else
                RageUI.Separator("Vous n'avez pas d'arme dans vos main")
            end
        end)

        RageUI.IsVisible(Passe, function() 
            RageUI.Separator("")
            RageUI.Separator("PNL~w~Pass")
            RageUI.Separator("Votre Niveau: " .. "["..exports["Mowgli"]:GetLevel().."]")
            RageUI.Separator("~s~Début: Octobre ~s~- Fin: Novembre")
            RageUI.Separator("Jusqu'a 100 paliers ~s~a débloquer !")
            RageUI.Separator("")

            for k,v in pairs(listPass) do
                RageUI.Button(v.name, v.desc, { RightLabel = "🎁" }, hasNiveau(v.level), {
                    onSelected = function()
                        TriggerServerEvent("Mowgli:pass", v.level, v.type, v.model)
                    end
                })
            end
        end)

        if not RageUI.Visible(mainf5) and 
        not RageUI.Visible(invetory) and 
        not RageUI.Visible(keys) and 
        not RageUI.Visible(portefeuille) and 
        not RageUI.Visible(vehicle) and
        not RageUI.Visible(vetmenu) and 
        not RageUI.Visible(radio) and
        not RageUI.Visible(pubs) and 
        not RageUI.Visible(diversmenu) and 
        not RageUI.Visible(keymanage) and 
        not RageUI.Visible(actioninventory) and 
        not RageUI.Visible(actionweapon) and 
        not RageUI.Visible(weapon) and 
        not RageUI.Visible(gestion) and
        not RageUI.Visible(gestionjob) and
        not RageUI.Visible(gestionjob2) and 
        not RageUI.Visible(gestionlicense) and
        not RageUI.Visible(allinvent) and
        not RageUI.Visible(vip) and 
        not RageUI.Visible(PedsSubMenu) and 
        not RageUI.Visible(PropsSubMenu) and 
        not RageUI.Visible(DeletePropsSubMenu) and 
        not RageUI.Visible(key) and 
        not RageUI.Visible(entreprise) and 
        not RageUI.Visible(PedsSubCusMenu) and
        not RageUI.Visible(CustomMenu) and
        not RageUI.Visible(warn) and
        not RageUI.Visible(gf) and
        not RageUI.Visible(Passe) then
            mainf5 = RMenu:DeleteType("mainf5")
        end
    end
end

function GetSafeZone()
    -- Placeholder logic for determining if the player is in a safe zone
    -- Replace this with your actual safe zone logic
    local playerCoords = GetEntityCoords(PlayerPedId())
    local safeZoneCenter = vector3(0, 0, 0) -- Example center of a safe zone
    local safeZoneRadius = 100.0 -- Example radius of a safe zone

    return #(playerCoords - safeZoneCenter) <= safeZoneRadius
end

Keys.Register("F5", "Menu_Interacion", "Menu F5", function()
    TriggerServerEvent('BlueLife:GetVIP') 
    if not PlayerIsDead then 
        openMenuF5()
    end
end)