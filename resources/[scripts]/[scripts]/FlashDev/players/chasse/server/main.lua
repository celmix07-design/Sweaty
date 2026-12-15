-- Made by Talec

ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('talec:additem')
AddEventHandler('talec:additem', function()
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local cuir = math.random(1, 6)
    local viande = math.random(1, 6)
    TriggerClientEvent('chasse:message', _source, "~b~" .. cuir .. " Kg~s~ de cuir | ~b~"  ..viande.. " Kg~s~ de viande", 5000)
    xPlayer.addInventoryItem('cuirchasse', cuir)
    xPlayer.addInventoryItem('viandechasse', viande)
end)

RegisterServerEvent('talec:cuir')
AddEventHandler('talec:cuir', function()
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local viandem = 15
    local zoubiv = xPlayer.getInventoryItem("cuirchasse").count
    
    if zoubiv >= 1 then
        TriggerClientEvent('esx:showNotification', _source, "~b~Vente Chasse\n~s~Vendu: ~b~1 Kg ~s~de cuir")
        xPlayer.removeInventoryItem("cuirchasse", 1)
        xPlayer.addAccountMoney('money', viandem)
    else
        TriggerClientEvent('esx:showNotification', _source, '~b~Chasse\n~b~Tu n\'a pas de cuir a vendre')
    end
end)

RegisterServerEvent('talec:viande')
AddEventHandler('talec:viande', function()
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local viandem = 35
    local zoubiv = xPlayer.getInventoryItem("viandechasse").count
    
    if zoubiv >= 1 then
        TriggerClientEvent('esx:showNotification', _source, "~b~Vente Chasse\n~s~Vendu: ~b~1 Kg ~s~de viande")
        xPlayer.removeInventoryItem("viandechasse", 1)
        xPlayer.addAccountMoney('money', viandem)
    else
        TriggerClientEvent('esx:showNotification', _source, '~b~Chasse\n~b~Tu n\'a pas de viande a vendre')
    end
end)

RegisterNetEvent('chasse:equipement')
AddEventHandler('chasse:equipement', function(Name)
local _source = source
local xPlayer = ESX.GetPlayerFromId(source)
	xPlayer.addWeapon(Name, 250)
end)

RegisterNetEvent('chasse:déposer')
AddEventHandler('chasse:déposer', function(Name)
local _source = source
local xPlayer = ESX.GetPlayerFromId(source)
	xPlayer.removeWeapon(Name)
end)