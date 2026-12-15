ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local PlayerData = {}

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
     PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)  
	PlayerData.job = job  
	Citizen.Wait(5000) 
end)


RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
end)


RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setJob2')
AddEventHandler('esx:setJob2', function(job2)
    ESX.PlayerData.job2 = job2
end)

function Menuf6Unicorn()
    local fUnicornf6 = RageUIv1.CreateMenu("", "Interactions")
    RageUIv1.Visible(fUnicornf6, not RageUIv1.Visible(fUnicornf6))
    while fUnicornf6 do
        Citizen.Wait(0)
            RageUIv1.IsVisible(fUnicornf6, true, true, true, function()

                RageUIv1.Separator("↓ Facture ↓")

                RageUIv1.ButtonWithStyle("Facture",nil, {RightLabel = "→"}, true, function(_,_,s)
                    local player, distance = ESX.Game.GetClosestPlayer()
                    if s then
                        local raison = ""
                        local montant = 0
                        AddTextEntry("FMMC_MPM_NA", "Objet de la facture")
                        DisplayOnscreenKeyboard(1, "FMMC_MPM_NA", "Donnez le motif de la facture :", "", "", "", "", 30)
                        while (UpdateOnscreenKeyboard() == 0) do
                            DisableAllControlActions(0)
                            Wait(0)
                        end
                        if (GetOnscreenKeyboardResult()) then
                            local result = GetOnscreenKeyboardResult()
                            if result then
                                raison = result
                                result = nil
                                AddTextEntry("FMMC_MPM_NA", "Montant de la facture")
                                DisplayOnscreenKeyboard(1, "FMMC_MPM_NA", "Indiquez le montant de la facture :", "", "", "", "", 30)
                                while (UpdateOnscreenKeyboard() == 0) do
                                    DisableAllControlActions(0)
                                    Wait(0)
                                end
                                if (GetOnscreenKeyboardResult()) then
                                    result = GetOnscreenKeyboardResult()
                                    if result then
                                        montant = result
                                        result = nil
                                        if player ~= -1 and distance <= 3.0 then
                                            TriggerServerEvent('esx_billing:sendBill', GetPlayerServerId(player), 'society_unicorn', ('Vanilla Unicorn'), montant)
                                            TriggerEvent('esx:showAdvancedNotification', 'Fl~g~ee~s~ca ~g~Bank', 'Facture envoyée : ', 'Vous avez envoyé une facture d\'un montant de : ~g~'..montant.. '$ ~s~pour cette raison : ~b~' ..raison.. '', 'CHAR_REDSIDE_FLEECA', 9)
                                        else
                                            ESX.ShowNotification("~b~Probleme~s~: Aucuns joueurs proche")
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)


                RageUIv1.Separator("↓ Annonce ↓")



                RageUIv1.ButtonWithStyle("Annonces d'ouverture",nil, {RightLabel = "→"}, true, function(Hovered, Active, Selected)
                    if Selected then       
                        TriggerServerEvent('fUnicorn:Ouvert')
                    end
                end)
        
                RageUIv1.ButtonWithStyle("Annonces de fermeture",nil, {RightLabel = "→"}, true, function(Hovered, Active, Selected)
                    if Selected then      
                        TriggerServerEvent('fUnicorn:Fermer')
                    end
                end)
        
                RageUIv1.ButtonWithStyle("Personnalisé", nil, {RightLabel = nil}, true, function(Hovered, Active, Selected)
                    if (Selected) then
                        local msg = KeyboardInput("Message", "Annonce Personnalisé", "", 100)
                        TriggerServerEvent('fUnicorn:Perso', msg)
                    end
                end)
                end, function() 
                end)
    
                if not RageUIv1.Visible(fUnicornf6) then
                    fUnicornf6 = RMenu:DeleteType("Vanilla Unicorn", true)
        end
    end
end

Keys.Register('F6', 'Unicorn', 'Ouvrir le menu Vanilla Unicorn', function()
	if ESX.PlayerData.job and ESX.PlayerData.job.name == 'unicorn' then
    	Menuf6Unicorn()
	end
end)

function OpenPrendreMenu()
    local PrendreMenu = RageUIv1.CreateMenu("", "Nos produits")
    PrendreMenu:SetRectangleBanner(147, 112, 219)
        RageUIv1.Visible(PrendreMenu, not RageUIv1.Visible(PrendreMenu))
    while PrendreMenu do
        Citizen.Wait(0)
            RageUIv1.IsVisible(PrendreMenu, true, true, true, function()
            for k,v in pairs(UnicornBar.item) do
            RageUIv1.ButtonWithStyle(v.Label.. ' Prix: ' .. v.Price .. '$', nil, { }, true, function(Hovered, Active, Selected)
              if (Selected) then
                  TriggerServerEvent('fUnicorn:bar', v.Name, v.Price)
                end
            end)
        end
                end, function() 
                end)
    
                if not RageUIv1.Visible(PrendreMenu) then
                    PrendreMenu = RMenu:DeleteType("Vanilla Unicorn", true)
        end
    end
