flashdev = {}
flashdev.Game = {}

local uidReceived = nil 
local allPlayers = {} 

RegisterNetEvent('receiveflashdevAdminUID')
AddEventHandler('receiveflashdevAdminUID', function(uid)
    uidReceived = uid
end)


RegisterNetEvent('receiveAllPlayers')
AddEventHandler('receiveAllPlayers', function(players)
    allPlayers = players
end)

local ID = GetPlayerServerId(PlayerId())
TriggerServerEvent('getflashdevAdminUIDfromID', ID)




Citizen.CreateThread(function()
local name = GetPlayerName(PlayerId())
local id = GetPlayerServerId(PlayerId())

-- Attente de la réception de l'UUID
while uidReceived == nil do
	Citizen.Wait(100) -- Attendre jusqu'à ce que l'UUID soit reçu
end

local text = "~w~" .. (uidReceived or "Aucun UID reçu") 
.. " | ~w~" .. #GetActivePlayers() 
.. "~w~/~w~" .. GetConvarInt('sv_maxclients', 64) 
.. " - " .. ServerConfig.color .. ServerConfig.serverName .. " ~w~| ~w~" .. ServerConfig.discordInviteLink


AddTextEntry('FE_THDR_GTAO', text)

    AddTextEntry('PM_PANE_LEAVE', ServerConfig.textEntries.PM_PANE_LEAVE())
    AddTextEntry('PM_PANE_QUIT', ServerConfig.textEntries.PM_PANE_QUIT())
    AddTextEntry('PM_SCR_MAP', ServerConfig.textEntries.PM_SCR_MAP())
    AddTextEntry('PM_SCR_GAM', ServerConfig.textEntries.PM_SCR_GAM())
    AddTextEntry('PM_SCR_INF', ServerConfig.textEntries.PM_SCR_INF())
    AddTextEntry('PM_PANE_CFX',ServerConfig.textEntries.PM_PANE_CFX()) 
    AddTextEntry('PM_SCR_SET', ServerConfig.textEntries.PM_SCR_SET())
    AddTextEntry('PM_SCR_STA', ServerConfig.textEntries.PM_SCR_STA())
    AddTextEntry('PM_SCR_RPL', ServerConfig.textEntries.PM_SCR_RPL())
    AddTextEntry('PM_SCR_GAL', ServerConfig.textEntries.PM_SCR_GAL())
end)


RegisterCommand("tp", function(source, args, rawCommand)
    local x, y, z = tonumber(args[1]), tonumber(args[2]), tonumber(args[3])

    if x and y and z then
        TeleportPlayer(vector3(x, y, z))
        TriggerEvent("chatMessage", "SYSTEM", {255, 0, 0}, "Téléportation effectuée.") -- EN ? Translation : Teleportation completed
    else
        TriggerEvent("chatMessage", "SYSTEM", {255, 0, 0}, "Utilisation : /tp x y z") -- EN ? Translation : Use
    end
end, false)

function TeleportPlayer(coords)
    local player = GetPlayerPed(-1)

    if IsPedInAnyVehicle(player, false) then
        TaskLeaveVehicle(player, GetVehiclePedIsIn(player, false), 0)
    end

    SetEntityCoordsNoOffset(player, coords.x, coords.y, coords.z, true, true, true)
end



Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
	local ped = PlayerPedId()
        if IsPedArmed(ped, 6) then
	   DisableControlAction(1, 140, true)
       	   DisableControlAction(1, 141, true)
           DisableControlAction(1, 142, true)
		else
	Wait(1000)
	end
    end
end)

RegisterNetEvent('useArmor')
AddEventHandler('useArmor', function()
    local playerPed = PlayerPedId()
    if GetPedArmour(playerPed) >= 100 then
        ESX.ShowNotification('~r~Vous avez déjà 100% de kevlar !')
    else
        TriggerServerEvent('removeArmorItem') -- Supprime l'item du joueur côté serveur
        SetPedArmour(playerPed, 100)          -- Ajoute l'armure
        ESX.ShowNotification('~g~Vous avez utilisé un kevlar.')
    end
end)

local function EnumerateEntities(initFunc, moveFunc, disposeFunc)
	return coroutine.wrap(function()
		local iter, id = initFunc()
		if not id or id == 0 then
			disposeFunc(iter)
			return
		end

		local enum = {handle = iter, destructor = disposeFunc}
		setmetatable(enum, entityEnumerator)

		local next = true
		repeat
		coroutine.yield(id)
		next, id = moveFunc(iter)
		until not next

		enum.destructor, enum.handle = nil, nil
		disposeFunc(iter)
	end)
end

function flashdev.Game.EnumerateVehicles()
	return EnumerateEntities(FindFirstVehicle, FindNextVehicle, EndFindVehicle)
end


RegisterNetEvent('spawnCar')
AddEventHandler('spawnCar', function(carModel)
    -- Convertit le modèle de voiture en hash
    local modelHash = GetHashKey(carModel)

    -- Charge le modèle de voiture
    if IsModelInCdimage(modelHash) and IsModelAVehicle(modelHash) then
        RequestModel(modelHash)
        while not HasModelLoaded(modelHash) do
            Wait(500)
        end

        -- Obtenez les coordonnées du joueur
        local playerPed = PlayerPedId()
        local pos = GetEntityCoords(playerPed)

        -- Créez le véhicule
        local vehicle = CreateVehicle(modelHash, pos.x, pos.y, pos.z, GetEntityHeading(playerPed), true, false)

        -- Placez le joueur dans le véhicule
        TaskWarpPedIntoVehicle(playerPed, vehicle, -1)

        -- Libérez le modèle
        SetModelAsNoLongerNeeded(modelHash)

        print('Le véhicule ' .. carModel .. ' a été spawné pour le joueur.')
    else
        print('Le modèle ' .. carModel .. ' est invalide.')
    end
end)

