RegisterNetEvent("carui:SendNUIMessage")
AddEventHandler("carui:SendNUIMessage", function(data)
	if data then
		SendNUIMessage(data)
	end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(50)
		local playerPed = PlayerPedId()
		if playerPed and IsPedInAnyVehicle(playerPed) and not IsPauseMenuActive() then
			local vehicle = GetVehiclePedIsIn(playerPed, false)
			carSpeed = math.ceil(GetEntitySpeed(vehicle) * 3.6)
			fuel = GetVehicleFuelLevel(vehicle)
			TriggerEvent("carui:SendNUIMessage", {
				ShowHud = true,
				CurrentCarKmh = carSpeed,
				CurrentCarFuel = fuel
			})
		else
			TriggerEvent("carui:SendNUIMessage", {
				HideHud = true
			})
            Wait(1000)
		end
	end
end)