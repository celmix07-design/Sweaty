--Fonctions des accesoires 
function setAccess(value, plyPed)
    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
        TriggerEvent('skinchanger:getSkin', function(skina)
            if value == 'mask' then
                if skin.mask_1 ~= skina.mask_1 then
                    TriggerEvent('skinchanger:loadClothes', skina, { ['mask_1'] = skin.mask_1, ['mask_2'] = skin.mask_2 })
                else
                    TriggerEvent('skinchanger:loadClothes', skina, { ['mask_1'] = 0, ['mask_2'] = 0 })
                end
            elseif value == 'chain' then
                if skin.chain_1 ~= skina.chain_1 then
                    TriggerEvent('skinchanger:loadClothes', skina, { ['chain_1'] = skin.chain_1, ['chain_2'] = skin.chain_2 })
                else
                    TriggerEvent('skinchanger:loadClothes', skina, { ['chain_1'] = 0, ['chain_2'] = 0 })
                end
            elseif value == 'helmet' then
                if skin.helmet_1 ~= skina.helmet_1 then
                    TriggerEvent('skinchanger:loadClothes', skina, { ['helmet_1'] = skin.helmet_1, ['helmet_2'] = skin.helmet_2 })
                else
                    TriggerEvent('skinchanger:loadClothes', skina, { ['helmet_1'] = -1, ['helmet_2'] = 0 })
                end
            elseif value == 'glasses' then
                if skin.glasses_1 ~= skina.glasses_1 then
                    TriggerEvent('skinchanger:loadClothes', skina, { ['glasses_1'] = skin.glasses_1, ['glasses_2'] = skin.glasses_2 })
                else
                    if skin.sex == 0 then
                        TriggerEvent('skinchanger:loadClothes', skina, { ['glasses_1'] = 0, ['glasses_2'] = 0 })
                    else
                        TriggerEvent('skinchanger:loadClothes', skina, { ['glasses_1'] = 5, ['glasses_2'] = 0 })
                    end
                end
            elseif value == 'ears' then
                if skin.ears_1 ~= skina.ears_1 then
                    TriggerEvent('skinchanger:loadClothes', skina, { ['ears_1'] = skin.ears_1, ['ears_2'] = skin.ears_2 })
                else
                    TriggerEvent('skinchanger:loadClothes', skina, { ['ears_1'] = -1, ['ears_2'] = 0 })
                end

            elseif value == 'watches' then
                if skin.watches_1 ~= skina.watches_1 then
                    TriggerEvent('skinchanger:loadClothes', skina, { ['watches_1'] = skin.watches_1, ['watches_2'] = skin.watches_2 })
                else
                    TriggerEvent('skinchanger:loadClothes', skina, { ['watches_1'] = -1, ['watches_2'] = 0 })
                end

            elseif value == 'bracelets' then
                if skin.bracelets_1 ~= skina.bracelets_1 then
                    TriggerEvent('skinchanger:loadClothes', skina, { ['bracelets_1'] = skin.bracelets_1, ['bracelets_2'] = skin.bracelets_2 })
                else
                    TriggerEvent('skinchanger:loadClothes', skina, { ['bracelets_1'] = -1, ['bracelets_2'] = 0 })
                end
            end
        end)
    end)
end

function GetCurrentWeight()
	local currentWeight = 0
	for i = 1, #ESX.PlayerData.inventory, 1 do
		if ESX.PlayerData.inventory[i].count > 0 then
			currentWeight = currentWeight + (ESX.PlayerData.inventory[i].weight * ESX.PlayerData.inventory[i].count)
		end
	end
	return currentWeight
end

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setJob2')
AddEventHandler('esx:setJob2', function(job2)
	ESX.PlayerData.job2 = job2
end)

RegisterNetEvent('esx_addonaccount:setMoney')
AddEventHandler('esx_addonaccount:setMoney', function(society, money)
	if ESX.PlayerData.job ~= nil and ESX.PlayerData.job.grade_name == 'boss' and 'society_' .. ESX.PlayerData.job.name == society then
		societymoney = ESX.Math.GroupDigits(money)
	end
    if ESX.PlayerData.job2 ~= nil and ESX.PlayerData.job2.grade_name == 'boss' and 'society_' .. ESX.PlayerData.job2.name == society then
		societymoney2 = ESX.Math.GroupDigits(money)
    end
end)

--Check Quantity 
function CheckQuantity(number)
    number = tonumber(number)

    if type(number) == "number" then
        number = ESX.Math.Round(number)

        if number > 0 then
            return true, number
        end
    end

    return false, number
end

--Player Marker
function PlayerMakrer(player)
    local ped = GetPlayerPed(player)
    local pos = GetEntityCoords(ped)
    DrawMarker(2, pos.x, pos.y, pos.z+1.0, 0.0, 0.0, 0.0, 179.0, 0.0, 0.0, 0.25, 0.25, 0.25, 81, 203, 231, 200, 0, 1, 2, 1, nil, nil, 0)
end

local noir = false
RegisterCommand('noir', function()
    noir = not noir
    if noir then 
        DisplayRadar(false) 
        TriggerEvent("tempui:toggleUi", true)
        TriggerEvent('hideSoifEtFaimFDP', false)
    end
    while noir do
        if not HasStreamedTextureDictLoaded('revolutionbag') then
            RequestStreamedTextureDict('revolutionbag')
            while not HasStreamedTextureDictLoaded('revolutionbag') do
                Citizen.Wait(50)
            end
        end

        DrawSprite('revolutionbag', 'cinema', 0.5, 0.5, 1.0, 1.0, 0.0, 255, 255, 255, 255)
        Citizen.Wait(5)
    end
    DisplayRadar(true)
    TriggerEvent('hideSoifEtFaimFDP', true)
    TriggerEvent("tempui:toggleUi", false)
    SetStreamedTextureDictAsNoLongerNeeded('revolutionbag')
end)