end


Citizen.CreateThread(function()
    while true do
        local Timer = 750
        if ESX.PlayerData.job and ESX.PlayerData.job.name == 'unicorn' then
        local plyCoords3 = GetEntityCoords(PlayerPedId(), false)
        local dist3 = Vdist(plyCoords3.x, plyCoords3.y, plyCoords3.z, Unicorn.pos.MenuPrendre.position.x, Unicorn.pos.MenuPrendre.position.y, Unicorn.pos.MenuPrendre.position.z)
        if dist3 <= 7.0 and Unicorn.jeveuxmarker then
            Timer = 0
            DrawMarker(20, Unicorn.pos.MenuPrendre.position.x, Unicorn.pos.MenuPrendre.position.y, Unicorn.pos.MenuPrendre.position.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 147, 112, 219, 255, 0, 1, 2, 0, nil, nil, 0)
            end
            if dist3 <= 2.0 then
                Timer = 0   
                        RageUIv1.Text({ message = "Appuyez sur ~b~[E]~s~ pour accéder au bar", time_display = 1 })
                        if IsControlJustPressed(1,51) then           
                            OpenPrendreMenu()
                    end   
                end
            end 
        Citizen.Wait(Timer)
    end
end)



function Coffreunicorn()
    local Cunicorn = RageUIv1.CreateMenu("", "Vanilla Unicorn")
    Cunicorn:SetRectangleBanner(147, 112, 219)
        RageUIv1.Visible(Cunicorn, not RageUIv1.Visible(Cunicorn))
            while Cunicorn do
            Citizen.Wait(0)
            RageUIv1.IsVisible(Cunicorn, true, true, true, function()

                RageUIv1.Separator("↓ Objet / Arme ↓")

                    RageUIv1.ButtonWithStyle("Retirer",nil, {RightLabel = ""}, true, function(Hovered, Active, Selected)
                        if Selected then
                            UnicornRetirerobjet()
                            RageUIv1.CloseAll()
                        end
                    end)
                    
                    RageUIv1.ButtonWithStyle("Déposer",nil, {RightLabel = ""}, true, function(Hovered, Active, Selected)
                        if Selected then
                            UnicornDeposerobjet()
                            RageUIv1.CloseAll()
                        end
                    end)
                end, function()
                end)
            if not RageUIv1.Visible(Cunicorn) then
            Cunicorn = RMenu:DeleteType("Cunicorn", true)
        end
    end
end

Citizen.CreateThread(function()
        while true do
            local Timer = 800
            if ESX.PlayerData.job and ESX.PlayerData.job.name == 'unicorn' then
            local plycrdjob = GetEntityCoords(PlayerPedId(), false)
            local jobdist = Vdist(plycrdjob.x, plycrdjob.y, plycrdjob.z, Unicorn.pos.coffre.position.x, Unicorn.pos.coffre.position.y, Unicorn.pos.coffre.position.z)
            if jobdist <= 10.0 and Unicorn.jeveuxmarker then
                Timer = 0
                DrawMarker(20, Unicorn.pos.coffre.position.x, Unicorn.pos.coffre.position.y, Unicorn.pos.coffre.position.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 147, 112, 219, 255, 0, 1, 2, 0, nil, nil, 0)
                end
                if jobdist <= 1.0 then
                    Timer = 0
                        RageUIv1.Text({ message = "Appuyez sur ~b~[E]~s~ pour accéder au coffre", time_display = 1 })
                        if IsControlJustPressed(1,51) then
                        Coffreunicorn()
                    end   
                end
            end 
        Citizen.Wait(Timer)   
    end
end)


-- Garage

function GarageUnicorn()
  local GUnicorn = RageUIv1.CreateMenu("", "Vanilla Unicorn")
  GUnicorn:SetRectangleBanner(147, 112, 219)
    RageUIv1.Visible(GUnicorn, not RageUIv1.Visible(GUnicorn))
        while GUnicorn do
            Citizen.Wait(0)
                RageUIv1.IsVisible(GUnicorn, true, true, true, function()
                    RageUIv1.ButtonWithStyle("Ranger la voiture", nil, {RightLabel = "→"},true, function(Hovered, Active, Selected)
                        if (Selected) then   
                        local veh,dist4 = ESX.Game.GetClosestVehicle(playerCoords)
                        if dist4 < 4 then
                            DeleteEntity(veh)
                            RageUIv1.CloseAll()
                            end 
                        end
                    end) 

                    for k,v in pairs(GUnicornvoiture) do
                    RageUIv1.ButtonWithStyle(v.nom, nil, {RightLabel = "→"},true, function(Hovered, Active, Selected)
                        if (Selected) then
                        Citizen.Wait(1)  
                            spawnuniCarUnicorn(v.modele)
                            RageUIv1.CloseAll()
                            end
                        end)
                    end
                end, function()
                end)
            if not RageUIv1.Visible(GUnicorn) then
            GUnicorn = RMenu:DeleteType("Garage", true)
        end
    end
