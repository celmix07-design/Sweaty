isMenuOpen = false
local playerPed = PlayerPedId()
local playerCoords = GetEntityCoords(playerPed)

local garage_menu = RageUI.CreateMenu(nil, "Garage")
garage_menu.Closed = function()
    isMenuOpen = false
end

local Garage = { vehiclelist = {} }

-- Menu du garage
local function openGarage()
    if not isMenuOpen then
        isMenuOpen = true
        RageUI.Visible(garage_menu, true)
        CreateThread(function()
            while isMenuOpen do
                RageUI.IsVisible(garage_menu, function()
                    RageUI.Separator("~g~↓~s~ Liste de véhicule(s) ~g~↓")
                    for _, vehicleData in ipairs(Garage.vehiclelist) do
                        local hash = vehicleData.vehicle.model
                        local model = vehicleData.vehicle
                        local nomVehicle = GetDisplayNameFromVehicleModel(hash)
                        local text = GetLabelText(nomVehicle)
                        local plaque = vehicleData.plate

                        RageUI.Button(text .. " | " .. ServerConfig.color .. plaque, nil, {}, true, {
                            onSelected = function()
                                -- Vérifier si le véhicule est disponible
                                ESX.TriggerServerCallback("nrc:checkVehicleAvailable", function(isAvailable)
                                    if isAvailable then
                                        local coords = GetEntityCoords(PlayerPedId())
                                        ESX.Game.SpawnVehicle(model.model, coords, GetEntityHeading(PlayerPedId()), function(callback_vehicle)
                                            ESX.Game.SetVehicleProperties(callback_vehicle, model)
                                            SetVehRadioStation(callback_vehicle, "OFF")
                                            SetVehicleFixed(callback_vehicle)
                                            SetVehicleEngineOn(callback_vehicle, true, true)
                                            TaskWarpPedIntoVehicle(PlayerPedId(), callback_vehicle, -1)
                                            TriggerServerEvent("nrc:breakveh", plaque, false)
                                        end)
                                        RageUI.CloseAll()
                                        isMenuOpen = false
                                    else
                                        ESX.ShowNotification("~r~Ce véhicule est déjà sorti. Vous devez d'abord le ranger ou le récupérer à la fourrière.")
                                    end
                                end, plaque)
                            end,
                            onActive = function()
                                if model ~= vehicleData.vehicle then
                                    model = vehicleData.vehicle
                                end
                            end,
                        })
                    end
                end)
                Wait(0)
            end
        end)
    end
end

-- Retourner un véhicule
function ReturnVeh()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        local vehicle = GetVehiclePedIsIn(playerPed, false)
        local Propsvehicle = ESX.Game.GetVehicleProperties(vehicle)

        ESX.TriggerServerCallback("nrc:returnveh", function(valid)
            if valid then
                ESX.Game.DeleteVehicle(vehicle)
                TriggerServerEvent("nrc:breakveh", Propsvehicle.plate, true)
                ESX.ShowNotification("~g~Véhicule rangé avec succès!")
            else
                ESX.ShowNotification("~r~Impossible de ranger ce véhicule.")
            end
        end, Propsvehicle)
    else
        ESX.ShowNotification("~r~Aucun véhicule à ranger.")
    end
end

-- Marker et menu
CreateThread(function()
    while true do
        local waitTime = 500
        playerCoords = GetEntityCoords(PlayerPedId())

        for _, pos in ipairs(ServerConfigGarage.sortie) do
            local dist = #(playerCoords - vector3(pos.x, pos.y, pos.z))

            if dist <= 15 then
                waitTime = 0
                DrawMarker(ServerConfig.MarkerSortie.type, pos.x, pos.y, pos.z, 0.0, 0.0, 0.0, 0, 0.0, 0.0, ServerConfig.MarkerSortie.x, ServerConfig.MarkerSortie.y, ServerConfig.MarkerSortie.z,ServerConfig.MarkerSortie.r, ServerConfig.MarkerSortie.g, ServerConfig.MarkerSortie.b,ServerConfig.MarkerSortie.a, false, false, 2, ServerConfig.MarkerSortie.rotate, nil, nil, false)

                if dist <= 2 then
                    ESX.ShowHelpNotification("Appuyez sur [~g~E~s~] pour accéder au garage")
                    if IsControlJustPressed(0, 51) then
                        ESX.TriggerServerCallback("nrc:vehiclelist", function(ownedCars)
                            Garage.vehiclelist = ownedCars
                            openGarage()
                        end)
                    end
                end
            end
        end

        for _, pos in ipairs(ServerConfigGarage.rentrer) do
            local dist = #(playerCoords - vector3(pos.x, pos.y, pos.z))

            if dist <= 15 then
                waitTime = 0
                DrawMarker(ServerConfig.MarkerRentrer.type, pos.x, pos.y, pos.z, 0.0, 0.0, 0.0, 0, 0.0, 0.0, ServerConfig.MarkerRentrer.x, ServerConfig.MarkerRentrer.y, ServerConfig.MarkerRentrer.z,ServerConfig.MarkerRentrer.r, ServerConfig.MarkerRentrer.g, ServerConfig.MarkerRentrer.b,ServerConfig.MarkerRentrer.a, false, false, 2, ServerConfig.MarkerRentrer.rotate, nil, nil, false)

                if dist <= 2 then
                    ESX.ShowHelpNotification("Appuyez sur [~r~E~s~] pour ranger votre véhicule")
                    if IsControlJustPressed(0, 51) then
                        ReturnVeh()
                    end
                end
            end
        end

        Wait(waitTime)
    end
end)
