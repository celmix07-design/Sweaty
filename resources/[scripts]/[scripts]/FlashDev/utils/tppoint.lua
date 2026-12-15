
Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
	
	end
end)

local TeleportPoint = {
	Bank = {
		positionFrom = vector3(-468.03, 6206.61, 29.55),
		positionTo = vector3(178.93, -1000.54, -99.0)
	}
}

Drawing = setmetatable({}, Drawing)
Drawing.__index = Drawing

function Drawing.draw3DText(coords, text, fontId, scaleX, scaleY, r, g, b, a)
	local camCoords = GetGameplayCamCoords()
	local distance = GetDistanceBetweenCoords(camCoords, coords, 1)

	local scale = (1 / distance) * 10
	local fov = (1 / GetGameplayCamFov()) * 100
	local scale = scale * fov

	SetTextScale(scaleX * scale, scaleY * scale)
	SetTextFont(fontId)
	SetTextProportional(1)
	SetTextColour(r, g, b, a)
	SetTextDropshadow(0, 0, 0, 0, 255)
	SetTextEdge(2, 0, 0, 0, 150)
	SetTextDropShadow()
	SetTextOutline()
	BeginTextCommandDisplayText("STRING")
	SetTextCentre(1)
	AddTextComponentSubstringPlayerName(text)
	SetDrawOrigin(coords.x, coords.y, coords.z + 2, 0)
	EndTextCommandDisplayText(0.0, 0.0)
	ClearDrawOrigin()
end

function Drawing.drawMissionText(text, showtime)
	ClearPrints()
	BeginTextCommandPrint("STRING")
	AddTextComponentSubstringPlayerName(text)
	EndTextCommandPrint(showtime, 1)
end

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1000)
		local coords = GetEntityCoords(PlayerPedId(), false)

		for k, v in pairs(TeleportPoint) do
			if GetDistanceBetweenCoords(coords, v.positionFrom) < 10.0 then
				Citizen.Wait(5)

				DrawMarker(21, v.positionFrom, vector3(0.0, 0.0, 0.0), vector3(0.0, 180.0, 0.0), vector3(0.5, 0.5, 0.5), 255, 255, 255, 100, true, false, 2, false)
				
				if GetDistanceBetweenCoords(coords, v.positionFrom) < 1.5 then
					--ESX.ShowHelpNotification("Appuyez sur ~INPUT_PICKUP~")

					TriggerEvent("flashdevSafe:showInteraction", "E", "INTERACTION")


					if IsControlJustPressed(0, 38) then
						DoScreenFadeOut(400)
						Citizen.Wait(400)
						SetEntityCoords(PlayerPedId(), v.positionTo)
						Citizen.Wait(600)
						DoScreenFadeIn(600)
					end
				end
			end

			if GetDistanceBetweenCoords(coords, v.positionTo) < 10.0 then
				Citizen.Wait(5)


				DrawMarker(21, v.positionTo, vector3(0.0, 0.0, 0.0), vector3(0.0, 180.0, 0.0), vector3(0.5, 0.5, 0.5), 255, 255, 255, 100, true, false, 2, false)
				
				if GetDistanceBetweenCoords(coords, v.positionTo) < 1.5 then
					--ESX.ShowHelpNotification("Appuyez sur ~INPUT_PICKUP~")

					TriggerEvent("flashdevSafe:showInteraction", "E", "INTERACTION")


					if IsControlJustPressed(0, 38) then
						DoScreenFadeOut(400)
						Citizen.Wait(400)
						SetEntityCoords(PlayerPedId(), v.positionFrom)
						Citizen.Wait(600)
						DoScreenFadeIn(600)
					end
				end
			end
		end
	end
end)