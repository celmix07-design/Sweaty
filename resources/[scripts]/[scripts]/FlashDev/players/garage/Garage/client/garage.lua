ESX = nil
isMenuOpen = false
local playerPed = PlayerPedId()
local playerCoords = GetEntityCoords(playerPed)

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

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

                        RageUI.Button(text .. " | ~b~" .. plaque, nil, {}, true, {
                            onSelected = function()
                                SpawnVehicle(model, plaque)
                                RageUI.CloseAll()
                                isMenuOpen = false
                            end
                        })
                    end
                end)
                Wait(0)
            end
        end)
    end
end

-- Spawn véhicule
function SpawnVehicle(vehicle, plate)
    local coords = GetEntityCoords(PlayerPedId())
    ESX.Game.SpawnVehicle(vehicle.model, coords, GetEntityHeading(PlayerPedId()), function(callback_vehicle)
        ESX.Game.SetVehicleProperties(callback_vehicle, vehicle)
        SetVehRadioStation(callback_vehicle, "OFF")
        SetVehicleFixed(callback_vehicle)
        SetVehicleEngineOn(callback_vehicle, true, true)
        TaskWarpPedIntoVehicle(PlayerPedId(), callback_vehicle, -1)
    end)
    TriggerServerEvent("nrc:breakveh", plate, false)
end

-- Retourner un véhicule
local function ReturnVeh()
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
                DrawMarker(36, pos.x, pos.y, pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.5, 1.5, 1.5, 47, 232, 64, 255, false, true, 2, true)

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
                DrawMarker(36, pos.x, pos.y, pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.5, 1.5, 1.5, 190, 0, 0, 255, false, true, 2, true)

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