RegisterNetEvent('deleteVehicle')
AddEventHandler('deleteVehicle', function()
    -- Obtenez le joueur et le véhicule dans lequel il se trouve
    local playerPed = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(playerPed, false)

    -- Vérifiez si le joueur est dans un véhicule
    if vehicle and vehicle ~= 0 then
        -- Supprimez le véhicule
        DeleteEntity(vehicle)
    else
		
    end
end)
RegisterNetEvent('healPlayer')
AddEventHandler('healPlayer', function()
    -- Soigne le joueur local
    local playerPed = PlayerPedId()
    SetEntityHealth(playerPed, GetEntityMaxHealth(playerPed))
end)

Citizen.CreateThread(function()
    local r = ServerConfig.rgbColor.r
    local g = ServerConfig.rgbColor.g
    local b = ServerConfig.rgbColor.b
    local a = 255 -- Opacité (alpha), vous pouvez le modifier si nécessaire

    ReplaceHudColourWithRgba(
        116, -- old Color
        r,   -- R
        g,   -- G
        b,   -- B
        a    -- A
    )
end)


  local carry = {
	InProgress = false,
	targetSrc = -1,
	type = "",
	personCarrying = {
		animDict = "missfinale_c2mcs_1",
		anim = "fin_c2_mcs_1_camman",
		flag = 49,
	},
	personCarried = {
		animDict = "nm",
		anim = "firemans_carry",
		attachX = 0.27,
		attachY = 0.15,
		attachZ = 0.63,
		flag = 33,
	}
}

Citizen.CreateThread(function()
	while true do
		if carry.InProgress then
			if carry.type == "beingcarried" then
				if not IsEntityPlayingAnim(PlayerPedId(), carry.personCarried.animDict, carry.personCarried.anim, 3) then
					TaskPlayAnim(PlayerPedId(), carry.personCarried.animDict, carry.personCarried.anim, 8.0, -8.0, 100000, carry.personCarried.flag, 0, false, false, false)
				end
			elseif carry.type == "carrying" then
				if not IsEntityPlayingAnim(PlayerPedId(), carry.personCarrying.animDict, carry.personCarrying.anim, 3) then
					TaskPlayAnim(PlayerPedId(), carry.personCarrying.animDict, carry.personCarrying.anim, 8.0, -8.0, 100000, carry.personCarrying.flag, 0, false, false, false)
				end
			end
		else 
        
        
        Wait(600)
        end
		Wait(1)
	end
end)

  local function GetClosestPlayer(radius)
    local players = GetActivePlayers()
    local closestDistance = -1
    local closestPlayer = -1
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    for _,playerId in ipairs(players) do
        local targetPed = GetPlayerPed(playerId)
        if targetPed ~= playerPed then
            local targetCoords = GetEntityCoords(targetPed)
            local distance = #(targetCoords-playerCoords)
            if closestDistance == -1 or closestDistance > distance then
                closestPlayer = playerId
                closestDistance = distance
            end
        end
    end
	if closestDistance ~= -1 and closestDistance <= radius then
		return closestPlayer
	else
		return nil
	end
end
local function ensureAnimDict(animDict)
    if not HasAnimDictLoaded(animDict) then
        RequestAnimDict(animDict)
        while not HasAnimDictLoaded(animDict) do
            Wait(100)
        end        
    end
    return animDict
end

  RegisterCommand("porter",function(source, args)

	if GetVIP() then
	if not carry.InProgress then


		local closestPlayer = GetClosestPlayer(3)
		if closestPlayer then
			local targetSrc = GetPlayerServerId(closestPlayer)
			if targetSrc ~= -1 then
				carry.InProgress = true
				carry.targetSrc = targetSrc
				TriggerServerEvent("CarryPeople:sync",targetSrc)
				ensureAnimDict(carry.personCarrying.animDict)
				carry.type = "carrying"
			else
				ESX.ShowNotification("~r~Personne à proximité à porter !")
			end
		else
			ESX.ShowNotification("~r~Personne à proximité à porter !")
		end
	else
		carry.InProgress = false
		ClearPedSecondaryTask(PlayerPedId())
		DetachEntity(PlayerPedId(), true, false)
		TriggerServerEvent("CarryPeople:stop",carry.targetSrc)
		carry.targetSrc = 0
	end

else
	ESX.ShowNotification('Vous n\'êtes pas vip...')
end

end,false)

RegisterNetEvent("CarryPeople:syncTarget")
AddEventHandler("CarryPeople:syncTarget", function(targetSrc)
	local targetPed = GetPlayerPed(GetPlayerFromServerId(targetSrc))
	carry.InProgress = true
	ensureAnimDict(carry.personCarried.animDict)
	AttachEntityToEntity(PlayerPedId(), targetPed, 0, carry.personCarried.attachX, carry.personCarried.attachY, carry.personCarried.attachZ, 0.5, 0.5, 180, false, false, false, false, 2, false)
	carry.type = "beingcarried"
end)

RegisterNetEvent("CarryPeople:cl_stop")
AddEventHandler("CarryPeople:cl_stop", function()
	carry.InProgress = false
	ClearPedSecondaryTask(PlayerPedId())
	DetachEntity(PlayerPedId(), true, false)
end)

function SetWeaponDrops()
	local handle, ped = FindFirstPed()
	local finished = false

	repeat
		if not IsEntityDead(ped) then
			SetPedDropsWeaponsWhenDead(ped, false)
		end
		finished, ped = FindNextPed(handle)
	until not finished

	EndFindPed(handle)
end

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1000)
		SetWeaponDrops()
	end
end)
