ESX = exports["es_extended"]:getSharedObject()

local currentAction = nil

Citizen.CreateThread(function()
    while ESX == nil do
        Citizen.Wait(10)
    end
end)

function StartContinuousAction(serverEvent, drugType, position)
    while true do
        Citizen.Wait(0)

        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)

        if #(coords - position) > 4.0 then
            ESX.ShowNotification("Action interrompue, vous vous êtes éloigné.")
            break
        end

        Citizen.Wait(3000)

        TriggerServerEvent(serverEvent, drugType)
    end
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)

        for drugType, config in pairs(GameModeConfig.Drg) do
            for action, position in pairs(config.Positions) do
                if #(coords - position) < 20.0 then
                    DrawMarker(1, position.x, position.y, position.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 5.0, 5.0, 1.5, 0, 0, 0, 100, false, true, 2, nil, nil, false)

                    if #(coords - position) < 8.0 then
                        local actionText = (action == "Harvest" and "récolter") or (action == "Process" and "traiter") or "vendre"
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour " .. actionText .. " " .. drugType)

                        if IsControlJustReleased(0, 38) and not currentAction then
                            currentAction = action
                            StartContinuousAction('redex:' .. string.lower(action), drugType, position)
                            currentAction = nil
                        end
                    end
                end
            end
        end
    end
end)
