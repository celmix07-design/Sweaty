local Couldown = false

local LocationVehicleStart = {
    --{Label = 'Bicyclette', Name = 'bike', Price = 100}, 
    --{Label = 'Polo', Name = 'vwpolo', Price = 200}, 
    --{Label = 'BMX', Name = 'bmx', Price = 75}, 
    --{Label = 'Race Bike', Name = 'tribike2', Price = 300},
    {Label = 'faggio', Name = 'faggio', Price = 1500},
    {Label = 'Panto', Name = 'panto', Price = 1500}
}

LocationVehicle = { 
    {Label = 'Panto', Name = 'panto', Price = 1500}
}

local LocationVehicleJetski = {
    {Label = 'Jetski', Name = 'seashark', Price = 1000}, 
    {Label = 'Jetski 2', Name = 'seashark2', Price = 1000}, 
    {Label = 'Jetski 3', Name = 'seashark3', Price = 1000}, 
    {Label = 'Petit Bateau', Name = 'suntrap', Price = 2500},
    {Label = 'Bateau Rapide', Name = 'dinghy2', Price = 3000},
}

local LocationVelo = {
    {Label = 'BMX', Name = 'bmx', Price = 75}, 
    {Label = 'Cruiser', Name = 'cruiser', Price = 100}, 
    {Label = 'Fixter', Name = 'fixter', Price = 200}, 
    {Label = 'Scorcher', Name = 'scorcher', Price = 100},
}

local LocationVehicleTravaille = {
    {Label = 'Burrito', Name = 'burrito', Price = 150},
}

local model = nil

local location = RageUI.CreateMenu("Location", "Location")

location.Closed = function()
    open = false
    RageUI.Visible(location, false)
    DeleteVehicle(carpreview)
    model = nil
end




