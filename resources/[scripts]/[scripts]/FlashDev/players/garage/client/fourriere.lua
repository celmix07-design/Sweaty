ESX = nil
local isMenuOpen = false
local playerPed = PlayerPedId()
local playerCoords = GetEntityCoords(playerPed)

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

-- Fonction pour faire apparaître le véhicule
local function SpawnVehicle(vehicleData, plate)
    local spawnCoords = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 5.0, 0.0)
    ESX.Game.SpawnVehicle(vehicleData.model, spawnCoords, GetEntityHeading(PlayerPedId()), function(vehicle)
        ESX.Game.SetVehicleProperties(vehicle, vehicleData)
        SetVehicleNumberPlateText(vehicle, plate)
        TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
        SetVehicleEngineOn(vehicle, true, true)
    end)
end

local menu_fouriere = RageUI.CreateMenu(nil, "FOURIERE")
menu_fouriere.Closed = function()
    isMenuOpen = false
end

local pound = { poundlist = {} }

-- Fonction pour ouvrir le menu de la fourrière
local function openPound()
    if not isMenuOpen then
        isMenuOpen = true
        RageUI.Visible(menu_fouriere, true)
        CreateThread(function()
            while isMenuOpen do
                RageUI.IsVisible(menu_fouriere, function()
                    RageUI.Separator("~g~↓~s~    Liste de véhicule(s)    ~g~↓")
                    for i, vehicleData in ipairs(pound.poundlist) do
                        local hash = vehicleData.vehicle.model
                        local model = vehicleData.vehicle
                        local nomveh = GetDisplayNameFromVehicleModel(hash)
                        local nomvehtexte = GetLabelText(nomveh)
                        local plaque = vehicleData.plate

                        RageUI.Button(nomvehtexte .. " | ~o~" .. plaque, nil, {}, true, {
                            onSelected = function()
                                ESX.TriggerServerCallback("nrc:BuyPound", function(callback_pound)
                                    if callback_pound then
                                        SpawnVehicle(vehicleData.vehicle, plaque)
                                        -- Réinitialiser l'état du véhicule
                                        TriggerServerEvent("nrc:resetVehicleState", plaque)
                                        -- Retirer le véhicule de la liste locale
                                        table.remove(pound.poundlist, i)
                                        if #pound.poundlist == 0 then
                                            RageUI.CloseAll()
                                            isMenuOpen = false
                                        end
                                    end
                                end)
                            end
                        })
                    end
                end)
                Wait(0)
            end
        end)
    end
end

-- Thread principal pour vérifier la proximité des markers
CreateThread(function()
    while true do
        local waitTime = 500
        playerPed = PlayerPedId()
        playerCoords = GetEntityCoords(playerPed)

        for _, pos in ipairs(ServerConfigGarage.pound) do
            local dist = #(playerCoords - vector3(pos.x, pos.y, pos.z))

            if dist <= 10 then
                waitTime = 0
                DrawMarker(ServerConfig.MarkerFourriere.type, pos.x, pos.y, pos.z, 0.0, 0.0, 0.0, 0, 0.0, 0.0, ServerConfig.MarkerFourriere.x, ServerConfig.MarkerFourriere.y, ServerConfig.MarkerFourriere.z,ServerConfig.MarkerFourriere.r, ServerConfig.MarkerFourriere.g, ServerConfig.MarkerFourriere.b,ServerConfig.MarkerFourriere.a, false, false, 2, ServerConfig.MarkerFourriere.rotate, nil, nil, false)

                if dist <= 2 then
                    ESX.ShowHelpNotification("Appuyer sur [~o~E~s~] pour accéder à la fourrière")
                    if IsControlJustPressed(0, 51) then
                        ESX.TriggerServerCallback("nrc:vehiclelistPound", function(ownedCars)
                            pound.poundlist = ownedCars
                            openPound()
                        end)
                    end
                end
            end
        end

        Wait(waitTime)
    end
end)