local handsup = false
local dict = "missminuteman_1ig_2"


Keys.Register('Y', 'Y', 'Lever les mains', function()
    if not handsup then
        TaskPlayAnim(PlayerPedId(), dict, "handsup_enter", 8.0, 8.0, -1, 50, 0, false, false, false)
        handsup = true
    else
        handsup = false
        ClearPedTasks(PlayerPedId())
    end
end)

Citizen.CreateThread(function()
	RequestAnimDict(dict)
	while not HasAnimDictLoaded(dict) do
		Wait(100)
	end
end)

function RequestAndWaitSet(setName)
	if setName and not HasAnimSetLoaded(setName) then
		RequestAnimSet(setName)

		local startTime = GetGameTimer()
		while not HasAnimSetLoaded(setName) and startTime + 3000 > GetGameTimer() do Wait(100) end
	end
end

Crouch = false

Keys.Register('LMENU', 'LMENU', 'S\'accroupir', function()
    if Crouch then
        ClearPedTasks(PlayerPedId())
        RemoveAnimSet("move_ped_crouched")
        ResetPedMovementClipset(PlayerPedId(), 1.0)
        Wait(1000)
        TriggerEvent("Animations:loadsave",true, true)
    else
        RequestAndWaitSet("move_ped_crouched")
        SetPedMovementClipset(PlayerPedId(), "move_ped_crouched", 1.0)
    end
    Crouch = not Crouch
end)

personal = {
    pedId = function()
        return PlayerPedId()
    end,

    headingped = function()
        return GetEntityHeading(personal.pedId())
    end
}

Sotek = {
	pointing = false,
	handsUp = false,
	crouched = false
}

function startPointing(plyPed)	
    ESX.Streaming.RequestAnimDict('anim@mp_point', function()
        SetPedConfigFlag(plyPed, 36, 1)
        TaskMoveNetworkByName(plyPed, 'task_mp_pointing', 0.5, 0, 'anim@mp_point', 24)
        RemoveAnimDict('anim@mp_point')
    end)
end
    
function stopPointing()
    local plyPed = personal.pedId()
    RequestTaskMoveNetworkStateTransition(plyPed, 'Stop')
    
    if not IsPedInjured(plyPed) then
        ClearPedSecondaryTask(plyPed)
    end
    
    SetPedConfigFlag(plyPed, 36, 0)
    ClearPedSecondaryTask(plyPed)
    pointing = false
end
    
function crouchandpointing(default)
    Citizen.CreateThread(function()
        while default do
                
            Wait(100)
            if Sotek.crouched or Sotek.handsUp or Sotek.pointing then
                if not IsPedOnFoot(PlayerPedId()) then
                    ResetPedMovementClipset(plyPed, 0)
                    stopPointing()
                    Sotek.crouched, Sotek.handsUp, Sotek.pointing = false, false, false
                elseif Sotek.pointing then
                    local ped = PlayerPedId()
                    local camPitch = GetGameplayCamRelativePitch()
        
                    if camPitch < -70.0 then
                        camPitch = -70.0
                    elseif camPitch > 42.0 then
                        camPitch = 42.0
                    end
        
                    camPitch = (camPitch + 70.0) / 112.0
        
                    local camHeading = GetGameplayCamRelativeHeading()
                    local cosCamHeading = Cos(camHeading)
                    local sinCamHeading = Sin(camHeading)
        
                    if camHeading < -180.0 then
                        camHeading = -180.0
                    elseif camHeading > 180.0 then
                        camHeading = 180.0
                    end
        
                    camHeading = (camHeading + 180.0) / 360.0
                    local coords = GetOffsetFromEntityInWorldCoords(ped, (cosCamHeading * -0.2) - (sinCamHeading * (0.4 * camHeading + 0.3)), (sinCamHeading * -0.2) + (cosCamHeading * (0.4 * camHeading + 0.3)), 0.6)
                    local rayHandle, blocked = GetShapeTestResult(StartShapeTestCapsule(coords.x, coords.y, coords.z - 0.2, coords.x, coords.y, coords.z + 0.2, 0.4, 95, ped, 7))
        
                    SetTaskMoveNetworkSignalFloat(ped, 'Pitch', camPitch)
                    SetTaskMoveNetworkSignalFloat(ped, 'Heading', (camHeading * -1.0) + 1.0)
                    SetTaskMoveNetworkSignalBool(ped, 'isBlocked', blocked)
                    SetTaskMoveNetworkSignalBool(ped, 'isFirstPerson', N_0xee778f8c7e1142e2(N_0x19cafa3c87f7c2ff()) == 4)
                end
            end
        end
    end)
end

Keys.Register('B', 'B', 'Pointer du doigt', function()
	local plyPed = personal.pedId()

    if not PlayerIsDead then
        if (DoesEntityExist(plyPed)) and (not IsEntityDead(plyPed)) and (IsPedOnFoot(plyPed)) then
            if Sotek.handsUp then
                Sotek.handsUp = false
            end

            Sotek.pointing = not Sotek.pointing

            if Sotek.pointing then
                startPointing(plyPed)
                crouchandpointing(true)
            else
                stopPointing(plyPed)
                crouchandpointing(false)
            end
        end
    end
end)