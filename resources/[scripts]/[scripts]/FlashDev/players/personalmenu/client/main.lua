local lastNavTime = 0 -- Garde le temps du dernier mouvement
local navDelay = 550 -- Délai en millisecondes (ajustez selon la vitesse souhaitée)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        if IsControlPressed(0, 172) or IsControlPressed(0, 173) then -- Flèche haut (172) et bas (173)
            local currentTime = GetGameTimer()
            
            if currentTime - lastNavTime > navDelay then
                -- Actualisez le dernier temps de navigation
                lastNavTime = currentTime
                -- Code pour naviguer vers le haut ou le bas
                RageUI.GoUp() -- Exemple de déplacement vers le haut
                RageUI.GoDown() -- Exemple de déplacement vers le bas
            end
        end
    end
end)

settings = { service = false } 
local pma = exports["pma-voice"]
local currentChannel = 0
local itemCooldown = false
local canUseKX = true
SweatyLifeMenu = {
    Indexaccesories = 1,
    IndexClothes = 1,
    Indexinvetory = 1,
    IndexVetement = 1,
    Accesoires = 1,
    IndexAim = 1,
    FPSBoot = 1,
    FPSBootList = {"Aucun", "Minimum", "Modéré", "Maximum"},
    Indexdoor = 1,
    cardoor = 1,
    LimitateurIndex = 1,
    Item = true,
    Weapon = true,
    Radar = true,
    Vetement = true,
    ClesMenu = true,
    AccesoiresMenu = true,
    Report = true,
    ui = true,
    TickRadio = false,
    InfosRadio = false,
    Bruitages = true,
    Statut = "Allumé",
    VolumeRadio = 1,
    jobChannels = {
        {job="police", "sheriff", "ambulance", "gouvernement", "sheriff", min=1, max=8}
    },

    DoorState = {
        FrontLeft = false,
        FrontRight = false,
        BackLeft = false,
        BackRight = false,
        Hood = false,
        Trunk = false
    },

    voiture_limite = {
        "50 km/h",
        "80 km/h",
        "130 km/h",
        "Personalisée",
        "Désactiver"
    },

    AdemoFaim = 0,
    Soif= 0,
}

local EntrePrises = {
    { name = 'ambulance', label = 'Ambulance', status = 0 },
    { name = 'police', label = 'SASP Sud', status = 0 },
    { name = 'police', label = 'SASP Nord', status = 0 },
    { name = 'mecano', label = 'Mécano', status = 0 },
    { name = 'carshop', label = 'Concessionnaire', status = 0 },
    { name = 'gouvernement', label = 'Gouvernement', status = 0 },
    { name = 'taxi', label = 'Taxi', status = 0 },
    { name = 'cardealer', label = 'Concessionnaire', status = 0 },
    { name = 'realestateagent', label = 'Agence immobilière', status = 0 },
    { name = 'burgershot', label = 'BurgerShot', status = 0 },
}
function TotalOpen()
    local total = 0
    for k,v in pairs(EntrePrises) do
        if v.status == 1 then
            total = total + 1
        end
    end
    return total
end
RegisterNetEvent('bdv:entrepriseopen:UpdateEntreprise')
AddEventHandler('bdv:entrepriseopen:UpdateEntreprise', function(job, index)
    for k,v in pairs(EntrePrises) do
        if v.name == job then
            print("Update : "..job.." - "..index)
            EntrePrises[k].status = index
        end
    end
end)

local lastHeading = -1
local lastStreetName = ""
local compassEnabled = true
local streetNameEnabled = true

local soundEnabled = true -- Variable pour activer/désactiver le son
local soundOptions = { "Activé", "Désactivé" } -- Options de la liste
local soundIndex = 1 -- Index pour suivre l'option sélectionnée

-- Fonction pour mettre à jour l'état du son
local function updateSoundStatus(index)
    soundEnabled = (index == 1) -- Si l'index est 1, le son est activé; sinon, il est désactivé
end

-- Redéfinition de PlaySoundFrontend pour contrôler l'état du son
local originalPlaySoundFrontend = PlaySoundFrontend
PlaySoundFrontend = function(...)
    if soundEnabled then
        originalPlaySoundFrontend(...)
    end
end

function startAnimAction(lib, anim)
	ESX.Streaming.RequestAnimDict(lib, function()
		TaskPlayAnim(plyPed, lib, anim, 8.0, 1.0, -1, 49, 0, false, false, false)
		RemoveAnimDict(lib)
	end)
end
Masque = true 
Citizen.CreateThread(function()

while true do 
Citizen.Wait(360000)

TriggerServerEvent('lakdar:systemesave')
end


end)
function GetCurrentWeight()
	local currentWeight = 0
	for i = 1, #ESX.PlayerData.inventory, 1 do
		if ESX.PlayerData.inventory[i].count > 0 then
			currentWeight = currentWeight + (ESX.PlayerData.inventory[i].weight * ESX.PlayerData.inventory[i].count)
		end
	end
	return currentWeight
end

local key = {}
local keyselect = {}

function meskeys()
	key = {}
	ESX.TriggerServerCallback('esx_vehiclelock:allkey', function(mykey)
    	key = mykey
	end)
end

AddEventHandler('esx_newui:updateBasics', function(basics)
	for i = 1, #basics, 1 do
		if basics[i].name == 'hunger' then
			SweatyLifeMenu.Faim = basics[i].percent
		elseif basics[i].name == 'thirst' then
			SweatyLifeMenu.Soif = basics[i].percent
		end
	end
end)

local BillData = {}

