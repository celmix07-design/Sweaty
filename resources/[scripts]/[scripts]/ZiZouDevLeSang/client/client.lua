ESX = nil
CreateThread(function()
    while ESX == nil do
        TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)
        Wait(0)
    end
end)
RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setJob2')
AddEventHandler('esx:setJob2', function(job)
    ESX.PlayerData.job2 = job
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
end)

local robbing = false
local peds = {}

RegisterNetEvent('Bcore:addnotiflspdbracosuperette')
AddEventHandler('Bcore:addnotiflspdbracosuperette', function(store)
    local blip = nil
    if ESX.PlayerData.job.name == "police" then
        RageUI.Popup({message = "~r~Un Braquage de supérette est en cours...~s~"})
        if not DoesBlipExist(blip) then
            blip = AddBlipForCoord(Config.Shops[store].coords.x, Config.Shops[store].coords.y, Config.Shops[store].coords.z)
            SetBlipSprite(blip, 161)
            SetBlipScale(blip, 2.0)
            SetBlipColour(blip, 1)

            PulseBlip(blip)
            Wait(120000) ---2minutes
            RemoveBlip(blip)
        end
    end
end)

RegisterNetEvent('Bcore:BracoSuperetteTalk')
AddEventHandler('Bcore:BracoSuperetteTalk', function(store, text, time)
    robbing = false
    local endTime = GetGameTimer() + 1000 * time
    while endTime >= GetGameTimer() do
        local x = GetEntityCoords(peds[store])
        DrawText3D(vector3(x.x, x.y, x.z + 1.0), text)
        Wait(0)
    end
end)

RegisterNetEvent('Bcore:BracoSuperetteStartClient')
AddEventHandler('Bcore:BracoSuperetteStartClient', function(i)
    loadDict('oddjobs@shop_robbery@rob_till')
    LoadActionBraco = true
    CreateThread(function()
        while LoadActionBraco do
            local posplayer = GetEntityCoords(PlayerPedId())
            local distancemarker = GetDistanceBetweenCoords(posplayer, Config.Shops[i].posmarker, true)
            if distancemarker > 7.0 then
                robbing = false
                LoadActionBraco = false
                RageUI.Popup({message = "~r~Braquage annulé, vous êtes partie trop loin.~s~"})
                TriggerServerEvent("Bcore:AnnuleBracoSuperette", i)
            end
                if distancemarker <= 5.0 then
                    DrawMarker(22, Config.Shops[i].posmarker.x, Config.Shops[i].posmarker.y, Config.Shops[i].posmarker.z, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.45, 0.45, 0.45, 0, 255, 0, 255, 5555, false, true, 2, false, false, false, false)
                    if distancemarker <= 1.0 then 
                        RageUI.Text({message = "Utilise E pour voler la caisse", time_display = 100,})
                        if IsControlJustPressed(1, 51) then
                            if not IsPedArmed(PlayerPedId(), 5) then
                                SetEntityHeading(PlayerPedId(), Config.Shops[i].heading)
                                TaskPlayAnim(PlayerPedId(), "oddjobs@shop_robbery@rob_till", "loop", 8.0, -8.0, -1, 1, 0, false, false, false)
                                Wait(10000)
                                TriggerServerEvent("Bcore:FinishBracoSuperette", i)
                                ClearPedTasks(PlayerPedId())
                                LoadActionBraco = false
                                robbing = false
                            else
                                RageUI.Popup({message = "Vous devez ranger votre arme"})
                            end
                        end
                    end
                end
            Wait(0)
        end
    end)
end)

RegisterNetEvent('Bcore:BracoSuperetteResetStore')
AddEventHandler('Bcore:BracoSuperetteResetStore', function(i)
    if DoesEntityExist(peds[i]) then
        DeletePed(peds[i])
    end
    Wait(250)
    peds[i] = _CreatePed(Config.Shopkeeper, Config.Shops[i].coords, Config.Shops[i].heading)
    local brokenCashRegister = GetClosestObjectOfType(GetEntityCoords(peds[i]), 5.0, GetHashKey('prop_till_01_dam'))
    if DoesEntityExist(brokenCashRegister) then
        CreateModelSwap(GetEntityCoords(brokenCashRegister), 0.5, GetHashKey('prop_till_01_dam'), GetHashKey('prop_till_01'), false)
    end
end)

function _CreatePed(hash, coords, heading)
    RequestModel(hash)
    while not HasModelLoaded(hash) do
        Wait(5)
    end

    local ped = CreatePed(4, hash, coords, false, false)
    SetEntityHeading(ped, heading)
    SetEntityAsMissionEntity(ped, true, true)
    SetPedHearingRange(ped, 0.0)
    SetPedSeeingRange(ped, 0.0)
    SetPedAlertness(ped, 0.0)
    SetPedFleeAttributes(ped, 0, 0)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetPedCombatAttributes(ped, 46, true)
    SetPedFleeAttributes(ped, 0, 0)
    return ped
end

Citizen.CreateThread(function()
    while true do
        for i = 1, #peds do
            if IsPedDeadOrDying(peds[i]) then
                TriggerServerEvent("Bcore:ReloadPedFromBracoSuperette", i)
            end
        end
        Wait(600000)  -- 10 minutes
    end
end)

