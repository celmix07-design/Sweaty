Citizen.CreateThread(function()
    while true do 
        Wait(1500)
    end
end)

RegisterCommand('afk', function()
    OpenAFKMenu()
end)
RegisterCommand('invest', function()
    OpenAFKMenu()
end)
RegisterCommand('investissement', function()
    OpenAFKMenu()
end)

ESX = nil
CreateThread(function()
    while ESX == nil do
        TriggerEvent(eInvest.ESXEvents, function(obj) ESX = obj end)
        Wait(10)
    end
end)

function DrawMissionText(msg, time)
    ClearPrints()
    SetTextEntry_2("STRING")
    AddTextComponentString(msg)
    DrawSubtitleTimed(time and math.ceil(time) or 0, true)
end

local AfkTime = 0
local InAfkZone = false

RegisterNetEvent('requestClientAfkTime')
AddEventHandler('requestClientAfkTime', function(result)
    AfkTime = result
end)

RegisterNetEvent('ForceLunchInvest')
AddEventHandler('ForceLunchInvest', function(result)
    InAfkZone = true
    InAFK = true
    Wait(150)
    OpenAFKMenuInvest()
end)

Citizen.CreateThread(function()
    Wait(2500)
    TriggerServerEvent("requteInvestTime")
    while true do
        if InAfkZone then
            if AfkTime >= 1 then
                Wait(60000)
                AfkTime = AfkTime - 1
                TriggerServerEvent("UpdateAfkTick", AfkTime)
            end
        end
        Wait(2500)
    end
end)

function OpenAFKMenu()
    if #(GetEntityCoords(PlayerPedId()) - eInvest.PositionCommand) < eInvest.MaxDistance then

        local menu = RageUI.CreateMenu(eInvest.TitleMenu, eInvest.DescriptionMenu) 

        RageUI.Visible(menu, not RageUI.Visible(menu))

        while menu do
            Citizen.Wait(0)
            if #(GetEntityCoords(PlayerPedId()) - eInvest.PositionCommand) > eInvest.MaxDistance then
                RageUI.CloseAll()
            end
            RageUI.IsVisible(menu, function()
                RageUI.Separator(eInvest.FirstMessageMenu)
                RageUI.Separator(eInvest.TwoMessageMenu)
                RageUI.Separator('')
                if AfkTime <= 0 then
                    for k,v in pairs(eInvest.ListInvest) do
                        RageUI.Button(v.label, nil, {RightLabel = v.heures}, true, {onSelected = function()
                            InAfkZone = true
                            TriggerServerEvent("GoInvest", v.type)
                            RageUI.CloseAll()
                            InAFK = true
                            Wait(150)
                            OpenAFKMenuInvest()
                        end})
                    end
                else
                    RageUI.Separator(eInvest.HaveInvest)
                    RageUI.Button(eInvest.RestartInvest, nil, {}, true, {onSelected = function()
                        InAfkZone = true
                        RageUI.CloseAll()
                        InAFK = true
                        Wait(150)
                        OpenAFKMenuInvest()
                    end})
                end
            end, function()
            end)

            if not RageUI.Visible(menu) then
                menu = RMenu:DeleteType('menu', true)
            end
        end
    else
        ESX.ShowNotification(eInvest.ZoneSafeMessage)
    end
end

local InAFK = false
Citizen.CreateThread(function()
    while true do
        if InAfkZone then
            if AfkTime >= 1 then
                if #(GetEntityCoords(PlayerPedId()) - eInvest.Position) > 50 then
                    SetEntityCoords(PlayerPedId(), eInvest.Position)
                end
                if eInvest.Lang == 'FR' then
                    DrawMissionText('~w~Vous êtes dans la ~b~Zone Investissement~w~ !\nVotre investissement est terminer dans ~b~'..AfkTime..' ~w~minutes', 100)
                elseif eInvest.Lang == 'EN' then
                    DrawMissionText('~w~You are in the ~b~Zone Investment ~w~ !\nYour investment is finished in ~b~'..AfkTime..' ~w~minutes', 100)
                end
                InAFK = true
            else
                InAFK = false
            end
        else
            InAFK = false
        end
        if InAfkZone and AfkTime >= 1 then
            Wait(0)
        else
            Wait(2500)
        end
    end
end)

function OpenAFKMenuInvest()
	local menu = RageUI.CreateMenu(eInvest.TitleMenu, eInvest.DescriptionMenu) 
    menu.Closable = false
    RageUI.Visible(menu, not RageUI.Visible(menu))

	while menu do
		Citizen.Wait(0)
        RageUI.IsVisible(menu, function()
            RageUI.Separator(eInvest.FirstMessageInInvestMenu)
            RageUI.Separator(eInvest.TwoMessageInInvestMenu)
            RageUI.Separator('')
            RageUI.Button(eInvest.ReturnMessage, eInvest.ReturnDescription, {}, true, {onSelected = function()
                InAfkZone = false
                SetEntityCoords(PlayerPedId(), eInvest.ReturnPosition)
                RageUI.CloseAll()
            end})
            if AfkTime <= 0 then 
                RageUI.CloseAll()
            end
        end, function()
        end)

        if not RageUI.Visible(menu) then
            menu = RMenu:DeleteType('menu', true)
        end
    end
end