openMenuF5 = function()

    local mainf5 = RageUI.CreateMenu("Menu F5", "MENU PERSONNAGE")
    --Menu Principaux
    local maininvetory = RageUI.CreateSubMenu(mainf5, "Inventaire", "Mon inventaire")
    local listeitem = RageUI.CreateSubMenu(mainf5, "Liste d'objets", "Liste détaillée des objets")
    local listeweapon = RageUI.CreateSubMenu(mainf5, "Liste des armes", "Voir vos armes")
    local listekey = RageUI.CreateSubMenu(mainf5, "Liste des clés", "Clés en votre possession")
    local listeclothes = RageUI.CreateSubMenu(mainf5, "Liste des vêtements", "Vêtements portés")
    local invetory = RageUI.CreateSubMenu(mainf5, "Inventaire Global", "Affichage général de l'inventaire")
    local keymanage = RageUI.CreateSubMenu(maininvetory, "Gestion des clés", "Gérer vos clés disponibles")
    local portefeuille = RageUI.CreateSubMenu(mainf5, "Portefeuille", "Gestion des finances personnelles")
    local vehicle = RageUI.CreateSubMenu(mainf5, "Véhicules", "Options des véhicules")
    local vetmenu = RageUI.CreateSubMenu(mainf5, "Dressing", "Options de dressing")
    local statusjob = RageUI.CreateSubMenu(mainf5, "Statut professionnel", "Vos informations professionnelles")
    local radio = RageUI.CreateSubMenu(mainf5, "Radio", "Paramètres de la radio")
    local diversmenu = RageUI.CreateSubMenu(mainf5, "Divers", "Options supplémentaires")
    local pubs = RageUI.CreateSubMenu(mainf5, "Publicités", "Gérer vos annonces")
    local anims = RageUI.CreateSubMenu(mainf5, "Animations", "Animations et emotes disponibles")
    
    -- Sous-menus spécifiques
    local actioninventory = RageUI.CreateSubMenu(maininvetory, "Actions sur l'inventaire", "Gérer votre inventaire")
    local gestion = RageUI.CreateSubMenu(mainf5, "Gestion", "Gérer les options principales")
    local gestionjob = RageUI.CreateSubMenu(gestion, "Gestion du job", "Options liées au job principal")
    local gestionjob2 = RageUI.CreateSubMenu(gestion, "Gestion du job 2", "Options liées au job secondaire")
    local billingmenu = RageUI.CreateSubMenu(portefeuille, "Factures", "Gérer vos factures")
    local actionweapon = RageUI.CreateSubMenu(maininvetory, "Actions armes", "Gérer vos armes")
    local gestionlicense = RageUI.CreateSubMenu(portefeuille, "Licences", "Voir ou gérer vos licences")
    local walk = RageUI.CreateSubMenu(anims, "Démarches", "Choisissez votre démarche")
    local sexe = RageUI.CreateSubMenu(anims, "+21", "Animations réservées")
    local danse = RageUI.CreateSubMenu(anims, "Danses", "Animations de danse")
    local poses = RageUI.CreateSubMenu(anims, "Poses", "Adoptez une posture")
    local sit = RageUI.CreateSubMenu(anims, "S'asseoir/Tomber", "Animations pour s'asseoir ou tomber")
    local works = RageUI.CreateSubMenu(anims, "Métier", "Animations liées au métier")
    local gang = RageUI.CreateSubMenu(anims, "Gang", "Animations typiques des gangs")
    local sport = RageUI.CreateSubMenu(anims, "Sport", "Animations sportives")
    local frap = RageUI.CreateSubMenu(anims, "Frapper", "Animations pour frapper")
    local actions = RageUI.CreateSubMenu(anims, "Actions", "Animations pour des actions générales")
    local figures = RageUI.CreateSubMenu(anims, "Figures", "Figures et mouvements spécifiques")
    
    local salue = RageUI.CreateSubMenu(anims, "Salutations", "Animations de salut")
    local props = RageUI.CreateSubMenu(anims, "Accessoires", "Emotes avec objets disponibles")
    local info = RageUI.CreateSubMenu(diversmenu, "Informations", "Voir les informations générales")
    
    mainf5.Closed = function()end 
    radio.EnableMouse = true
    RageUI.Visible(mainf5, not RageUI.Visible(mainf5))

     ESX.TriggerServerCallback("bdv:getradio", function(cb)
         SweatyLifeMenu.InfosRadio = cb
     end)

    while mainf5 do
        Wait(0)

        RageUI.IsVisible(mainf5, function()

         RageUI.Button("Mon Sac à Dos", nil, {RightLabel = "→"}, true, { 
            onSelected = function()
            end
        }, maininvetory)

            RageUI.Button("Mes Vêtements", nil, {RightLabel = "→"}, true, {}, vetmenu)


             RageUI.Button("Menu Peds", nil, {RightLabel = "~y~VIP"}, true, {
                 onSelected = function()
                     RageUI.CloseAll()
                     ExecuteCommand('vip')
                 end
             })

            local totalent = TotalOpen()
            RageUI.Button('Entreprise ouverte', nil, {RightLabel = "→"}, true, {}, statusjob)
            if IsPedSittingInAnyVehicle(PlayerPedId()) then 

                RageUI.Button('Gestion véhicule', 'Actions sur le véhicule', {RightLabel = "→"}, true, {}, vehicle)
            end

            if ESX.PlayerData.job.grade_name == "boss" or ESX.PlayerData.job2.grade_name == "boss" then
                RageUI.Button("Gestion", nil, {RightLabel = "→"}, true, {}, gestion)
            end
            if IsPedOnAnyBike(PlayerPedId()) then
                RageUI.Button("Figures", nil, {RightLabel = "→"}, true, {}, figures)
            end

            

        
           RageUI.Button('Aller dans une zone gunfight', nil, {RightLabel = "→"}, true, {
            onSelected = function()
           RageUI.CloseAll()
           ExecuteCommand("gunfight")
       end
   })
   RageUI.Button("Divers", nil, {RightLabel = "→"}, true, {}, diversmenu)
       
       end, function()
       end)

        RageUI.IsVisible(info, function()
            ESX.PlayerData = ESX.GetPlayerData()

            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'bank'  then
                    RageUI.Separator('Argent en banque: ~g~'..ESX.PlayerData.accounts[i].money.."$")
                end
            end
			
            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'money'  then
                    RageUI.Separator('Argent en liquide: ~g~'..ESX.PlayerData.accounts[i].money.."$")
                end
            end

            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'black_money'  then
                    RageUI.Separator('Argent non déclaré: ~r~'..ESX.PlayerData.accounts[i].money.."$")
                end
            end

            RageUI.Separator("Entreprise : ~p~"..ESX.PlayerData.job.label.."~s~ | Grade : ~p~"..ESX.PlayerData.job.grade_label)
            RageUI.Separator("Organisation : ~p~"..ESX.PlayerData.job2.label.."~s~ | Rang : ~p~"..ESX.PlayerData.job2.grade_label)	

        end, function()
        end)
        

        RageUI.IsVisible(figures, function()
       
            RageUI.Button("Figure #1", nil, {RightLabel = "→"}, true, {
                onSelected = function()

                    local playerPed = PlayerPedId()
                    local player = PlayerPedId()
                    local vehicle = GetVehiclePedIsIn(player, false)
                    local speed = GetEntitySpeed(vehicle) * 3.6
                          if IsThisModelABicycle(GetEntityModel(vehicle)) or IsThisModelABike(GetEntityModel(vehicle)) and speed >= 10 then
                              RequestAnimDict('rcmextreme2atv')
                              while not HasAnimDictLoaded('rcmextreme2atv') do
                                  Citizen.Wait(100)
                              end
                              TaskPlayAnim(playerPed, 'rcmextreme2atv', 'idle_e', -1, -1, -1, 32, 0, 0, 0, 0)
                          end	


                end --non
            })
            RageUI.Button("Figure #2", nil, {RightLabel = "→"}, true, {
                onSelected = function()

                    local playerPed = PlayerPedId()
                    local player = PlayerPedId()
                    local vehicle = GetVehiclePedIsIn(player, false)
                    local speed = GetEntitySpeed(vehicle) * 3.6
                    if IsThisModelABicycle(GetEntityModel(vehicle)) or IsThisModelABike(GetEntityModel(vehicle)) and speed >= 10 then
                              RequestAnimDict('rcmextreme2atv')
                              while not HasAnimDictLoaded('rcmextreme2atv') do
                                  Citizen.Wait(100)
                              end
                              TaskPlayAnim(playerPed, 'rcmextreme2atv', 'idle_d', -1, -1, -1, 32, 0, 0, 0, 0)
                          end	

                end --non
            })


            RageUI.Button("Figure #3", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    local playerPed = PlayerPedId()
                    local player = PlayerPedId()
                    local vehicle = GetVehiclePedIsIn(player, false)
                    local speed = GetEntitySpeed(vehicle) * 3.6
                    if IsThisModelABicycle(GetEntityModel(vehicle)) or IsThisModelABike(GetEntityModel(vehicle)) and speed >= 10 then
                              RequestAnimDict('rcmextreme2atv')
                              while not HasAnimDictLoaded('rcmextreme2atv') do
                                  Citizen.Wait(100)
                              end
                              TaskPlayAnim(playerPed, 'rcmextreme2atv', 'idle_b', -1, -1, -1, 32, 0, 0, 0, 0)
                          end	

                end --non
            })
            RageUI.Button("Figure #4", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    local playerPed = PlayerPedId()
                    local player = PlayerPedId()
                    local vehicle = GetVehiclePedIsIn(player, false)
                    local speed = GetEntitySpeed(vehicle) * 3.6
                    if IsThisModelABicycle(GetEntityModel(vehicle)) or IsThisModelABike(GetEntityModel(vehicle)) and speed >= 10 then
                              RequestAnimDict('rcmextreme2atv')
                              while not HasAnimDictLoaded('rcmextreme2atv') do
                                  Citizen.Wait(100)
                              end
                              TaskPlayAnim(playerPed, 'rcmextreme2atv', 'idle_c', -1, -1, -1, 32, 0, 0, 0, 0)
                          end	
                end --non
            })

        end, function()
        end)


        RageUI.IsVisible(gestion, function()
            if ESX.PlayerData.job.grade_name == "boss" then 
                RageUI.Button("Gestion Entreprise", nil, {RightLabel = "→"}, true, {
                    onSelected = function()
                        RefreshMoney()
                    end
                }, gestionjob)
            end

            if ESX.PlayerData.job2.grade_name == "boss" then 
                RageUI.Button("Gestion Organisation", nil, {RightLabel = "→"}, true, {
                    onSelected = function()
                        RefreshMoney2()
                    end
                }, gestionjob2)
            end
        end, function()
        end)

        RageUI.IsVisible(invetory, function()
            ESX.PlayerData = ESX.GetPlayerData()

            if #ESX.PlayerData.inventory > 0 then 
                for k, v in pairs(ESX.PlayerData.inventory) do 
                    if v.count > 0 then 
                        RageUI.Button(""..v.label.."", nil,  {RightLabel = "Quantité : ~r~x"..v.count..""}, not itemCooldown, {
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
                RageUI.Separator("~r~Aucun Item")
            end
        end, function()
        end)

        RageUI.IsVisible(keymanage, function()
            local player, distance = ESX.Game.GetClosestPlayer()

            RageUI.Button('Préter', nil, {RightLabel = ""}, true, {
                onSelected = function()
                    if distance ~= -1 and distance <= 3.0 then
                        TriggerServerEvent('garage:GiveTemporyKey', GetPlayerServerId(player), keyselect.plate)
                        print(keyselect.plate)
                        RageUI.CloseAll()
                    end
                end
            })

            RageUI.Button('Jeter', nil, {RightLabel = ""}, true, {
                onSelected = function()
                    TriggerServerEvent('garage:DeleteKey', keyselect.plate)
                    print(keyselect.plate)
                    RageUI.CloseAll()
                end
            })

        end, function()
        end)

        RageUI.IsVisible(portefeuille, function()

            local player, closestplayer = ESX.Game.GetClosestPlayer()
            RageUI.Separator('Métier : ~b~'..ESX.PlayerData.job.label..' - '..ESX.PlayerData.job.grade_label)
            RageUI.Separator('Faction : ~b~'..ESX.PlayerData.job2.label..' - '..ESX.PlayerData.job2.grade_label)


    --        RageUI.Separator('[Information Compte]')
        
            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'bank' then
                    RageUI.Button('Argent en banque: ~g~'..ESX.PlayerData.accounts[i].money.."$", nil, {}, true, {})
                end
            end
        
            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'money' then
                    RageUI.Button('Argent en liquide: ~g~'..ESX.PlayerData.accounts[i].money.."$", nil, {}, true, {
                        onActive = function()
                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                            if closestDistance ~= -1 and closestDistance <= 3 then
                                PlayerMakrer(closestPlayer)
                            end
                        end,
                        onSelected = function()
                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                            if closestDistance ~= -1 and closestDistance <= 3 then
                                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'give_money_amount', {
                                    title = "Montant à donner"
                                }, function(data, menu)
                                    local quantity = tonumber(data.value)
                                    if quantity == nil then
                                        ESX.ShowNotification("Montant invalide")
                                    else
                                        local closestPed = GetPlayerPed(closestPlayer)
                                        if not IsPedSittingInAnyVehicle(closestPed) then
                                          TriggerServerEvent('esx:giveInventoryItem', GetPlayerServerId(closestPlayer), 'item_account', "money", quantity)
                                            RageUI.GoBack()
                                            menu.close()
                                        else
                                            ESX.ShowNotification("~r~Vous ne pouvez pas faire ceci dans un véhicule !")
                                        end
                                    end
                                end, function(data, menu)
                                    menu.close()
                                end)
                            else
                                ESX.ShowNotification('Aucun joueur proche !')
                            end
                        end
                    })
                end
            end
        
            for i = 1, #ESX.PlayerData.accounts, 1 do
                if ESX.PlayerData.accounts[i].name == 'black_money' then
                    RageUI.Button('Argent non déclaré: ~r~'..ESX.PlayerData.accounts[i].money.."$", nil, {RightLabel = ""}, true, {
                        onActive = function()
                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                            if closestDistance ~= -1 and closestDistance <= 3 then
                                PlayerMakrer(closestPlayer)
                            end
                        end,
                        onSelected = function()
                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                            if closestDistance ~= -1 and closestDistance <= 3 then
                                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'give_dirty_money_amount', {
                                    title = "Montant à donner"
                                }, function(data, menu)
                                    local quantity = tonumber(data.value)
                                    if quantity == nil then
                                        ESX.ShowNotification("Montant invalide")
                                    else
                                        local closestPed = GetPlayerPed(closestPlayer)
                                        if not IsPedSittingInAnyVehicle(closestPed) then
                                            TriggerServerEvent('esx:giveInventoryItem', GetPlayerServerId(closestPlayer), 'item_account', "black_money", quantity)
                                            RageUI.GoBack()
                                            menu.close()
                                        else
                                            ESX.ShowNotification("~r~Vous ne pouvez pas faire ceci dans un véhicule !")
                                        end
                                    end
                                end, function(data, menu)
                                    menu.close()
                                end)
                            else
                                ESX.ShowNotification('Aucun joueur proche !')
                            end
                        end
                    })
                end
            end
        
            RageUI.Button("Accéder à vos factures", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    ExecuteCommand("showbills")
                end
            })
        
            RageUI.Button("Gerer vos license", nil, {RightLabel = "→"}, true, {}, gestionlicense)
        
        end, function()
        end)
        

        RageUI.IsVisible(vehicle, function()

            local pVeh = GetVehiclePedIsUsing(PlayerPedId())

            RageUI.Button("Allumer / Eteindre le moteur", nil, {RightLabel = SweatyLifeMenu.Statut}, true, {
                onSelected = function()
                    if GetIsVehicleEngineRunning(pVeh) then
                        SweatyLifeMenu.Statut = "~r~Eteint"

                        SetVehicleEngineOn(pVeh, false, false, true)
                        SetVehicleUndriveable(pVeh, true)
                    elseif not GetIsVehicleEngineRunning(pVeh) then
                        SweatyLifeMenu.Statut = "Allumé"

                        SetVehicleEngineOn(pVeh, true, false, true)
                        SetVehicleUndriveable(pVeh, false)
                    end
                end
            })

            RageUI.List("Changer de place", {"Conducteur", "Passager", "Arrière Gauche", "Arrière Droite"}, SweatyLifeMenu.cardoor, nil, {}, true, {
                onListChange = function(index)
                    SweatyLifeMenu.cardoor = index 
                end,
                onSelected = function(index)
                            local plyPed = PlayerPedId()


        local plyVehicle = GetVehiclePedIsIn(plyPed, false)
        CarSpeed = GetEntitySpeed(plyVehicle) * 3.6 

        if not IsPedSittingInAnyVehicle(plyPed) then return ESX.ShowNotification("Vous n'êtes pas dans un véhicule") end 
          if CarSpeed >= 50.0 then return ESX.ShowNotification('Vous ne pouvez pas changer de place a plus de 50 KM/H.') end 
                    if index == 1 then
                        SetPedIntoVehicle(plyPed, plyVehicle, -1)
                    elseif index == 2 then
                        SetPedIntoVehicle(plyPed, plyVehicle, 0)

                    elseif index == 3 then
                        SetPedIntoVehicle(plyPed, plyVehicle, 1)

                    elseif index == 4 then
                        SetPedIntoVehicle(plyPed, plyVehicle, 2)

              
                    end
                end
            })
            RageUI.List("Ouvrir / Fermer porte", {"Avant gauche", "Avant Droite", "Arrière Gauche", "Arrière Droite", "Capot", "Coffre"}, SweatyLifeMenu.Indexdoor, nil, {}, true, {
                onListChange = function(index)
                    SweatyLifeMenu.Indexdoor = index 
                end,
                onSelected = function(index)
                    
                    if index == 1 then
                        if not SweatyLifeMenu.DoorState.FrontLeft then
                            SweatyLifeMenu.DoorState.FrontLeft = true
                            SetVehicleDoorOpen(pVeh, 0, false, false)
                        elseif SweatyLifeMenu.DoorState.FrontLeft then
                            SweatyLifeMenu.DoorState.FrontLeft = false
                            SetVehicleDoorShut(pVeh, 0, false, false)
                        end
                    elseif index == 2 then
                        if not SweatyLifeMenu.DoorState.FrontRight then
                            SweatyLifeMenu.DoorState.FrontRight = true
                            SetVehicleDoorOpen(pVeh, 1, false, false)
                        elseif SweatyLifeMenu.DoorState.FrontRight then
                            SweatyLifeMenu.DoorState.FrontRight = false
                            SetVehicleDoorShut(pVeh, 1, false, false)
                        end
                    elseif index == 3 then
                        if not SweatyLifeMenu.DoorState.BackLeft then
                            SweatyLifeMenu.DoorState.BackLeft = true
                            SetVehicleDoorOpen(pVeh, 2, false, false)
                        elseif SweatyLifeMenu.DoorState.BackLeft then
                            SweatyLifeMenu.DoorState.BackLeft = false
                            SetVehicleDoorShut(pVeh, 2, false, false)
                        end
                    elseif index == 4 then
                        if not SweatyLifeMenu.DoorState.BackRight then
                            SweatyLifeMenu.DoorState.BackRight = true
                            SetVehicleDoorOpen(pVeh, 3, false, false)
                        elseif SweatyLifeMenu.DoorState.BackRight then
                            SweatyLifeMenu.DoorState.BackRight = false
                            SetVehicleDoorShut(pVeh, 3, false, false)
                        end
                    elseif index == 5 then 
                        if not SweatyLifeMenu.DoorState.Hood then
                            SweatyLifeMenu.DoorState.Hood = true
                            SetVehicleDoorOpen(pVeh, 4, false, false)
                        elseif SweatyLifeMenu.DoorState.Hood then
                            SweatyLifeMenu.DoorState.Hood = false
                            SetVehicleDoorShut(pVeh, 4, false, false)
                        end
                    elseif index == 6 then 
                        if not SweatyLifeMenu.DoorState.Trunk then
                            SweatyLifeMenu.DoorState.Trunk = true
                            SetVehicleDoorOpen(pVeh, 5, false, false)
                        elseif SweatyLifeMenu.DoorState.Trunk then
                            SweatyLifeMenu.DoorState.Trunk = false
                            SetVehicleDoorShut(pVeh, 5, false, false)
                        end
                    end
                end
            })

            RageUI.Button("Fermer toutes les portes", nil, {RightLabel =  "→"}, true, {
                onSelected = function ()
                    for door = 0, 7 do
                        SetVehicleDoorShut(pVeh, door, false)
                    end
                end
            })

            RageUI.List("Limitateur", SweatyLifeMenu.voiture_limite, SweatyLifeMenu.LimitateurIndex, nil, {}, true, {
                onListChange = function(i, item)
                    SweatyLifeMenu.LimitateurIndex = i
                end,

                onSelected = function(i, item)
                    if i == 1 then
                        SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), 50.0/3.6)
                        ESX.ShowNotification("Limitateur de vitesse défini sur ~p~50 km/h")
                    elseif i == 2 then  
                        SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), 80.0/3.6)
                        ESX.ShowNotification("Limitateur de vitesse défini sur ~p~80 km/h")
                    elseif i == 3  then
                        SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), 130.0/3.6)
                        ESX.ShowNotification("Limitateur de vitesse défini sur ~p~130 km/h")
                    elseif i == 4 then
                        local speed = KeyboardInput("Indiquer la vitesse", "Indiquer la viteese", "", 10)
                        if speed ~= nil or speed ~= tostring("") then 
                            SetEntityMaxSpeed(GetVehiclePedIsIn(PlayerPedId(), false), ESX.Math.Round(speed, 1)/3.6)
                            ESX.ShowNotification("Limitateur de vitesse défini sur ~p~"..speed..'km/h')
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

        RageUI.IsVisible(vetmenu, function()

            -- RageUI.List(" Vetement", {"Haut", "Bas", "Chaussures", "Sac", "Giltet par balle"}, SweatyLifeMenu.IndexClothes, nil, {LeftBadge = RageUI.BadgeStyle.Clothes}, true, {
            --     onListChange = function(index)
            --         SweatyLifeMenu.IndexClothes = index 
            --     end, 
            --     onSelected = function(index)
            --         ESX.TriggerServerCallback("esx_skin:getPlayerSkin", function(skin)
            --             TriggerEvent("skinchanger:getSkin", function(skina)
            --                 if index == 1 then 
            --                     if skin.torso_1 ~= skina.torso_1 then
            --                         --ExecuteCommand("me remet son Haut")
            --                         TriggerEvent("skinchanger:loadClothes", skina, { ["torso_1"] = skin.torso_1, ["torso_2"] = skin.torso_2, ["tshirt_1"] = skin.tshirt_1, ["tshirt_2"] = skin.tshirt_2, ["arms"] = skin.arms })
            --                     else
            --                         --ExecuteCommand("me retire son Haut")
            --                         if skin.sex == 0 then
            --                             TriggerEvent("skinchanger:loadClothes", skina, { ["torso_1"] = 15, ["torso_2"] = 0, ["tshirt_1"] = 15, ["tshirt_2"] = 0, ["arms"] = 15 })
            --                         else
            --                             TriggerEvent("skinchanger:loadClothes", skina, { ["torso_1"] = 15, ["torso_2"] = 0, ["tshirt_1"] = 15, ["tshirt_2"] = 0, ["arms"] = 15 })
            --                         end
            --                     end
            --                 elseif index == 2 then 
            --                     if skin.pants_1 ~= skina.pants_1 then
            --                         --ExecuteCommand("me remet son Pantalon")
            --                         TriggerEvent("skinchanger:loadClothes", skina, { ["pants_1"] = skin.pants_1, ["pants_2"] = skin.pants_2 })
            --                     else
            --                         --ExecuteCommand("me retire son Pantalon")
            --                         if skin.sex == 0 then
            --                             TriggerEvent("skinchanger:loadClothes", skina, { ["pants_1"] = 21, ["pants_2"] = 0 })
            --                         else
            --                             TriggerEvent("skinchanger:loadClothes", skina, { ["pants_1"] = 15, ["pants_2"] = 0 })
            --                         end
            --                     end
            --                 elseif index == 3 then 
            --                     if skin.shoes_1 ~= skina.shoes_1 then
            --                         --ExecuteCommand("me remet ses Chaussures")
            --                         TriggerEvent("skinchanger:loadClothes", skina, { ["shoes_1"] = skin.shoes_1, ["shoes_2"] = skin.shoes_2 })
            --                     else
            --                         if skin.sex == 0 then
            --                             --ExecuteCommand("me enlève ses Chaussures")
            --                             TriggerEvent("skinchanger:loadClothes", skina, { ["shoes_1"] = 34, ["shoes_2"] = 0 })
            --                         else
            --                             TriggerEvent("skinchanger:loadClothes", skina, { ["shoes_1"] = 35, ["shoes_2"] = 0 })
            --                         end
            --                     end
            --                 elseif index == 4 then
            --                     if skin.bags_1 ~= skina.bags_1 then
            --                         --ExecuteCommand("me retire son Sac")
            --                         TriggerEvent("skinchanger:loadClothes", skina, { ["bags_1"] = skin.bags_1, ["bags_2"] = skin.bags_2 })
            --                     else
            --                         --ExecuteCommand("me retire son Sac")
            --                         TriggerEvent("skinchanger:loadClothes", skina, { ["bags_1"] = 0, ["bags_2"] = 0 })
            --                     end
            --                 elseif index == 5 then 
            --                     if skin.bproof_1 ~= skina.bproof_1 then
            --                         --ExecuteCommand("me retire son Gilet par balle")
            --                         TriggerEvent("skinchanger:loadClothes", skina, { ["bproof_1"] = skin.bproof_1, ["bproof_2"] = skin.bproof_2 })
            --                     else
            --                         --ExecuteCommand("me retire son Gilet par balle")
            --                         TriggerEvent("skinchanger:loadClothes", skina, { ["bproof_1"] = 0, ["bproof_2"] = 0 })
            --                     end
            --                 end
            --             end)
            --         end)
            --     end
            -- })

            -- RageUI.List(' Accesoires', {"Masque","Chapeau", "Lunette", "Boucle d'oreilles", "Chaine"}, SweatyLifeMenu.Indexaccesories, nil, {LeftBadge = RageUI.BadgeStyle.Mask}, true, {
            --     onListChange = function(Index)
            --         SweatyLifeMenu.Indexaccesories = Index;
            --     end,

            --     onSelected = function(Index)
            --         if Index == 1 then
            --             Wait(250)
            --             setAccess('mask', plyPed)
            --         elseif Index == 2 then
            --             Wait(250)
            --             setAccess('helmet', plyPed)
            --         elseif Index == 3 then
            --             Wait(250)
            --             setAccess('glasses', plyPed)
            --         elseif Index == 4 then
            --             Wait(250)
            --             setAccess('ears', plyPed)
            --         elseif Index == 5 then
            --             Wait(250)
            --             setAccess('chain', plyPed)
            --         end
            --     end
            -- })



            RageUI.Button("Enlever/mettre t-shirt", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    if exports.flashdev:getStaffMode() then
                        return ESX.ShowNotification("Vous ne pouvez pas changer de tenue en étant en service de modération.")
                    end
            
                    setUniform('torso', plyPed)
                end
            })
            

            RageUI.Button("Enlever/mettre pantalon", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    if exports.flashdev:getStaffMode() then 
                        return ESX.ShowNotification("Vous ne pouvez pas sortir change de tenue en étant en service de modération.") 
                    end

                        setUniform('pants', plyPed)
                end
            })

            
            RageUI.Button("Enlever/mettre chaussures", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    if exports.flashdev:getStaffMode() then
                         return ESX.ShowNotification("Vous ne pouvez pas sortir change de tenue en étant en service de modération.") 
                        end

                        setUniform('shoes', plyPed)
                end
            })

            RageUI.Button("Enlever/mettre sac", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    if exports.flashdev:getStaffMode() then return ESX.ShowNotification("Vous ne pouvez pas sortir change de tenue en étant en service de modération.") end
                        setUniform('bag', plyPed)
                end
            })

            RageUI.Button("Enlever/mettre gilet par balle", nil, {RightLabel = ">"}, true, {
                onSelected = function()
                    if exports.flashdev:getStaffMode() then return ESX.ShowNotification("Vous ne pouvez pas sortir change de tenue en étant en service de modération.") end
                        setUniform('bproof', plyPed)
                end
            }) 

        end, function()
        end)

        RageUI.IsVisible(radio, function()

            RageUI.Button("~g~Allumer~s~ / ~r~Eteindre~s~ la radio", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    if not SweatyLifeMenu.TickRadio then 
                        SweatyLifeMenu.TickRadio = true 
                        pma:setVoiceProperty("radioEnabled", true)
                        ESX.ShowNotification("Radio Allumé !")
                    else
                        SweatyLifeMenu.TickRadio = false
                        pma:setRadioChannel(0)
                        pma:setVoiceProperty("radioEnabled", false)
                        ESX.ShowNotification("Radio Eteinte !")
                    end
                end
            })

            if SweatyLifeMenu.TickRadio then
                if SweatyLifeMenu.Bruitages then 
                    RageUI.Button("Clique Radio : ~g~Activés", nil, {}, true, {})

                else
                    RageUI.Button("Clique Radio : ~r~Désactivés", nil, {}, true, {})
                end

                if SweatyLifeMenu.VolumeRadio*100 <= 20 then 
                    ColorRadio = "" 
                elseif SweatyLifeMenu.VolumeRadio*100 <= 45 then 
                    ColorRadio ="" 
                elseif SweatyLifeMenu.VolumeRadio*100 <= 65 then 
                    ColorRadio ="~b~" 
                elseif SweatyLifeMenu.VolumeRadio*100 <= 100 then 
                    ColorRadio ="~r~" 
                end 

                RageUI.Separator("Volume: "..ColorRadio..ESX.Math.Round(SweatyLifeMenu.VolumeRadio*100).."~s~ %")


                RageUI.Button("Frequence actuelle", nil, {RightLabel = SweatyLifeMenu.Frequence}, true, {})

                RageUI.Button("Changer de frequence ", nil, {RightLabel = "→"}, true, {
                    onSelected = function()
                                local verif, Frequence = CheckQuantity(KeyboardInput("Frequence", "Frequence", "", 10))
                                local PlayerData = ESX.GetPlayerData(_source)
                                local restricted = {}
                                
                                if Frequence > 500 then
                                    return
                                end
                                
                                for i,v in pairs(SweatyLifeMenu.jobChannels) do
                                    if Frequence >= v.min and Frequence <= v.max then
                                        table.insert(restricted, v)
                                    end
                                end
                            
                                if #restricted > 0 then
                                    for i,v in pairs(restricted) do
                                        if PlayerData.job.name == v.job and Frequence >= v.min and Frequence <= v.max then
                                            SweatyLifeMenu.Frequence = tostring(Frequence)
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
                                    SweatyLifeMenu.Frequence = tostring(Frequence)
                                    pma:setRadioChannel(Frequence)
                                    ESX.ShowNotification("Fréquence définie sur "..Frequence.." MHZ")
                                    currentChannel = Frequence
                                end
                    end
                })

                RageUI.Button("Clique Radio", nil, {RightLabel = "→"}, true, {
                    onSelected = function()
                        if SweatyLifeMenu.Bruitages then 
                            SweatyLifeMenu.Bruitages = false
                            pma:setVoiceProperty("micClicks", false)
                            ESX.ShowNotification("Bruitages radio désactives")
                        else
                            SweatyLifeMenu.Bruitages = true 
                            ESX.ShowNotification("Bruitages radio activés")
                            pma:setVoiceProperty("micClicks", true)
                        end
                    end
                })

                RageUI.Button("~r~Quitter la radio", nil, {RightLabel = "→"}, true, {
                    onSelected = function()
                        pma:setRadioChannel(0)
                        SweatyLifeMenu.Frequence = "0"
                        ESX.ShowNotification("Vous vous êtes déconnecter de la fréquence")
                    end
                })
            else
                RageUI.Separator("Radio: ~r~Eteinte")
            end

        end, function()
            RageUI.PercentagePanel(SweatyLifeMenu.VolumeRadio, 'Volume', '0%', '100%', {
                onProgressChange = function(Percentage)
                    SweatyLifeMenu.VolumeRadio = Percentage
                    pma:setRadioVolume(Percentage)
                end
            }, 5) 
        end)

        RageUI.IsVisible(pubs, function()

            RageUI.Button("Twt", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    local message = KeyboardInput('Veuillez mettre le messsage à envoyer', '', '', 50)
                    if message ~= nil and message ~= "" then
                        TriggerServerEvent('Twt', message)
                    end
                end
            })

            RageUI.Button("Twt Anonyme", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    local message = KeyboardInput('Veuillez mettre le messsage à envoyer', '', '', 50)
                    if message ~= nil and message ~= "" then
                        TriggerServerEvent('Ano', message)
                    end
                end
            })

        if (ESX.PlayerData.job and ESX.PlayerData.job.name ~= 'unemployed') then
            RageUI.Button("Pub entreprise", nil, {RightLabel = "→"}, true, {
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

        RageUI.IsVisible(maininvetory, function()
            RageUI.Button("Mes Papiers", nil, {RightLabel = ">"}, true, { 
                onSelected = function()
                end
            }, portefeuille)

            RageUI.Button("Mes Items", nil, {RightLabel = ">"}, true, { 
                onSelected = function()
                end
            }, invetory)

            RageUI.Button("Mes Armes", nil, {RightLabel = ">"}, true, { 
                onSelected = function()
                end
            }, listeweapon)

            RageUI.Button("Mes Vêtements/Accessoires", nil, {RightLabel = ">"}, true, { 
                onSelected = function()
                end
            }, listeclothes)
        end)

        RageUI.IsVisible(listekey, function()
            if SweatyLifeMenu.ClesMenu then
                RageUI.Separator("Mes Cles")
                for k,v in pairs(key) do
                    RageUI.Button('Clé du véhicule', nil, {RightLabel = '[~p~'..v.plate..'~s~]'}, true, {
                        onSelected = function()
                            keyselect = v
                        end
                    }, keymanage)
                end
            end
        end)

        RageUI.IsVisible(listeclothes, function()
            if SweatyLifeMenu.Vetement then 
                if ClothesPlayer ~= nil  then 
                    RageUI.Separator("Vetement")
                    for k, v in pairs(ClothesPlayer) do 
                        print(v)
                        if v.label ~= nil then 
                            RageUI.List("> Tenue "..v.label, {"Equiper", "Renomer", "Supprimer", "Donner"}, SweatyLifeMenu.IndexVetement, nil, {}, true, {
                                onListChange = function(Index)
                                    SweatyLifeMenu.IndexVetement = Index
                                end,
                                onSelected = function(Index)
                                    if Index == 1 then 
                                        if exports.flashdev:getStaffMode() then return ESX.ShowNotification("Vous ne pouvez pas sortir change de tenue en étant en service de modération.") end

                                        startAnimAction('clothingtie', 'try_tie_neutral_a')
                                        Wait(1000)
                                        --ExecuteCommand("me équipe une tenue")
                                        TriggerEvent("skinchanger:getSkin", function(skin)
                                            TriggerEvent("skinchanger:loadClothes", skin, json.decode(v.skin))
                                        end)
                                        TriggerEvent("skinchanger:getSkin", function(skin)
                                            TriggerServerEvent("esx_skin:save", skin)
                                        end)
                                    elseif Index == 2 then 
                                        local newname = KeyboardInput("Nouveau nom","Nouveau nom", "", 15)
                                        if newname then 
                                            TriggerServerEvent("bdv:RenameTenue", v.id, newname)
                                        end
                                    elseif Index == 3 then 
                                        TriggerServerEvent('bdv:deletetenue', v.id)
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
                    RageUI.Separator("~r~Aucune Tenue")
                end
            end

            if SweatyLifeMenu.AccesoiresMenu then 
                if ClothesPlayer ~= nil then 
                    RageUI.Separator("Accesoires")
                    if not ClothesPlayer ~= nil then
                        for k, v in pairs(ClothesPlayer) do 
                            if v.label ~= nil and v.type ~= "vetement" then 
                                RageUI.List("> "..v.type..' '..v.label, {"Equiper", "Renomer", "Supprimer", "Donner"}, SweatyLifeMenu.IndexVetement, nil, {}, true, {
                                    onListChange = function(Index)
                                        SweatyLifeMenu.IndexVetement = Index
                                    end,
                                    onSelected = function(Index)
                                        if Index == 1 then 
                                            startAnimAction('clothingtie', 'try_tie_neutral_a')
                                            Wait(1000)
                                            --ExecuteCommand("me équipe un "..v.type)
                                            TriggerEvent("skinchanger:getSkin", function(skin)
                                                TriggerEvent("skinchanger:loadClothes", skin, json.decode(v.skin))
                                            end)
                                            TriggerEvent("skinchanger:getSkin", function(skin)
                                                TriggerServerEvent("esx_skin:save", skin)
                                            end)
                                        elseif Index == 2 then 
                                            local newname = KeyboardInput("Nouveau nom","Nouveau nom", "", 15)
                                            if newname then 
                                                TriggerServerEvent("bdv:RenameTenue", v.id, newname)
                                            end
                                        elseif Index == 3 then 
                                            --ExecuteCommand("me supprime le/la "..v.type.." ")
                                            TriggerServerEvent('bdv:deletetenue', v.id)
                                        elseif Index == 4 then 
                                            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                                            if closestDistance ~= -1 and closestDistance <= 3 then
                                                local closestPed = GetPlayerPed(closestPlayer)
                                                TriggerServerEvent("bdv:donnertenue", GetPlayerServerId(closestPlayer), v.id)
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
                    RageUI.Separator("~r~Aucun Accessoire")
                end
            end
        end)
        RageUI.IsVisible(listeweapon, function()
        
              
            
            if SweatyLifeMenu.Weapon then 
                    RageUI.Separator("↓ Armes ↓")
                
                           
                           
                            local weaponList = ESX.GetWeaponList()

                            for i=1, #weaponList, 1 do
                              local weaponHash = GetHashKey(weaponList[i].name)
                              local Ammo = GetAmmoInPedWeapon(PlayerPedId(), weaponHash)
                              if HasPedGotWeapon(PlayerPedId(), weaponHash, false) and weaponList[i].name ~= 'WEAPON_UNARMED' then
                           
                           
                           
                            RageUI.Button(""..weaponList[i].label, nil, { RightLabel = "Munition(s) : ~r~x"..Ammo }, true, {
                                onSelected = function()
                                    ammoo = ammo 
                                    name = weaponList[i].name
                                    label = weaponList[i].label
                                end
                            }, actionweapon)
                        end
                    end
                else
                    RageUI.Separator("~r~Aucune Armes")
                end
            
        end)

        RageUI.IsVisible(listeitem, function()
            if SweatyLifeMenu.Item then 
                if #ESX.PlayerData.inventory > 0 then 
                    for k, v in pairs(ESX.PlayerData.inventory) do 
                        if v.count > 0 then 
                            RageUI.Button(""..v.label.."", nil,  {RightLabel = "Quantité : ~r~x"..v.count..""}, not v.canRemove, {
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
                    RageUI.Separator("~r~Aucun Item")
                end
            end
        end)
        
        RageUI.IsVisible(statusjob, function()
            if ESX.GetPlayerData().job.name ~= 'unemployed' then
                RageUI.Checkbox("~r~Ouvrir ou fermer son entreprise", "Vous permet d'annoncer votre status dans le Status Entreprise vous devez le mettre obligatoirement si vous êtes présent à votre jobs en cas d'oublie ou d'abus vous serrez lourdement sanctionnée ", settings.service, {}, {
                    onChecked = function()
                        TriggerServerEvent('bdv:entrepriseopen:UpdateEntreprise', ESX.GetPlayerData().job.name, true)
                        settings.service = true
                    end,
                    onUnChecked = function()
                        TriggerServerEvent('bdv:entrepriseopen:UpdateEntreprise', ESX.GetPlayerData().job.name, false)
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
                        ESX.TriggerServerCallback("bdv:shop:GetSocietyInfo", function(response)
                      --      ENTREPRISE_MOUNT = response.money;
                        end, v.name)

                        while ENTREPRISE_MOUNT == nil do
                            Citizen.Wait(1)
                        end
                    end
                })
            end


        end, function()
        end)

        local soundEnabled = true -- Variable pour activer/désactiver le son

        -- Fonction pour activer/désactiver le son
        local function toggleSound()
            soundEnabled = not soundEnabled
        end
        
        -- Remplacez PlaySoundFrontend pour contrôler l'état du son
        local originalPlaySoundFrontend = PlaySoundFrontend
        PlaySoundFrontend = function(...)
            if soundEnabled then
                originalPlaySoundFrontend(...)
            end
        end
        
        RegisterNetEvent("Auto:Notification")
        AddEventHandler("Auto:Notification", function(message)
            ESX.ShowNotification("~b~Boutique : " .. message)
        end)


        RageUI.IsVisible(diversmenu, function()

            
        
        RageUI.Separator("____________")

        RageUI.List('FPS Boost : ' ..SweatyLifeMenu.FPSBootList[SweatyLifeMenu.FPSBoot], SweatyLifeMenu.FPSBootList, SweatyLifeMenu.FPSBoot, nil, {}, true, {
            onListChange = function(index)
                SweatyLifeMenu.FPSBoot = index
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


          
          -- Liste dans le menu F5 pour activer/désactiver le son
          RageUI.List('Son des boutons', soundOptions, soundIndex, nil, {}, true, {
              onListChange = function(index)
                  soundIndex = index
                  updateSoundStatus(index)
              end,
              onSelected = function(index)
                  updateSoundStatus(index)
                  local status = soundEnabled and "activé" or "désactivé"
                  TriggerEvent("chat:addMessage", { args = { "Son des boutons " .. status } }) -- Message dans le chat, optionnel
              end
          })


          RageUI.Checkbox("Activer Conduite Auto", nil, isChecked, {}, {
            onChecked = function()
                isChecked = true
            end,
            onUnChecked = function()
                isChecked = false
            end,
        })

        if isChecked then

            RageUI.Separator("____________")

            RageUI.Button("Exécuter Conduite Auto", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    -- Vérification si le joueur est VIP
                    if GetVIP() then
                        ExecuteCommand('ConduiteAuto')
                    else
                        ESX.ShowNotification("Vous devez être un VIP pour utiliser cette option.")
                    end
                end
            })

            RageUI.Button("Arrêter la Conduite Auto", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    -- Simule la pression de la touche X
                    TriggerEvent('esx:stopDriving') -- Ajustez cet événement selon votre implémentation
                    -- Vous pouvez également envoyer une notification
                    ESX.ShowNotification("Il faut appuyer sur X pour arreter la Conduite Auto")
                end
            })

            RageUI.Separator("____________")
        end

            RageUI.Button('Synchroniser mon personnage', nil, {RightLabel = ""}, true, {
                onSelected = function()
                    RageUI.CloseAll()
                    TriggerServerEvent('lakdar:systemesave')
               --     TriggerEvent('esx:restoreLoadout')

                end
                }) 
                RageUI.Button('Synchroniser mes armes', nil, {RightLabel = ""}, true, {
                    onSelected = function()
                        RageUI.CloseAll()
                    
                        TriggerEvent('esx:restoreLoadout')
    
                    end
                    }) 
                    RageUI.Button('Quitter son métier', nil, {RightLabel = ""}, true, {
                        onSelected = function()
                            RageUI.CloseAll()
                        
                            ExecuteCommand('leavejob')
        
                        end
                        }) 
                        RageUI.Button('Quitter sa faction', nil, {RightLabel = ""}, true, {
                            onSelected = function()
                                RageUI.CloseAll()
                            
                                ExecuteCommand('leavegang')
            
                            end
                            }) 
                            RageUI.Button('Vocal 3d', nil, {RightLabel = ""}, true, {
                                onSelected = function()
                                    RageUI.CloseAll()
                                
                                    ExecuteCommand('3d')
                
                                end
                                }) 
                                RageUI.Button('Redémarrer le vocal', nil, {RightLabel = ""}, true, {
                                    onSelected = function()
                                        RageUI.CloseAll()
                                    
                                        ExecuteCommand('vsync')
                    
                                    end
                                    }) 
                RageUI.Button("~r~Se suicider", nil, {RightLabel = "→→"}, true , {
                    onSelected = function()
                    local playerPed = PlayerPedId()
                    SetEntityHealth(playerPed, 0)
                    end
                })


        end, function()
        end)
        
        RageUI.IsVisible(gestionjob, function()
        
            if ESX.PlayerData.job.grade_name == "boss" then 

                if societymoney ~= nil then
                    RageUI.Separator("Argent dans la société : ~p~"..societymoney.."$")
                end

                RageUI.Separator("[Entreprise]")

                RageUI.Button("Recruter un employé", nil, {RightLabel = "→"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_recruterplayer", GetPlayerServerId(closestPlayer), ESX.PlayerData.job.name)
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })

                RageUI.Button("Virer un employé", nil, {RightLabel = "→"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_virerplayer", GetPlayerServerId(closestPlayer))
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })

                RageUI.Button("Promouvroir un employé", nil, {RightLabel = "→"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_promouvoirplayer", GetPlayerServerId(closestPlayer))
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })

                RageUI.Button("Rétrograder un employé", nil, {RightLabel = "→"}, true, {
                    onActive = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            PlayerMakrer(closestPlayer)
                        end
                    end, 
                    onSelected = function()
                        local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                        if closestDistance ~= -1 and closestDistance <= 3 then
                            TriggerServerEvent("KorioZ-PersonalMenu:Boss_destituerplayer", GetPlayerServerId(closestPlayer))
                        else
                            ESX.ShowNotification("Aucun joueur à proximité")
                        end
                    end
                })
            end
        end, function()
        end)


        RageUI.IsVisible(gestionjob2, function()

            if ESX.PlayerData.job2.grade_name == "boss" then 

                if societymoney2 ~= nil then
                    RageUI.Separator("Argent dans le coffre~s~ : ~p~"..societymoney2.."$")
                end

                RageUI.Separator("[Organisation]")

                RageUI.Button("Recruter un employé", nil, {RightLabel = "→"}, true, {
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

                RageUI.Button("Virer un employé", nil, {RightLabel = "→"}, true, {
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

                RageUI.Button("Promouvroir un employé", nil, {RightLabel = "→"}, true, {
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

                RageUI.Button("Rétrograder un employé", nil, {RightLabel = "→"}, true, {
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

        RageUI.IsVisible(actioninventory, function()

            RageUI.Separator("Nom : ~p~"..tostring(label).." ~s~/ Quantité : ~p~"..tostring(count).."")
        
            RageUI.Button("Utiliser", nil, {RightLabel = "→"}, not itemCooldown, {
                onSelected = function()
                    itemCooldown = true
                    local typee = "use"
                    TriggerServerEvent('esx:useItem', name)
                    --ExecuteCommand("me utilise x1 "..label)
                    count = count - 1
                    if count <= 0 then 
                        RageUI.GoBack()
                    end
                    Citizen.SetTimeout(1500, function() itemCooldown = false end)
                end
            })
        
            RageUI.Button("Donner", nil, {RightLabel = "→"}, not itemCooldown, {
                onActive = function()
                    
                    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                  
                end,
                onSelected = function()
                    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                    if closestDistance ~= -1 and closestDistance > 3 then
                      --  return ESX.ShowNotification('Vous êtes trop loin d\'une personne')
                       PlayerMarker(closestPlayer)
                    end
                    local check, quantity = CheckQuantity(KeyboardInput("Indiquer le nombre à donner", "", "", 20))
                    if check then 
                        local closestPed = GetPlayerPed(closestPlayer)
                        if tonumber(quantity) > tonumber(count) then 
                            ESX.ShowNotification('Vous n\'en avez pas assez')
                        else
                            --if not ESX.ContribItem(name) then 
                                itemCooldown = true
                                TriggerServerEvent('esx:giveInventoryItem', GetPlayerServerId(closestPlayer), 'item_standard', name, quantity)
                                --ExecuteCommand("me donne un/une "..label.." à la personne")
                                RageUI.GoBack()
                                Citizen.SetTimeout(1500, function() itemCooldown = false end)
                            --else
                                --ESX.ShowNotification('Vous ne pouvez pas donner cet objet')
                            --end
                        end
                    else
                        ESX.ShowNotification('Arguments manquants !')
                    end
                end
            })
        
            RageUI.Button("Jeter", nil, {RightLabel = "→"}, not itemCooldown, {
                onSelected = function()
                    local post, quantity = CheckQuantity(KeyboardInput("Nombres d'items que vous voulez jeter", '', '', 100))
                    if post then
                        if not IsPedSittingInAnyVehicle(PlayerPedId()) then
                          TriggerServerEvent('esx:removeInventoryItem', 'item_standard', name, quantity)
                            -- RageUI.CloseAll()
                            Citizen.SetTimeout(1500, function() itemCooldown = false end)
                        end
                    end
                end
            })
        
        end, function()
        end)
        
        
            

        RageUI.IsVisible(actionweapon, function()
            RageUI.Separator("Nom : ~p~"..tostring(label).." ~s~/ Balles : ~p~"..tostring(ammoo).."")

                RageUI.Button("Donner", nil, {RightLabel = "→"}, true, {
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
        end, function()
        end)

    RageUI.IsVisible(billingmenu, function()
            if #BillData ~= nil or #BillData ~= 0 then
                for i = 1, #BillData, 1 do
                    if not BillData[i].paid then
                        RageUI.Button(BillData[i].label, nil, {RightLabel = '$' .. ESX.Math.GroupDigits(BillData[i].amount)}, true, {
                        onSelected = function()
                            ESX.TriggerServerCallback('esx_billing:payBill', function()
                                RageUI.GoBack()
                            end, BillData[i].id)
                    end})
                end
            end
        else
            RageUI.Separator('Aucun facture')
        end
    end)
        
        RageUI.IsVisible(gestionlicense, function()

            RageUI.Separator("↓ Carte D'identité ↓")
            
            RageUI.Button("Montrer sa carte d'identité", nil, {RightLabel = '>'}, true, {
                onSelected = function()
                    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                    if closestDistance ~= -1 and closestDistance <= 3.0 then
                        TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(closestPlayer))
                    else
                        ESX.ShowNotification("Il n'y a aucun joueur à ~r~proximité ~s~!")
                    end
                end
            })

            RageUI.Button("Regarder sa carte d'identité", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()))
                end
            })

            RageUI.Separator("__________________")
            
            RageUI.Button("Regarder son permis de conduire", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()), 'driver')
                end
            })

            RageUI.Button("Montrer son permis de conduire", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                    if closestDistance ~= -1 and closestDistance <= 3.0 then
                        TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(closestPlayer), 'driver')
                    else
                        ESX.ShowNotification("Il n'y a aucun joueur à ~r~proximité ~s~!")
                    end
                end
            })
            
            RageUI.Separator("__________________")

            RageUI.Button("Regarder son permis de port d'armes", nil, {RightLabel = "→"}, true, {
                onSelected = function()
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()), 'weapon')
                end
            })

            RageUI.Button("Montrer mon permis port d'arme", nil, {RightLabel = "→→"}, true, {
                onSelected = function()
                    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                    if closestDistance ~= -1 and closestDistance <= 3.0 then
                        TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(closestPlayer), 'weapon')
                    else
                        ESX.ShowNotification("Il n'y a aucun joueur à ~r~proximité ~s~!")
                    end
                end
            })

        end, function()
        end)

        RageUI.IsVisible(anims, function()
            RageUI.Button("Emotes avec objet", false, {RightLabel = "→"}, true , {}, props)
            RageUI.Button("Les démarches", false , {RightLabel = "→"} , true , {}, walk)
            RageUI.Button("Danses", false , {RightLabel = "→"} , true , {}, danse)
            RageUI.Button("Action", false , {RightLabel = "→"} , true , {}, actions)
            RageUI.Button("Salue", false , {RightLabel = "→"} , true , {}, salue)
            RageUI.Button("S'asseoir/Tomber", false , {RightLabel = "→"} , true , {}, sit)
            RageUI.Button("Poses", false , {RightLabel = "→"} , true , {}, poses)
            RageUI.Button("Frapper", false , {RightLabel = "→"} , true , {}, frap)
            RageUI.Button("Sport", false , {RightLabel = "→"} , true , {}, sport)
            RageUI.Button("Métier", false , {RightLabel = "→"} , true , {}, works)
            RageUI.Button("Gang", false , {RightLabel = "→"} , true , {}, gang)
            RageUI.Button("+21", false , {RightLabel = "→"} , true , {}, sexe)
        end)

        RageUI.IsVisible(props,function()
            for kCat, vCat in pairs(PropsEmote) do
                for k, v in pairs(vCat.simple) do
                    if v.name == "Faite pleuvoir" or v.name == "Caméra" or v.name  == "Spray au champagne"then 
                    
                        renderanimonePtfs(v.name,v.command ,v.value, v.anim,v.loop,v.Prop,v.PropBone, v.PropPlacement,v.PtfxName,v.PtfxAsset,v.PtfxPlacement)
                    else
                        
                        renderanimoneprops(v.name,v.command ,v.value, v.anim,v.loop,v.Prop,v.PropBone, v.PropPlacement)
                    end
                end
            end
        end)

        RageUI.IsVisible(sexe,function()
            for k, v in pairs(Sexe) do
                renderanim(v.name,v.command ,v.value, v.anim,v.loop)
            end
        end)

        RageUI.IsVisible(walk,function()
            for k, v in pairs(Walk) do
                renderwalk(v.label,v.value)
            end

        end)

        RageUI.IsVisible(actions,function()
            for kCat, vCat in pairs(Actions) do
                RageUI.Separator(vCat.type)
                for vAct, vAct in pairs(vCat.actions) do
                    if vAct.Prop ~= nil then
                        renderanimoneprops(vAct.name,vAct.command ,vAct.value, vAct.anim,vAct.loop,vAct.Prop,vAct.PropBone,vAct.PropPlacement)
                    else
                        renderanim(vAct.name,vAct.command, vAct.value,vAct.anim, vAct.loop)
                    end
                end
            end
        end)

        RageUI.IsVisible(salue,function()
            for kCat, vCat in pairs(Salue) do
                RageUI.Separator(vCat.type)
                for vSal, vSal in pairs(vCat.salue) do
                    renderanim(vSal.name,vSal.command,vSal.value,vSal.anim, vSal.loop)
                end
            end
        end)

        RageUI.IsVisible(frap,function()
            for kCat, vCat in pairs(Frapper) do
                RageUI.Separator(vCat.type)
                for vFrap, vFrap in pairs(vCat.frapper) do
                    renderanim(vFrap.name,vFrap.command,vFrap.value,vFrap.anim, vFrap.loop)
                end
            end
        end)

        RageUI.IsVisible(danse,function()
            for kCat, vCat in pairs(Musique) do
                RageUI.Separator(vCat.Inst)

                for kInstr, vInstr in pairs(vCat.instruments) do
                    if vInstr.name == "Guitare" or vInstr.name == "Guitare 2" or vInstr.name == "Guitare électrique" or vInstr.name == "Guitare électrique 2" then 
                        renderanimoneprops(vInstr.name,vInstr.command ,vInstr.value, vInstr.anim,vInstr.loop,vInstr.Prop,vInstr.PropBone,vInstr.PropPlacement)

                    else
                        renderanim(vInstr.name,vInstr.command,vInstr.value,vInstr.anim, vInstr.loop)
                    end
                end
                RageUI.Separator(vCat.type)
                for kDanse, vDanse in pairs(vCat.danses) do
                    renderanim(vDanse.name,vDanse.command,vDanse.value,vDanse.anim, vDanse.loop)
                end
                RageUI.Separator(vCat.type2)
                for kDanse, vDanse in pairs(vCat.dansesf) do
                    renderanim(vDanse.name,vDanse.command,vDanse.value,vDanse.anim, vDanse.loop)
                end
                RageUI.Separator(vCat.type10)
                for kDanseH, vDanseH in pairs(vCat.horseDanse) do
                    renderanimoneprops(vDanseH.name,vDanseH.command ,vDanseH.value, vDanseH.anim,vDanseH.loop,vDanseH.Prop,vDanseH.PropBone,vDanseH.PropPlacement)
                end
                RageUI.Separator(vCat.type11)
                for kDanseGl, vDanseGl in pairs(vCat.glowstickdanse) do
                    renderanimtwoprops(vDanseGl.name,vDanseGl.command ,vDanseGl.value, vDanseGl.anim,vDanseGl.loop,vDanseGl.Prop,vDanseGl.PropBone,vDanseGl.PropPlacement,vDanseGl.SecondProp,vDanseGl.SecondPropBone,vDanseGl.SecondPropPlacement)
                end
                RageUI.Separator(vCat.type3)
                for kDanselente, vDanselente in pairs(vCat.danseslente) do
                    renderanim(vDanselente.name,vDanselente.command,vDanselente.value,vDanselente.anim, vDanselente.loop)
                end
                RageUI.Separator(vCat.type4)
                for kDanseidiot, vDanseidiot in pairs(vCat.dansesidiot) do
                    renderanim(vDanseidiot.name,vDanseidiot.command,vDanseidiot.value,vDanseidiot.anim, vDanseidiot.loop)
                end
                RageUI.Separator(vCat.type5)
                for kDansetimide, vDansetimide in pairs(vCat.dansestimide) do
                    renderanim(vDansetimide.name,vDansetimide.command,vDansetimide.value,vDansetimide.anim, vDansetimide.loop)
                end
                RageUI.Separator(vCat.type6)
                for kDansehaut,vDansehaut in pairs(vCat.danseshaut) do 
                    renderanim(vDansehaut.name,vDansehaut.command,vDansehaut.value,vDansehaut.anim,vDansehaut.loop)
                end
            end
        end)

        RageUI.IsVisible(poses,function()
            for kCat, vCat in pairs(Poses) do
                RageUI.Separator(vCat.type)
                for kBC, vBC in pairs(vCat.brascroise) do
                    renderanim(vBC.name,vBC.command,vBC.value,vBC.anim,vBC.loop)
                end
                RageUI.Separator(vCat.type2)
                for kIna, vIna in pairs(vCat.inactif) do
                    renderanim(vIna.name,vIna.command,vIna.value,vIna.anim,vIna.loop)
                end
                RageUI.Separator(vCat.type3)
                for kWait, vWait in pairs(vCat.wait) do
                    renderanim(vWait.name,vWait.command,vWait.value,vWait.anim,vWait.loop)
                end
                RageUI.Separator(vCat.type4)
                for kPens, vPens in pairs(vCat.penser) do
                    renderanim(vPens.name,vPens.command,vPens.value,vPens.anim,vPens.loop)
                end
                
                RageUI.Separator(vCat.type40)
                for kP, vP in pairs(vCat.ppp) do
                    renderanim(vP.name,vP.command,vP.value,vP.anim,vP.loop)
                end
            end
        end)

        RageUI.IsVisible(sit,function()
            for kCat, vCat in pairs(Sits) do
                RageUI.Separator(vCat.type)
                for kSit, vSit in pairs(vCat.sits) do
                    if vSit.name == "S'asseoir sur une chaise " then 
                        renderscenario(vSit.name,vSit.command,vSit.scenario)
                    else
                        renderanim(vSit.name,vSit.command,vSit.value,vSit.anim,vSit.loop)
                    end
                end
                RageUI.Separator(vCat.type2)
                for kFall, vFall in pairs(vCat.tomber) do
                    renderanim(vFall.name,vFall.command,vFall.value,vFall.anim,vFall.loop)
                end
            end
        end)

        RageUI.IsVisible(works,function()
            for kCat, vCat in pairs(Works) do
                RageUI.Separator(vCat.type)
                for kCops, vCops in pairs(vCat.cops) do
                    if vCops.name == "Mains sur la ceinture"  then
                        renderscenario2(vCops.name,vCops.command,vCops.scenario)
                    elseif vCops.name == "Circulation" then 
                        renderscenario2(vCops.name,vCops.command,vCops.scenario)
                    elseif vCops.name == "Garde" then 
                        renderscenario2(vCops.name,vCops.command,vCops.scenario)
                    elseif vCops.name == "Balise de flic" then 
                        renderscenario2(vCops.name,vCops.command,vCops.scenario)
                    elseif vCops.name == "Presse-papiers"  then 
                        renderscenario2(vCops.name,vCops.command,vCops.scenario)
                    elseif vCops.name == "Jumelle" then
                        renderscenario2(vCops.name,vCops.command,vCops.scenario) 
                    elseif vCops.name == "Presse-papiers 2" then 
                        renderanimoneprops(vCops.name,vCops.command ,vCops.value, vCops.anim,vCops.loop,vCops.Prop,vCops.PropBone, vCops.PropPlacement)
                    elseif vCops.name == "Bloc-notes" then 
                        renderanimtwoprops(vCops.name,vCops.command ,vCops.value, vCops.anim,vCops.loop,vCops.Prop,vCops.PropBone, vCops.PropPlacement, vCops.SecondProp,vCops.SecondPropBone,vCops.SecondPropPlacement)
                    else
                        renderanim(vCops.name,vCops.command,vCops.value,vCops.anim,vCops.loop)
                    end
                end
                RageUI.Separator(vCat.type2)
                for kMeca, vMeca in pairs(vCat.mechanic) do
                    if vMeca.name == "Nettoyer" then 
                        renderanimoneprops(vMeca.name,vMeca.command ,vMeca.value, vMeca.anim,vMeca.loop,vMeca.Prop,vMeca.PropBone, vMeca.PropPlacement)

                    elseif vMeca.name == "Nettoyer 2" then 
                        renderanimoneprops(vMeca.name,vMeca.command ,vMeca.value, vMeca.anim,vMeca.loop,vMeca.Prop,vMeca.PropBone, vMeca.PropPlacement)
                    else
                        renderanim(vMeca.name,vMeca.command,vMeca.value,vMeca.anim,vMeca.loop)
                    end
                end
                RageUI.Separator(vCat.type3)
                for kEms, vEms in pairs(vCat.ems) do
                    renderanim(vEms.name,vEms.command,vEms.value,vEms.anim,vEms.loop)
                end
                RageUI.Separator(vCat.type4)
                for kDj, vDj in pairs(vCat.dj) do
                    renderanim(vDj.name,vDj.command,vDj.value,vDj.anim,vDj.loop)
                end
            end
        end)

        RageUI.IsVisible(gang,function()					
            for kCat, vCat in pairs(Gang) do
                RageUI.Separator(vCat.type)
                for kGang, vGang in pairs(vCat.gang) do
                    renderanim(vGang.name,vGang.command,vGang.value,vGang.anim,vGang.loop)
                end
            end
        end)

        RageUI.IsVisible(sport,function()			
            for kCat, vCat in pairs(Sport) do
                RageUI.Separator(vCat.type)
                for kBoxe, vBoxe in pairs(vCat.box) do
                    renderanim(vBoxe.name,vBoxe.command,vBoxe.value,vBoxe.anim,vBoxe.loop)
                end
                RageUI.Separator(vCat.type4)
                for kTK, vTK in pairs(vCat.karate) do
                    renderanim(vTK.name,vTK.command,vTK.value,vTK.anim,vTK.loop)
                end
                RageUI.Separator(vCat.type2)
                for kGolf, vGolf in pairs(vCat.golf) do
                    renderanim(vGolf.name,vGolf.command,vGolf.value,vGolf.anim,vGolf.loop)
                end
                RageUI.Separator(vCat.type3)
                for kJog, vJog in pairs(vCat.jog) do
                    if vJog.name == "Jogging" then 
                        renderscenario2(vJog.name,vJog.command,vJog.scenario)
                    else
                        renderanim(vJog.name,vJog.command,vJog.value,vJog.anim,vJog.loop)
                    end
                end
                RageUI.Separator(vCat.type10)
                for kEti, vEti in pairs(vCat.etirement) do
                    renderanim(vEti.name,vEti.command,vEti.value,vEti.anim,vEti.loop)
                end

            end
        end)

        if not RageUI.Visible(mainf5) and 
        not RageUI.Visible(info) and
        not RageUI.Visible(invetory) and 
        not RageUI.Visible(portefeuille) and 
        not RageUI.Visible(vetmenu) and 
        not RageUI.Visible(vehicle) and
        not RageUI.Visible(radio) and
        not RageUI.Visible(pubs) and 
        not RageUI.Visible(diversmenu) and 
        not RageUI.Visible(keymanage) and 
        not RageUI.Visible(statusjob) and 
        not RageUI.Visible(maininvetory) and 
        not RageUI.Visible(listeitem) and 
        not RageUI.Visible(listeweapon) and
        not RageUI.Visible(listekey) and
        not RageUI.Visible(listeclothes) and  
        not RageUI.Visible(actioninventory) and 
        not RageUI.Visible(gestion) and
        not RageUI.Visible(gestionjob) and
        not RageUI.Visible(gestionjob2) and 
        not RageUI.Visible(billingmenu) and 
        not RageUI.Visible(actionweapon) and 
        not RageUI.Visible(gestionlicense) and
        not RageUI.Visible(anims) and
        not RageUI.Visible(walk) and
        not RageUI.Visible(sexe) and
        not RageUI.Visible(danse) and
        not RageUI.Visible(poses) and
        not RageUI.Visible(sit) and
        not RageUI.Visible(works) and
        not RageUI.Visible(gang) and
        not RageUI.Visible(sport) and
        not RageUI.Visible(frap) and
        not RageUI.Visible(actions) and
        not RageUI.Visible(salue) and
        not RageUI.Visible(figures) and

        not RageUI.Visible(props) then 
            mainf5 = RMenu:DeleteType("mainf5")
        end
    end
end


Keys.Register("F5", "Menu_Interacion", "Menu F5", function()
    if not PlayerIsDead then 
        openMenuF5()
    end
end)



Citizen.CreateThread(function()
	while true do
		if NoCourir then
			Citizen.Wait(10)
		else
			Wait(5000)
		end

		if NoCourir then
			DisableControlAction(0, 21, true) -- INPUT_SPRINT
			DisableControlAction(0, 22, true) -- INPUT_JUMP
			DisableControlAction(0, 24, true) -- INPUT_ATTACK
			DisableControlAction(0, 44, true) -- INPUT_COVER
			DisableControlAction(0, 45, true) -- INPUT_RELOAD
			DisableControlAction(0, 140, true) -- INPUT_MELEE_ATTACK_LIGHT
			DisableControlAction(0, 141, true) -- INPUT_MELEE_ATTACK_HEAVY
			DisableControlAction(0, 142, true) -- INPUT_MELEE_ATTACK_ALTERNATE
			DisableControlAction(0, 143, true) -- INPUT_MELEE_BLOCK
			DisableControlAction(0, 144, true) -- PARACHUTE DEPLOY
			DisableControlAction(0, 145, true) -- PARACHUTE DETACH
			DisableControlAction(0, 243, true) -- INPUT_ENTER_CHEAT_CODE
			DisableControlAction(0, 257, true) -- INPUT_ATTACK2
			DisableControlAction(0, 263, true) -- INPUT_MELEE_ATTACK1
			DisableControlAction(0, 264, true) -- INPUT_MELEE_ATTACK2
			DisableControlAction(0, 73, true) -- INPUT_X
		end
	end
end)


personal = {
    pedId = function()
        return PlayerPedId()
    end,

    headingped = function()
        return GetEntityHeading(personal.pedId())
    end
}

local PlayerProps = {}

Sotek = {
	pointing = false,
	handsUp = false,
	crouched = false
}

--Bouton pour les anims
function renderanim(label,desc, value, anim,loop)
    RageUI.Button(label, "/e ~p~"..desc, {RightLabel = ""}, true, {
        onSelected = function()
            DestroyAllProps()
            Sotek.handsUp = false

            startAnim(value, anim,loop)
        end
    })
end

function renderanimoneprops(label,desc, value, anim,loop, name,bone,PropPlacement)
    RageUI.Button(label, "/e ~p~"..desc, {RightLabel = "(props)"}, true, {
        onSelected = function()
            DestroyAllProps()
            Sotek.handsUp = false

            local PropPl1, PropPl2, PropPl3, PropPl4, PropPl5, PropPl6 = table.unpack(PropPlacement)
            
            AddPropToPlayer(name, bone, PropPl1, PropPl2, PropPl3, PropPl4, PropPl5, PropPl6 )
            startAnim(value, anim,loop)
        end
    })
end

function renderanimtwoprops(label,desc, value, anim,loop, name,bone,PropPlacement,name2,bone2, SecondPlacement)
    RageUI.Button(label, "/e ~p~"..desc, {RightLabel = ""}, true, {
        onSelected = function()
            DestroyAllProps()
            Sotek.handsUp = false
            local PropPl1, PropPl2, PropPl3, PropPl4, PropPl5, PropPl6 = table.unpack(PropPlacement)
            local SecondPropPl1, SecondPropPl2, SecondPropPl3, SecondPropPl4, SecondPropPl5, SecondPropPl6 = table.unpack(SecondPlacement)
            AddPropToPlayer(name, bone, PropPl1, PropPl2, PropPl3, PropPl4, PropPl5, PropPl6 )
            AddPropToPlayer(name2, bone2, SecondPropPl1, SecondPropPl2, SecondPropPl3, SecondPropPl4, SecondPropPl5, SecondPropPl6)

            startAnim(value, anim,loop)
        end
    })
end

function renderscenario(label,desc, anim)
RageUI.Button(label, "/e ~p~"..desc, {RightLabel = ""}, true, {
    onSelected = function()
        DestroyAllProps()
        Sotek.handsUp = false
        startScenario(anim)
    end
})
end

function renderscenario2(label,desc, anim)
RageUI.Button(label, "/e ~p~"..desc, {RightLabel = ""}, true, {
    onSelected = function()
        DestroyAllProps()
        startScenario2(anim)
    end
})
end

function renderanimonePtfs(label,desc, value, anim,loop, name,bone,PropPlacement, name3,asset,PtfxPlacement)
	RageUI.Button(label, "/e ~p~"..desc, {RightLabel = ""}, true, {
		onSelected = function()
			Ptfx = true	 	
			DestroyAllProps()
			ESX.ShowNotification('Appuyer  ~p~ G ~s~sur utiliser l\'attaque spécial.')
			Ptfx1, Ptfx2, Ptfx3, Ptfx4, Ptfx5, Ptfx6, PtfxScale = table.unpack(PtfxPlacement)
			PtfxAsset = asset
			PtfxName = name3
			PtfxPrompt = true
			PtfxThis(PtfxAsset)
			PropPl1, PropPl2, PropPl3, PropPl4, PropPl5, PropPl6 = table.unpack(PropPlacement)
			AddPropToPlayer(name, bone, PropPl1, PropPl2, PropPl3, PropPl4, PropPl5, PropPl6 )
			startAnim(value, anim,loop)
		end
	})
end

function PtfxStart()
    if PtfxNoProp then
      PtfxAt = PlayerPedId()
    else
      PtfxAt = prop
    end
    UseParticleFxAssetNextCall(PtfxAsset)
    Ptfx = StartNetworkedParticleFxLoopedOnEntityBone(PtfxName, PtfxAt, Ptfx1, Ptfx2, Ptfx3, Ptfx4, Ptfx5, Ptfx6, GetEntityBoneIndexByName(PtfxName, "VFX"), 1065353216, 0, 0, 0, 1065353216, 1065353216, 1065353216, 0)
    SetParticleFxLoopedColour(Ptfx, 1.0, 1.0, 1.0)
    table.insert(PlayerParticles, Ptfx)
end

function PtfxStop()
	for a,b in pairs(PlayerParticles) do
	  StopParticleFxLooped(b, false)
	  table.remove(PlayerParticles, a)
	end
end

function PtfxThis(asset)
	while not HasNamedPtfxAssetLoaded(asset) do
	  RequestNamedPtfxAsset(asset)
	  Wait(10)
	end
	UseParticleFxAssetNextCall(asset)
end

function FPtfx()
	Citizen.CreateThread(function()
		while Ptfx do	
		  if PtfxPrompt then
			if IsControlPressed(1, 47) then
			  PtfxStart()
			  Wait(300)
			  PtfxStop()
			end
		  end
		  Citizen.Wait(1)
		end
	end)
end

function setUniform(value, plyPed)
    local animations = {
        torso = {dict = 'clothingtie', anim = 'try_tie_neutral_a'},
        pants = {dict = 're@construction', anim = 'out_of_breath'},
        shoes = {dict = 'random@domestic', anim = 'pickup_low'},
        bag = {dict = 'clothingtie', anim = 'try_tie_neutral_a'},
        bproof = {dict = 'clothingtie', anim = 'try_tie_neutral_a'}
    }

    local defaultClothes = {
        torso = {['torso_1'] = 15, ['torso_2'] = 0, ['tshirt_1'] = 15, ['tshirt_2'] = 0, ['arms'] = 15},
        pants = function(sex)
            return sex == 0 and {['pants_1'] = 14, ['pants_2'] = 0} or {['pants_1'] = 15, ['pants_2'] = 0}
        end,
        shoes = function(sex)
            return {['shoes_1'] = 34, ['shoes_2'] = 0}
        end,
        bag = {['bags_1'] = 0, ['bags_2'] = 0},
        bproof = {['bproof_1'] = 0, ['bproof_2'] = 0}
    }

    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
        TriggerEvent('skinchanger:getSkin', function(skina)
            if animations[value] then
                -- Jouer l'animation associée
                startAnim(animations[value].dict, animations[value].anim)
                Citizen.Wait(1000)
                ClearPedTasks(plyPed)

                -- Charger les vêtements
                if value == 'torso' then
                    if skin.torso_1 ~= skina.torso_1 then
                        TriggerEvent('skinchanger:loadClothes', skina, {
                            ['torso_1'] = skin.torso_1,
                            ['torso_2'] = skin.torso_2,
                            ['tshirt_1'] = skin.tshirt_1,
                            ['tshirt_2'] = skin.tshirt_2,
                            ['arms'] = skin.arms
                        })
                    else
                        TriggerEvent('skinchanger:loadClothes', skina, defaultClothes.torso)
                    end
                elseif value == 'pants' then
                    if skin.pants_1 ~= skina.pants_1 then
                        TriggerEvent('skinchanger:loadClothes', skina, {['pants_1'] = skin.pants_1, ['pants_2'] = skin.pants_2})
                    else
                        TriggerEvent('skinchanger:loadClothes', skina, defaultClothes.pants(skin.sex))
                    end
                elseif value == 'shoes' then
                    if skin.shoes_1 ~= skina.shoes_1 then
                        TriggerEvent('skinchanger:loadClothes', skina, {['shoes_1'] = skin.shoes_1, ['shoes_2'] = skin.shoes_2})
                    else
                        TriggerEvent('skinchanger:loadClothes', skina, defaultClothes.shoes(skin.sex))
                    end
                elseif value == 'bag' then
                    if skin.bags_1 ~= skina.bags_1 then
                        TriggerEvent('skinchanger:loadClothes', skina, {['bags_1'] = skin.bags_1, ['bags_2'] = skin.bags_2})
                    else
                        TriggerEvent('skinchanger:loadClothes', skina, defaultClothes.bag)
                    end
                elseif value == 'bproof' then
                    if skin.bproof_1 ~= skina.bproof_1 then
                        TriggerEvent('skinchanger:loadClothes', skina, {['bproof_1'] = skin.bproof_1, ['bproof_2'] = skin.bproof_2})
                    else
                        TriggerEvent('skinchanger:loadClothes', skina, defaultClothes.bproof)
                    end
                end
            end
        end)
    end)
end


function renderwalk(label,value)
    RageUI.Button(label, false, {RightLabel = ""}, true, {
        onSelected = function()
            Sotek.handsUp = false
            startAttitude(value)
        end
    })
end

function LoadPropDict(model)
    while not HasModelLoaded(GetHashKey(model)) do
        RequestModel(GetHashKey(model))
        Wait(10)
    end
end
      
function DestroyAllProps()
    for _,v in pairs(PlayerProps) do
        DeleteEntity(v)
    end
    PlayerHasProp = false
end

function AddPropToPlayer(prop1, bone, off1, off2, off3, rot1, rot2, rot3)
    local Player = personal.pedId()
    local x,y,z = table.unpack(GetEntityCoords(Player))
      
    if not HasModelLoaded(prop1) then
        LoadPropDict(prop1)
    end
      
    prop = CreateObject(GetHashKey(prop1), x, y, z+0.2,  true,  true, true)
    AttachEntityToEntity(prop, Player, GetPedBoneIndex(Player, bone), off1, off2, off3, rot1, rot2, rot3, true, true, false, true, 1, true)
    table.insert(PlayerProps, prop)
    PlayerHasProp = true
    SetModelAsNoLongerNeeded(prop1)
end

function startAttitude(anim)
    ESX.Streaming.RequestAnimSet(anim, function()
        SetPedMotionBlur(personal.pedId(), false)
        SetPedMovementClipset(personal.pedId(), anim, true)
        RemoveAnimSet(anim)
    end)
end

function startAnim(lib, anim,loop)
    ESX.Streaming.RequestAnimDict(lib, function()
        TaskPlayAnim(PlayerPedId(), lib, anim, 2.0, 2.0, 9999999999, loop, 0, false, false, false)
    end)
end

function startScenario(anim)
    PlayerPos = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 0 - 0.5, -0.5);
    TaskStartScenarioAtPosition(GetPlayerPed(-1), anim, PlayerPos['x'], PlayerPos['y'], PlayerPos['z'], GetEntityHeading(PlayerPedId()), 0, 1, false)
end 
        
function startScenario2(anim)
    TaskStartScenarioInPlace(GetPlayerPed(-1), anim, 0, true)
end 
    
function crouchandpointing(default)
    Citizen.CreateThread(function()
        while default do
                
            Citizen.Wait(100)
            if Sotek.crouched or Sotek.handsUp or Sotek.pointing then
                if not IsPedOnFoot(PlayerPedId()) then
                    ResetPedMovementClipset(plyPed, 0)
                    stopPointing()
                    Sotek.crouched, Sotek.handsUp, Sotek.pointing = false, false, false
                elseif Sotek.pointing then
                    local ped = PlayerPedId()
                    local camPitch = GetGameplayCamRelativePitch()
        
                    if camPitch < -70.0 then
                        camPitch = -70.0
                    elseif camPitch > 42.0 then
                        camPitch = 42.0
                    end
        
                    camPitch = (camPitch + 70.0) / 112.0
        
                    local camHeading = GetGameplayCamRelativeHeading()
                    local cosCamHeading = Cos(camHeading)
                    local sinCamHeading = Sin(camHeading)
        
                    if camHeading < -180.0 then
                        camHeading = -180.0
                    elseif camHeading > 180.0 then
                        camHeading = 180.0
                    end
        
                    camHeading = (camHeading + 180.0) / 360.0
                    local coords = GetOffsetFromEntityInWorldCoords(ped, (cosCamHeading * -0.2) - (sinCamHeading * (0.4 * camHeading + 0.3)), (sinCamHeading * -0.2) + (cosCamHeading * (0.4 * camHeading + 0.3)), 0.6)
                    local rayHandle, blocked = GetShapeTestResult(StartShapeTestCapsule(coords.x, coords.y, coords.z - 0.2, coords.x, coords.y, coords.z + 0.2, 0.4, 95, ped, 7))
        
                    SetTaskMoveNetworkSignalFloat(ped, 'Pitch', camPitch)
                    SetTaskMoveNetworkSignalFloat(ped, 'Heading', (camHeading * -1.0) + 1.0)
                    SetTaskMoveNetworkSignalBool(ped, 'isBlocked', blocked)
                    SetTaskMoveNetworkSignalBool(ped, 'isFirstPerson', N_0xee778f8c7e1142e2(N_0x19cafa3c87f7c2ff()) == 4)
                end
            end
        end
    end)
end
    
function EmoteCancel()
    PtfxPrompt = false
    PtfxStop()
    ClearPedTasks(GetPlayerPed(-1))
    DestroyAllProps()
    ResetPedMovementClipset(PlayerPedId())
end

Keys.Register('X', 'X', 'Annuler l\'emote', function()
	Ptfx = false
	local ped = GetPlayerPed(-1)

    if not PlayerIsDead then
        if Sotek.handsUp then 
            ClearPedSecondaryTask(personal.pedId())
        else	
            DestroyAllProps()
            ClearPedTasks(ped);
            ResetPedMovementClipset(PlayerPedId())
            Ptfx = false

        end
        Ptfx = false
    end
end)
Keys.Register('Y', 'Y', 'Lever les mains', function()
	local plyPed = personal.pedId()

    if not PlayerIsDead then
        if (DoesEntityExist(plyPed)) and not (IsEntityDead(plyPed)) and (IsPedOnFoot(plyPed)) then
            if Sotek.pointing then
                Sotek.pointing = false
            end

            Sotek.handsUp = not Sotek.handsUp

            if Sotek.handsUp then
                ESX.Streaming.RequestAnimDict('random@mugging3', function()
                    TaskPlayAnim(plyPed, 'random@mugging3', 'handsup_standing_base', 8.0, -8, -1, 49, 0, 0, 0, 0)
                    RemoveAnimDict('random@mugging3')
                end)
            else
                ClearPedSecondaryTask(plyPed)
            end
        end
    end
end)


Keys.Register('B', 'B', 'Pointer du doigt', function()
	local plyPed = personal.pedId()

    if not PlayerIsDead then
        if (DoesEntityExist(plyPed)) and (not IsEntityDead(plyPed)) and (IsPedOnFoot(plyPed)) then
            if Sotek.handsUp then
                Sotek.handsUp = false
            end

            Sotek.pointing = not Sotek.pointing

            if Sotek.pointing then
                startPointing(plyPed)
                crouchandpointing(true)
            else
                stopPointing(plyPed)
                crouchandpointing(false)
            end
        end
    end
end)

Keys.Register('LCONTROL', 'LCONTROL', 'S\'accroupir', function()
	local plyPed = PlayerPedId()

    if not PlayerIsDead then
        DisableControlAction(1, 36, true)

        if (DoesEntityExist(plyPed)) and (not IsEntityDead(plyPed)) and (IsPedOnFoot(plyPed)) then
            Sotek.crouched = not Sotek.crouched

            if Sotek.crouched then 
                crouchandpointing(true)

                ESX.Streaming.RequestAnimSet('move_ped_crouched', function()
                    SetPedMovementClipset(plyPed, 'move_ped_crouched', 0.25)
                    RemoveAnimSet('move_ped_crouched')
                end)
            else
                crouchandpointing(false)
                ResetPedMovementClipset(plyPed, 0)
            end
        end
    end
end)

local menuVisible = false

function ToggleRadioMenu()
    RageUI.Visible(radio, menuVisible) -- Affiche ou masque le menu
end

-- Enregistre la commande associée à la touche
RegisterCommand("openradio", function()
    ToggleRadioMenu()
end, false)

-- Associe la commande à une touche avec un alias descriptif
RegisterKeyMapping("openradio", "Ouvrir le menu radio", "keyboard", "F9")

