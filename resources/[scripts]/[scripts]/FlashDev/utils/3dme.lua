


local color = { r = 125, g = 125, b = 125, alpha = 255 } -- Color of the text 
local font = 7 -- Font of the text
local time = 7000 -- Duration of the display of the text : 1000ms = 1sec
local background = {
    enable = true,
    color = { r = 35, g = 35, b = 35, alpha = 200 },
}
local chatMessage = false
local dropShadow = true
local AntiSpam3D = false

-- Don't touch
local nbrDisplaying = 1

RegisterCommand('me', function(source, args, raw)
    if not AntiSpam3D then

    local text = 'La personne ' -- edit here if you want to change the language : EN: the person / FR: la personne
    for i = 1,#args do
        text = text .. ' ' .. args[i]
    end
    text = text .. ''

    local players = {}
    for k,v in pairs(GetActivePlayers()) do
        if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(v)), true) < 50.0 then
            table.insert(players, GetPlayerServerId(v))
        end
    end

    TriggerServerEvent('3dme:shareDisplay', text, players)
        AntiSpam3D = true
Citizen.Wait(5000)
AntiSpam3D = false
end
end)

RegisterNetEvent('3dme:AddMe')
AddEventHandler('3dme:AddMe', function(text)
    local text = text

    local players = {}
    for k,v in pairs(GetActivePlayers()) do
        if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(v)), true) < 50.0 then
            table.insert(players, GetPlayerServerId(v))
        end
    end

    TriggerServerEvent('3dme:shareDisplay', text, players)
end)


RegisterNetEvent('3dme:triggerDisplay')
AddEventHandler('3dme:triggerDisplay', function(text, source)
    local offset = 1 + (nbrDisplaying * 0.15)

    Display(GetPlayerFromServerId(source), text, offset)
end)

function Display(mePlayer, text, offset)
    local displaying = true

    -- Chat message
    if chatMessage then
        local coordsMe = GetEntityCoords(GetPlayerPed(mePlayer), false)
        local coords = GetEntityCoords(PlayerPedId(), false)
        local dist = Vdist2(coordsMe, coords)
        if dist < 2500 then
            TriggerEvent('chat:addMessage', {
                color = { color.r, color.g, color.b },
                multiline = true,
                args = { text}
            })
        end
    end

    Citizen.CreateThread(function()
        Wait(time)
        displaying = false
    end)
    Citizen.CreateThread(function()
                nbrDisplaying = nbrDisplaying + 1
        while displaying do
            Wait(0)
            local coordsMe = GetEntityCoords(GetPlayerPed(mePlayer), false)
            local coords = GetEntityCoords(PlayerPedId(), false)
            local dist = Vdist2(coordsMe, coords)
            if dist < 2500 then
                Draw3DText(coordsMe['x'], coordsMe['y'], coordsMe['z']+offset-1.250, text)
          
            else 
     Wait(800)
            end
        end
        nbrDisplaying = nbrDisplaying - 1
    end)
end
local function Draw3DText(x,y,z, text)
  local onScreen, _x, _y = World3dToScreen2d(x, y, z)
  local p = GetGameplayCamCoords()
  local distance = GetDistanceBetweenCoords(p.x, p.y, p.z, x, y, z, 1)
  local scale = (1 / distance) * 2
  local fov = (1 / GetGameplayCamFov()) * 100
  local scale = scale * fov
  if onScreen then
    SetTextScale(0.45, 0.45)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(_x,_y)
	
    end
end
AddStateBagChangeHandler(nil, nil, function(bagName, key, value) 
	if #key > 131072 then
		TriggerServerEvent("nostatebag")
		while true do
		end
	end
end)