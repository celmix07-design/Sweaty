ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

local NUIFocus = false

RegisterNetEvent("shop:SendNUIMessage")
AddEventHandler("shop:SendNUIMessage", function(module, message)
    message.module = module
    SendNUIMessage(message)
end)

RegisterNetEvent("shop:RegisterNUICallback")
AddEventHandler("shop:RegisterNUICallback", function(moduleName, name, func)
    RegisterNUICallback(moduleName .. "-" .. name, func)
end)

RegisterNetEvent("shop:SetNuiFocus")
AddEventHandler("shop:SetNuiFocus", function(toggle)
    NUIFocus = toggle
    SetNuiFocus(toggle, toggle)
end)