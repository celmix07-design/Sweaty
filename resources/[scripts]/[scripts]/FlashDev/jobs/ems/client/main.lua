local firstSpawn, PlayerLoaded = true, false 
isDead = false
ESX = exports["es_extended"]:getSharedObject()

AddEventHandler("onClientMapStart", function()
	exports.spawnmanager:spawnPlayer()
	Citizen.Wait(5000)
	exports.spawnmanager:setAutoSpawn(false)
end)

Citizen.CreateThread(function()
	while ESX.GetPlayerData().job == nil do
		Citizen.Wait(100)
	end

	PlayerLoaded = true
	ESX.PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
	PlayerLoaded = true
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

AddEventHandler('esx:onPlayerSpawn', function()
	isDead = false

	if firstSpawn then
		firstSpawn = false

		if ServerConfig.ems.AntiCombatLog then
			while not PlayerLoaded do
				Citizen.Wait(1000)
			end

			ESX.TriggerServerCallback('esx_ambulancejob:getDeathStatus', function(shouldDie)
			end)
		end
	end
end)

function OnPlayerDeath()
	isDead = true
	ESX.UI.Menu.CloseAll()
	RageUIEMS.CloseAll()
	Wait(100)
	exports.es_extended:AttempLogDeath()
	TriggerServerEvent('esx_ambulancejob:setDeathStatus', true)
	StartDeathTimer()
	openAmbulanceDeadMenu()

	local currentTime = string.format("%02d:%02d", GetClockHours(), GetClockMinutes())
	SetNuiFocus(true, true)
	SendNUIMessage({
		module = "deathscreen",
		show = true,
		timeRemaining = "00:00",
		deathInformations = {reason = "You have died.", time = currentTime},
		personalInformations = {name = GetPlayerName(PlayerId())},
		canRevive = false,
		respawnAccepted = false
	})
end

function StartDeathTimer()
	local canPayFine = false

	if ServerConfig.ems.EarlyRespawnFine then
		ESX.TriggerServerCallback('esx_ambulancejob:checkBalance', function(canPay)
			canPayFine = canPay
		end)
	end

	local earlySpawnTimer = ESX.Math.Round(ServerConfig.ems.EarlyRespawnTimer / 1000)
	local bleedoutTimer = ESX.Math.Round(ServerConfig.ems.BleedoutTimer / 1000)
	local currentTime = string.format("%02d:%02d", GetClockHours(), GetClockMinutes())

	Citizen.CreateThread(function()
		while isDead do
			Citizen.Wait(1000)
			bleedoutTimer = bleedoutTimer - 1
			SendNUIMessage({
				module = "deathscreen",
				show = true,
				timeRemaining = string.format("00:%02d", bleedoutTimer),
				deathInformations = {reason = "You have died.", time = currentTime},
				personalInformations = {name = GetPlayerName(PlayerId())},
				canRevive = false,
				respawnAccepted = false
			})
			if bleedoutTimer <= 0 then
				SendNUIMessage({module = "deathscreen", show = false, action = "hide"})
				SetNuiFocus(false, false)
				break
			end
		end
	end)

	Citizen.CreateThread(function()
		while earlySpawnTimer > 0 and isDead do
			Citizen.Wait(1000)
			if earlySpawnTimer > 0 then
				earlySpawnTimer = earlySpawnTimer - 1
			end
		end

		while bleedoutTimer > 0 and isDead do
			Citizen.Wait(1000)
			if bleedoutTimer > 0 then
				bleedoutTimer = bleedoutTimer - 1
			end
		end
	end)

	Citizen.CreateThread(function()
		local timeHeld = 0

		while earlySpawnTimer > 0 and isDead do
			Citizen.Wait(4)
		end

		while bleedoutTimer > 0 and isDead do
			Citizen.Wait(4)

			if not ServerConfig.ems.EarlyRespawnFine then
				if IsControlPressed(0, 38) and timeHeld > 60 then
					RemoveItemsAfterRPDeath()
					break
				end
			elseif ServerConfig.ems.EarlyRespawnFine and canPayFine then
				if IsControlPressed(0, 38) and timeHeld > 60 then
					TriggerServerEvent('esx_ambulancejob:payFine')
					RemoveItemsAfterRPDeath()
					break
				end
			end

			if IsControlPressed(0, 38) then
				timeHeld = timeHeld + 1
			else
				timeHeld = 0
			end
		end

		if bleedoutTimer < 1 and isDead then
			RemoveItemsAfterRPDeath()
		end
	end)
end

function openAmbulanceDeadMenu()
	local isDead = false

	Citizen.CreateThread(function()
		while true do
			Citizen.Wait(4)

			if IsEntityDead(PlayerPedId()) and not isDead then
				isDead = true
				Citizen.Wait(500)
				ESX.ShowAdvancedNotification("Détresse", "~g~EMS", "Appuyez sur X pour contacter un EMS", "CHAR_CALL911", 7)

			elseif not IsEntityDead(PlayerPedId()) and isDead then
				isDead = false
			end

			if IsControlJustPressed(0, 73) and isDead then
				local reasonResults = "Urgent"
				local playerName = GetPlayerName(PlayerId())
				local typereport = "Appel EMS"
				local nameResults = "Appel EMS"

				TriggerServerEvent('ems:ajoutappels', typereport, playerName, nameResults, reasonResults)
				TriggerEvent("AppelemsGetCoords")
				ESX.ShowNotification("~g~Votre position a été envoyée aux ambulanciers en service.")
			end
		end
	end)
end

RegisterNetEvent('esx_ambulancejob:useItem')
AddEventHandler('esx_ambulancejob:useItem', function(itemName)
	ESX.UI.Menu.CloseAll()

	local lib, anim = 'anim@heists@narcotics@funding@gang_idle', 'gang_chatting_idle01'
	local playerPed = PlayerPedId()

	if itemName == 'medikit' or itemName == 'bandage' then
		ESX.Streaming.RequestAnimDict(lib, function()
			TaskPlayAnim(playerPed, lib, anim, 8.0, -8.0, -1, 0, 0, false, false, false)

			Citizen.Wait(500)
			while IsEntityPlayingAnim(playerPed, lib, anim, 3) do
				Citizen.Wait(5)
				DisableAllControlActions(0)
			end

			local healType = itemName == 'medikit' and 'big' or 'small'
			TriggerEvent('esx_ambulancejob:heal', healType, true)
			ESX.ShowNotification(_U('used_' .. itemName))
		end)
	end
end)

function SendDistressSignal()
	local playerPed = PlayerPedId()
	local coords = GetEntityCoords(playerPed)

	TriggerServerEvent('esx_ambulancejob:onPlayerDistress')
end

function DrawGenericTextThisFrame()
	SetTextFont(6)
	SetTextScale(0.0, 0.5)
	SetTextColour(255, 255, 255, 255)
	SetTextDropshadow(0, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
	SetTextCentre(true)
end

function secondsToClock(seconds)
	local seconds, hours, mins, secs = tonumber(seconds), 0, 0, 0

	if seconds <= 0 then
		return 0, 0
	else
		hours = string.format('%02.f', math.floor(seconds / 3600))
		mins = string.format('%02.f', math.floor(seconds / 60 - (hours * 60)))
		secs = string.format('%02.f', math.floor(seconds - hours * 3600 - mins * 60))

		return mins, secs
	end
end

function RemoveItemsAfterRPDeath()
	TriggerServerEvent('esx_ambulancejob:setDeathStatus', false)
	Citizen.CreateThread(function()
		DoScreenFadeOut(800)
		while not IsScreenFadedOut() do
			Citizen.Wait(10)
		end

		ESX.TriggerServerCallback('esx_ambulancejob:removeItemsAfterRPDeath', function()
			local formattedCoords = {
				x = ServerConfig.ems.RespawnPoint.coords.x,
				y = ServerConfig.ems.RespawnPoint.coords.y,
				z = ServerConfig.ems.RespawnPoint.coords.z
			}

			ESX.SetPlayerData('loadout', {})
			RespawnPed(PlayerPedId(), formattedCoords, ServerConfig.ems.RespawnPoint.heading)
			SetTimecycleModifier('')
			DoScreenFadeIn(800)
			RageUIEMS.GoBack()
			RageUIEMS.CloseAll()
			menuambulancejoblol = false
		end)
	end)
end

function RespawnPed(ped, coords, heading)
	SetEntityCoordsNoOffset(ped, coords.x, coords.y, coords.z, false, false, false, true)
	NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, heading, true, false)
	SetPlayerInvincible(ped, false)
	ClearPedBloodDamage(ped)

	TriggerServerEvent('esx:onPlayerSpawn')
	TriggerEvent('esx:onPlayerSpawn')
	TriggerEvent('playerSpawned')
	RenderScriptCams(0, 0, 0, 0, 0)
end

AddEventHandler('esx:onPlayerDeath', function(data)
	OnPlayerDeath()
end)

RegisterNetEvent('esx_ambulancejob:revive')
AddEventHandler('esx_ambulancejob:revive', function()
	isRevived = true
	local playerPed = PlayerPedId()
	local coords = GetEntityCoords(playerPed)

	-- ✅ PROTECTION contre erreur ligne 283
	if ESX.Scaleform and ESX.Scaleform.ShowFreemodeMessage then
		ESX.Scaleform.ShowFreemodeMessage("", nil, 0)
	end

	TriggerServerEvent('esx_ambulance:setDeathStatus', false)

	Citizen.CreateThread(function()
		DoScreenFadeOut(800)
		while not IsScreenFadedOut() do
			Citizen.Wait(50)
		end

		local formattedCoords = {
			x = ESX.Math.Round(coords.x, 1),
			y = ESX.Math.Round(coords.y, 1),
			z = ESX.Math.Round(coords.z, 1)
		}

		ESX.SetPlayerData('lastPosition', formattedCoords)
		TriggerServerEvent('esx:updateLastPosition', formattedCoords)
		RespawnPed(playerPed, formattedCoords, 0.0)
		SetTimecycleModifier('')
		DoScreenFadeIn(800)

		menuambulancejoblol = false
	end)
end)

RegisterNetEvent('esx_ambulance:revive2')
AddEventHandler('esx_ambulance:revive2', function()
	local playerPed = PlayerPedId()
	local coords = GetEntityCoords(playerPed)

	TriggerServerEvent('esx_ambulance:setDeathStatus', false)

	Citizen.CreateThread(function()
		DoScreenFadeOut(800)
		while not IsScreenFadedOut() do
			Citizen.Wait(50)
		end

		local formattedCoords = {
			x = ESX.Math.Round(coords.x, 1),
			y = ESX.Math.Round(coords.y, 1),
			z = ESX.Math.Round(coords.z, 1)
		}

		ESX.SetPlayerData('lastPosition', formattedCoords)
		TriggerServerEvent('esx:updateLastPosition', formattedCoords)
		RespawnPed(playerPed, formattedCoords, 0.0)
		SetTimecycleModifier('')
		DoScreenFadeIn(800)
		RageUIEMS.GoBack()
		RageUIEMS.CloseAll()
		menuambulancejoblol = false
	end)
end)

RegisterNUICallback('deathscreen-hide', function(data, cb)
	SetNuiFocus(false, false)
	cb('ok')
end)
