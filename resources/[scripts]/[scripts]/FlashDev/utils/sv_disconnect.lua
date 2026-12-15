
ESX = nil
local cached_players = {}

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)


-- Événement pour obtenir la liste des joueurs connectés
RegisterServerEvent('getAllPlayers')
AddEventHandler('getAllPlayers', function()
    local source = source
    local players = GetPlayers()
    TriggerClientEvent('receiveAllPlayers', source, players)
end)



AddEventHandler('playerDropped', function (reason)
    local pCoords = GetEntityCoords(GetPlayerPed(source))
    cached_players[source] = {res = reason, name = GetPlayerName(source), coords = pCoords}
    TriggerClientEvent("utils:playerDisconnect", -1, source, {uuid = exports.es_extended:getUIDfromIDlak(source), res = reason, name = GetPlayerName(source), pos = pCoords})
end)

--[[
RegisterCommand("fake", function(source, args, rawCommand)
    local pCoords = GetEntityCoords(GetPlayerPed(source))
    cached_players[source] = {res = "Exemple de raison de deco", name = GetPlayerName(source), coords = pCoords}
    TriggerClientEvent("utils:playerDisconnect", -1, source, {res = "Exemple de raison de deco", name = GetPlayerName(source), pos = pCoords})
end, false)
]]