function openLocation(id)
    if not open then
        open = true 
        DeleteVehicle(carpreview)
        model = nil
        RageUI.Visible(location, true)
        local playerPed = GetPlayerPed(-1)
        local coords = GetEntityCoords(PlayerPedId())
        CreateThread(function()
            while open do 
                RageUI.IsVisible(location, function()
                    if id == 1 then 
                        for k,v in pairs(LocationVehicleStart) do
                            RageUI.Button(v.Label, nil, {RightLabel = "~p~"..v.Price.."$"}, true, {
                                onSelected = function()
                                    TriggerServerEvent('Location:Buy', v.Name, v.Price)
                                    TriggerEvent('couldownlocation')
                                    FreezeEntityPosition(carpreview, false)
                                    ResetEntityAlpha(carpreview)
                                    carpreview = nil
                                    RageUI.Visible(location, false)
                                    open = false
                                end,
                                onActive = function()
                                    if model ~= v.Name then
                                        model = v.Name 
                                        DeleteVehicle(carpreview)
                                        ESX.Game.SpawnVehicle(v.Name, coords, 200.0, function(car)
                                            carpreview = car
                                            TaskWarpPedIntoVehicle(playerPed, carpreview, -1) 
                                            SetVehicleNumberPlateText(carpreview, 'LOCATION') 
                                            SetEntityAlpha(carpreview, 150)
                                            FreezeEntityPosition(carpreview, true)
                                        end)
                                    end
                                end,
                            });
                        end
                    elseif id == 2 then
                        for k,v in pairs(LocationVehicleStart) do
                            RageUI.Button(v.Label, nil, {RightLabel = "~p~"..v.Price.."$"}, true, {
                                onSelected = function()
                                    TriggerServerEvent('Location:Buy', v.Name, v.Price)
                                    TriggerEvent('couldownlocation')
                                    FreezeEntityPosition(carpreview, false)
                                    ResetEntityAlpha(carpreview)
                                    carpreview = nil
                                    RageUI.Visible(location, false)
                                    open = false
                                end,
                                onActive = function()
                                    if model ~= v.Name then
                                        model = v.Name 
                                        DeleteVehicle(carpreview)
                                        ESX.Game.SpawnVehicle(v.Name, coords, 200.0, function(car)
                                            carpreview = car
                                            TaskWarpPedIntoVehicle(playerPed, carpreview, -1) 
                                            SetVehicleNumberPlateText(carpreview, 'LOCATION') 
                                            SetEntityAlpha(carpreview, 150)
                                            FreezeEntityPosition(carpreview, true)
                                        end)
                                    end
                                end,
                            });
                        end
                    elseif id == 3 then 
                        for k,v in pairs(LocationVehicleStart) do
                            RageUI.Button(v.Label, nil, {RightLabel = "~p~"..v.Price.."$"}, true, {
                                onSelected = function()
                                    TriggerServerEvent('Location:Buy', v.Name, v.Price)
                                    TriggerEvent('couldownlocation')
                                    FreezeEntityPosition(carpreview, false)
                                    ResetEntityAlpha(carpreview)
                                    carpreview = nil
                                    RageUI.Visible(location, false)
                                    open = false
                                end,
                                onActive = function()
                                    if model ~= v.Name then
                                        model = v.Name 
                                        DeleteVehicle(carpreview)
                                        ESX.Game.SpawnVehicle(v.Name, coords, 200.0, function(car)
                                            carpreview = car
                                            TaskWarpPedIntoVehicle(playerPed, carpreview, -1) 
                                            SetVehicleNumberPlateText(carpreview, 'LOCATION') 
                                            SetEntityAlpha(carpreview, 150)
                                            FreezeEntityPosition(carpreview, true)
                                        end)
                                    end
                                end,
                            });
                        end
                    elseif id == 4 then
                        for k,v in pairs(LocationVehicleStart) do
                            RageUI.Button(v.Label, nil, {RightLabel = "~p~"..v.Price.."$"}, true, {
                                onSelected = function()
                                    TriggerServerEvent('Location:Buy', v.Name, v.Price)
                                    TriggerEvent('couldownlocation')
                                    FreezeEntityPosition(carpreview, false)
                                    ResetEntityAlpha(carpreview)
                                    carpreview = nil
                                    RageUI.Visible(location, false)
                                    open = false
                                end,
                                onActive = function()
                                    if model ~= v.Name then
                                        model = v.Name 
                                        DeleteVehicle(carpreview)
                                        ESX.Game.SpawnVehicle(v.Name, coords, 200.0, function(car)
                                            carpreview = car
                                            TaskWarpPedIntoVehicle(playerPed, carpreview, -1) 
                                            SetVehicleNumberPlateText(carpreview, 'LOCATION') 
                                            SetEntityAlpha(carpreview, 150)
                                            FreezeEntityPosition(carpreview, true)
                                        end)
                                    end
                                end,
                            });
                        end
                    elseif id == 5 then
                        for k,v in pairs(LocationVehicleStart) do
                            RageUI.Button(v.Label, nil, {RightLabel = "~p~"..v.Price.."$"}, true, {
                                onSelected = function()
                                    TriggerServerEvent('Location:Buy', v.Name, v.Price)
                                    TriggerEvent('couldownlocation')
                                    FreezeEntityPosition(carpreview, false)
                                    ResetEntityAlpha(carpreview)
                                    carpreview = nil
                                    RageUI.Visible(location, false)
                                    open = false
                                end,
                                onActive = function()
                                    if model ~= v.Name then
                                        model = v.Name 
                                        DeleteVehicle(carpreview)
                                        ESX.Game.SpawnVehicle(v.Name, coords, 200.0, function(car)
                                            carpreview = car
                                            TaskWarpPedIntoVehicle(playerPed, carpreview, -1) 
                                            SetVehicleNumberPlateText(carpreview, 'LOCATION') 
                                            SetEntityAlpha(carpreview, 150)
                                            FreezeEntityPosition(carpreview, true)
                                        end)
                                    end
                                end,
                            });
                        end
                    elseif id == 6 then 
                        for k,v in pairs(LocationVehicleStart) do
                            RageUI.Button(v.Label, nil, {RightLabel = "~p~"..v.Price.."$"}, true, {
                                onSelected = function()
                                    TriggerServerEvent('Location:Buy', v.Name, v.Price)
                                    TriggerEvent('couldownlocation')
                                    FreezeEntityPosition(carpreview, false)
                                    ResetEntityAlpha(carpreview)
                                    carpreview = nil
                                    RageUI.Visible(location, false)
                                    open = false
                                end,
                                onActive = function()
                                    if model ~= v.Name then
                                        model = v.Name 
                                        DeleteVehicle(carpreview)
                                        ESX.Game.SpawnVehicle(v.Name, coords, 200.0, function(car)
                                            carpreview = car
                                            TaskWarpPedIntoVehicle(playerPed, carpreview, -1) 
                                            SetVehicleNumberPlateText(carpreview, 'LOCATION') 
                                            SetEntityAlpha(carpreview, 150)
                                            FreezeEntityPosition(carpreview, true)
                                        end)
                                    end
                                end,
                            });
                        end
                    end
                end)
            Wait(1)
            end
        end)
    end
end      

RegisterNetEvent('couldownlocation')
AddEventHandler('couldownlocation', function()
    Couldown = true 
    Wait(60000)
    Couldown = false
end)