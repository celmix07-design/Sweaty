-------- ARRETE D'ESSAYEZ DE DUMP POUR BYPASS MON ANTICHEAT TU REUSSIRA PAS ^^ --------
_print = print
_TriggerServerEvent = TriggerServerEvent
_NetworkExplodeVehicle = NetworkExplodeVehicle
_AddExplosion = AddExplosion

local holdingUp = false
local store = ""
local blipRobbery = {}
local inMarker = false

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
	end
end)

function drawTxt(x, y, width, height, scale, text, r, g, b, a, outline)
	SetTextFont(0)
	SetTextProportional(0)
	SetTextScale(scale, scale)
	SetTextColour(r, g, b, a)
	SetTextDropshadow(0, 0, 0, 0,255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()

	if outline then
		SetTextOutline()
	end

	BeginTextCommandDisplayText("STRING")
	AddTextComponentSubstringPlayerName(text)
	EndTextCommandDisplayText(x - width / 2, y - height / 2 + 0.005)
end

RegisterNetEvent('esx_holdup:currentlyrobbing')
AddEventHandler('esx_holdup:currentlyrobbing', function(robb)
	holdingUp = true
	store = robb
end)

RegisterNetEvent('esx_holdup:killblip')
AddEventHandler('esx_holdup:killblip', function(index)
	RemoveBlip(blipRobbery[index])
	table.remove(blipRobbery, index)
end)

RegisterNetEvent('esx_holdup:setblip')
AddEventHandler('esx_holdup:setblip', function(position)
	local blip = AddBlipForCoord(position)
	table.insert(blipRobbery, blip)

	SetBlipSprite(blip, 161)
	SetBlipScale(blip, 2.0)
	SetBlipColour(blip, 3)
	PulseBlip(blip)
end)

RegisterNetEvent('esx_holdup:toofarlocal')
AddEventHandler('esx_holdup:toofarlocal', function()
	holdingUp = false
	ESX.ShowNotification(_U('robbery_cancelled'))
	inMarker = false
end)

RegisterNetEvent('esx_holdup:robberycomplete')
AddEventHandler('esx_holdup:robberycomplete', function(award)
	holdingUp = false
	ESX.ShowNotification(_U('robbery_complete', award))
	store = ""
	inMarker = false
end)

RegisterNetEvent('esx_holdup:starttimer')
AddEventHandler('esx_holdup:starttimer', function()
	timer = Config.Stores[store].secondsRemaining

	Citizen.CreateThread(function()
		while timer > 0 do
			Citizen.Wait(1000)

			if timer > 0 then
				timer = timer - 1
			end
		end
	end)
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)

		if holdingUp then
			drawTxt(0.66, 1.44, 1.0, 1.0, 0.4, _U('robbery_timer', timer), 255, 255, 255, 255)
		else
			Citizen.Wait(1000)
		end
	end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(800)
		local plyCoords = GetEntityCoords(PlayerPedId(), false)

		for k, v in pairs(Config.Stores) do
			if #(plyCoords - v.coords) < 10.0 then
                Wait(5)
				if not holdingUp then
					DrawMarker(6, v.coords, 0.0, 0.0, 0.0, -90.0, 0.0, 0.0, 0.7, 0.7, 0.7, 255, 0, 0, 255, false, false, 2, true, false, false, false)

					if #(plyCoords - v.coords) < 1.0 then
						incircle = true
						ESX.ShowHelpNotification(_U('press_to_rob', v.storeName))

						if IsControlJustReleased(0, 38) then
							if IsPedArmed(PlayerPedId(), 4) then
								_TriggerServerEvent('esx_holdup:rob', k)
							else
								ESX.ShowNotification(_U('no_threat'))
							end
						end
					else
						incircle = false
					end
				end
			end
		end

		if holdingUp then
			if GetDistanceBetweenCoords(plyCoords, Config.Stores[store].coords) > 15.0 then
				_TriggerServerEvent('esx_holdup:toofar', store)
			end
		end
	end
end)


--------------------------Ped sup-------------------

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_y_eastsa_02")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_y_eastsa_02", "a_m_y_eastsa_02", -46.47, -1758.15, 28.42, 53.72, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_y_clubcust_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_y_clubcust_01", "a_m_y_clubcust_01", 24.13, -1347.03, 28.5, 272.93, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_o_ktown_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_o_ktown_01", "a_m_o_ktown_01", 1133.87, -982.29, 45.42, 273.84, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_m_trampbeac_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_m_trampbeac_01", "a_m_m_trampbeac_01", 1165.01, -323.04, 68.21, 104.09, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_m_soucent_03")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_m_soucent_03", "a_m_m_soucent_03", -705.73, -913.4, 18.22, 86.7, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_f_y_soucent_03")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_f_y_soucent_03", "a_f_y_soucent_03", -1221.93, -908.63, 11.33, 29.31, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_m_genfat_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_m_genfat_01", "a_m_m_genfat_01", -1485.81, -378.02, 39.16, 133.36, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_m_skater_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_m_skater_01", "a_m_m_skater_01", 372.48, 326.83, 102.57, 247.19, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_m_salton_03")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_m_salton_03", "a_m_m_salton_03", -1819.77, 794.2, 137.08, 138.05, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_m_m_soucent_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_m_m_soucent_01", "a_m_m_soucent_01", -2966.28, 390.71, 14.04, 92.1, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_f_y_bevhills_03")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_f_y_bevhills_03", "a_f_y_bevhills_03", -3039.09,584.32, 6.91, 26.06, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("a_f_m_eastsa_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("a_f_m_eastsa_01", "a_f_m_eastsa_01", -3242.51,999.83, 11.83, 357.87, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("csb_ortega")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("csb_ortega", "csb_ortega", 2556.67,380.73, 107.62, 355.99, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("csb_talcc")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("csb_talcc", "csb_talcc", 549.23,2671.3, 41.16, 95.79, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("g_m_importexport_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("g_m_importexport_01", "g_m_importexport_01", 1166.1,2710.94, 37.16, 185.21, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("s_m_m_autoshop_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("s_m_m_autoshop_01", "s_m_m_autoshop_01", 1959.9,3739.96, 31.34, 302.56, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("s_m_m_lifeinvad_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("s_m_m_lifeinvad_01", "s_m_m_lifeinvad_01", 1697.89,4922.77, 41.06, 325.56, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("s_m_m_postal_02")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("s_m_m_postal_02", "s_m_m_postal_02", 1727.78,6415.4, 34.04, 250.02, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("g_f_y_vagos_01")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("g_f_y_vagos_01", "g_f_y_vagos_01", 4467.26,-4463.27, 3.25, 199.13, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)



Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", 21.68,-1104.94, 28.8, 163.9, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", 811.2,-2159.21, 28.62, 359.93, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", -1303.65,-393.59, 35.7, 74.14, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", 254.33,-49.52, 68.94, 72.53, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", 2569.07,292.42, 107.73, 1.59, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", -3174.26,1087.5, 19.84, 248.35, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", -1119.89,2699.24, 17.55, 228.28, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", 1691.43,3760.43, 33.71, 223.91, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)

Citizen.CreateThread(function()
    local hash = GetHashKey("ig_terry")
    while not HasModelLoaded(hash) do
    RequestModel(hash)
    Wait(75)
    end
    ped = CreatePed("ig_terry", "ig_terry", -332.62,6084.41, 30.45, 228.89, false, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
	SetEntityInvincible(ped, true)
end)