CreateThread(function()
    for i = 1, #Config.Shops do 
        peds[i] = _CreatePed(Config.Shopkeeper, Config.Shops[i].coords, Config.Shops[i].heading)

        local brokenCashRegister = GetClosestObjectOfType(GetEntityCoords(peds[i]), 5.0, GetHashKey('prop_till_01_dam'))
        if DoesEntityExist(brokenCashRegister) then
            CreateModelSwap(GetEntityCoords(brokenCashRegister), 0.5, GetHashKey('prop_till_01_dam'), GetHashKey('prop_till_01'), false)
        end
    end

    while true do
        interval = 1500
        local me = PlayerPedId()
        local posplayer = GetEntityCoords(PlayerPedId())
            for i = 1, #peds do
                local distance = GetDistanceBetweenCoords(posplayer, GetEntityCoords(peds[i]), true)
                if distance <= 5.0 then
                    interval = 5
                    if IsPedArmed(me, 7) then
                        if IsPlayerFreeAiming(PlayerId()) then
                            if distance <= 2.0 then
                                if HasEntityClearLosToEntityInFront(me, peds[i], 19) and not IsPedDeadOrDying(peds[i]) then
                                    if not robbing then
                                        local canRob = nil
                                        ESX.TriggerServerCallback('Bcore:requiredinfoBracoSuperette', function(cb)
                                            canRob = cb
                                        end, i)
                                        while canRob == nil do
                                            Wait(0)
                                        end
                                        if canRob == true then
                                            robbing = true
                                            Citizen.CreateThread(function()
                                                while robbing do Wait(0) if IsPedDeadOrDying(peds[i]) then robbing = false end end
                                            end)
                                            loadDict('missheist_agency2ahands_up')
                                            TaskPlayAnim(peds[i], "missheist_agency2ahands_up", "handsup_anxious", 8.0, -8.0, -1, 1, 0, false, false, false)
                                            local scared = 0
                                            while scared < 100 and not IsPedDeadOrDying(peds[i]) and GetDistanceBetweenCoords(GetEntityCoords(me), GetEntityCoords(peds[i]), true) <= 7.5 do
                                                local sleep = 50  --100  ----time avant handsup
                                                SetEntityAnimSpeed(peds[i], "missheist_agency2ahands_up", "handsup_anxious", 1.0)
                                                sleep = GetGameTimer() + sleep
                                                while sleep >= GetGameTimer() and not IsPedDeadOrDying(peds[i]) do
                                                    Wait(0)
                                                end
                                                scared = scared + 1
                                            end
                                            if GetDistanceBetweenCoords(GetEntityCoords(me), GetEntityCoords(peds[i]), true) <= 7.5 then
                                                if not IsPedDeadOrDying(peds[i]) then
                                                    TaskPedSlideToCoord(peds[i], Config.Shops[i].posmarker.x, Config.Shops[i].posmarker.y, Config.Shops[i].posmarker.z,Config.Shops[i].heading, 1.0)
                                                    loadDict('amb@prop_human_atm@male@idle_a')
                                                    Wait(2000)
                                                    TaskPlayAnim(peds[i], "amb@prop_human_atm@male@idle_a", "idle_c", 8.0, -8.0, -1, 1, 0, false, false, false)
                                                    Wait(5000)
                                                    local cashRegister = GetClosestObjectOfType(GetEntityCoords(peds[i]), 5.0, GetHashKey('prop_till_01'))
                                                    if DoesEntityExist(cashRegister) then
                                                        CreateModelSwap(GetEntityCoords(cashRegister), 0.5, GetHashKey('prop_till_01'), GetHashKey('prop_till_01_dam'), false)
                                                    end
                                                    TaskPedSlideToCoord(peds[i], Config.Shops[i].posslideped.x, Config.Shops[i].posslideped.y, Config.Shops[i].posslideped.z,Config.Shops[i].headingslide, 1.0)
                                                    Wait(1500)
                                                    loadDict('mp_am_hold_up')
                                                    TaskPlayAnim(peds[i], "mp_am_hold_up", "cower_loop", 8.0, -8.0, -1, 1, 0, false, false, false)
                                                    if GetDistanceBetweenCoords(GetEntityCoords(me), GetEntityCoords(peds[i]), true) <= 7.5 then
                                                        TriggerServerEvent("Bcore:SetNotifBracoSuperetteLSPD", i)
                                                        RageUI.Popup({message = "~r~Dépêches-toi de voler la caisse avant de te faire chopper par les flics !!~s~"})
                                                        TriggerServerEvent('Bcore:BracoSuperetteStartToServer', i)
                                                    else
                                                        RageUI.Popup({message = "Braquage annulé, vous êtes partie trop loin."})
                                                        TriggerServerEvent("Bcore:AnnuleBracoSuperette", i)
                                                    end
                                                    while robbing do Wait(0) if IsPedDeadOrDying(peds[i]) then robbing = false end end
                                                end
                                            else
                                                RageUI.Popup({message = "Braquage annulé, vous êtes partie trop loin."})
                                                ClearPedTasks(peds[i])
                                                robbing = false
                                                TriggerServerEvent("Bcore:AnnuleBracoSuperette", i)
                                            end
                                        elseif canRob == 'no_cops' then
                                            RageUI.Popup({message = "Pas assez de flic en ville pour voler apoux."})
                                        else
                                            TriggerEvent('Bcore:BracoSuperetteTalk', i, "Je viens de me faire voler, je n'ai plus d'argent", 5)
                                            Wait(2500)
                                        end
                                    end
                                else
                                    DrawText3D(GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 1.5, 0.4), 'Impossible à braquer.')
                                end
                            end
                        end
                    end
                end
            end
        Wait(interval)
    end
end)

loadDict = function(dict)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(10)
    end
end

function DrawText3D(coords, text)
    local onScreen, _x, _y = World3dToScreen2d(coords.x, coords.y, coords.z)
    local pX, pY, pZ = table.unpack(GetGameplayCamCoords())
  
    SetTextScale(0.4, 0.4)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextEntry("STRING")
    SetTextCentre(1)
    SetTextColour(255, 255, 255, 255)
    SetTextOutline()
  
    AddTextComponentString(text)
    DrawText(_x, _y)
end