end

Citizen.CreateThread(function()
        while true do
            local Timer = 800
            if ESX.PlayerData.job and ESX.PlayerData.job.name == 'unicorn' then
            local plyCoords3 = GetEntityCoords(PlayerPedId(), false)
            local dist3 = Vdist(plyCoords3.x, plyCoords3.y, plyCoords3.z, Unicorn.pos.garage.position.x, Unicorn.pos.garage.position.y, Unicorn.pos.garage.position.z)
            if dist3 <= 10.0 and Unicorn.jeveuxmarker then
                Timer = 0
                DrawMarker(20, Unicorn.pos.garage.position.x, Unicorn.pos.garage.position.y, Unicorn.pos.garage.position.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 147, 112, 219, 255, 0, 1, 2, 0, nil, nil, 0)
                end
                if dist3 <= 3.0 then
                Timer = 0   
                    RageUIv1.Text({ message = "Appuyez sur ~b~[E]~s~ pour accéder au garage", time_display = 1 })
                    if IsControlJustPressed(1,51) then           
                        GarageUnicorn()
                    end   
                end
            end 
        Citizen.Wait(Timer)
     end
end)

function spawnuniCarUnicorn(car)
    local car = GetHashKey(car)

    RequestModel(car)
    while not HasModelLoaded(car) do
        RequestModel(car)
        Citizen.Wait(0)
    end

    local x, y, z = table.unpack(GetEntityCoords(PlayerPedId(), false))
    local vehicle = CreateVehicle(car, Unicorn.pos.spawnvoiture.position.x, Unicorn.pos.spawnvoiture.position.y, Unicorn.pos.spawnvoiture.position.z, Unicorn.pos.spawnvoiture.position.h, true, false)
    SetEntityAsMissionEntity(vehicle, true, true)
    local newPlate = GenerateSocietyPlate('UNICORN')
    SetVehicleNumberPlateText(vehicle, newPlate)
   -- TriggerServerEvent('garage:RegisterNewKey', 'no', newPlate)
    ESX.ShowNotification('~b~Garage \n~g~- Véhicule sortir !~s~')
    SetPedIntoVehicle(PlayerPedId(),vehicle,-1)
end



itemstock = {}
function UnicornRetirerobjet()
    local Stockunicorn = RageUIv1.CreateMenu("", "Vanilla Unicorn")
    Stockunicorn:SetRectangleBanner(147, 112, 219)
    ESX.TriggerServerCallback('funicorn:getStockItems', function(items) 
    itemstock = items
   
    RageUIv1.Visible(Stockunicorn, not RageUIv1.Visible(Stockunicorn))
        while Stockunicorn do
            Citizen.Wait(0)
                RageUIv1.IsVisible(Stockunicorn, true, true, true, function()
                        for k,v in pairs(itemstock) do 
                            if v.count > 0 then
                            RageUIv1.ButtonWithStyle(v.label, nil, {RightLabel = v.count}, true, function(Hovered, Active, Selected)
                                if Selected then
                                    local count = KeyboardInput("Combien ?", "Combien ?", "", 2)
                                    TriggerServerEvent('funicorn:getStockItem', v.name, tonumber(count))
                                    UnicornRetirerobjet()
                                end
                            end)
                        end
                    end
                end, function()
                end)
            if not RageUIv1.Visible(Stockunicorn) then
            Stockunicorn = RMenu:DeleteType("Coffre", true)
        end
    end
     end)
end

local PlayersItem = {}
function UnicornDeposerobjet()
    local StockPlayer = RageUIv1.CreateMenu("", "Vanilla Unicorn")
    StockPlayer:SetRectangleBanner(147, 112, 219)
    ESX.TriggerServerCallback('funicorn:getPlayerInventory', function(inventory)
        RageUIv1.Visible(StockPlayer, not RageUIv1.Visible(StockPlayer))
    while StockPlayer do
        Citizen.Wait(0)
            RageUIv1.IsVisible(StockPlayer, true, true, true, function()
                for i=1, #inventory.items, 1 do
                    if inventory ~= nil then
                         local item = inventory.items[i]
                            if item.count > 0 then
                                        RageUIv1.ButtonWithStyle(item.label, nil, {RightLabel = item.count}, true, function(Hovered, Active, Selected)
                                            if Selected then
                                            local count = KeyboardInput("Combien ?", 'Combien ?' , '', 8)
                                            TriggerServerEvent('funicorn:putStockItems', item.name, tonumber(count))
                                            UnicornDeposerobjet()
                                        end
                                    end)
                                end
                            else
                                RageUIv1.Separator('Chargement en cours')
                            end
                        end
                    end, function()
                    end)
                if not RageUIv1.Visible(StockPlayer) then
                StockPlayer = RMenu:DeleteType("Coffre", true)
            end
        end
    end)
end