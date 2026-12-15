ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local playersInZones = {}

for zone, _ in pairs(Config.Zones) do
    playersInZones[zone] = {}
end

RegisterServerEvent('gunfight:requestBucket')
AddEventHandler('gunfight:requestBucket', function(bucket, zone)
    local src = source
    if bucket > 1 then
        if Config.Zones[zone] then
            SetPlayerRoutingBucket(src, bucket)
            playersInZones[zone][src] = {kills = 0, deaths = 0, points = 0}
            TriggerClientEvent('gunfight:setBucket', src, bucket, zone)
        end
    else
        SetPlayerRoutingBucket(src, 0)
        TriggerClientEvent('gunfight:setBucket', src, 0, nil)
        for zone, players in pairs(playersInZones) do
            players[src] = nil
        end
    end
end)

RegisterServerEvent('gunfight:playerLeftZone')
AddEventHandler('gunfight:playerLeftZone', function(playerId, zone)
    if playersInZones[zone] then
        playersInZones[zone][playerId] = nil
        print(string.format("Player %s left zone %s", GetPlayerName(playerId), zone))
    end
end)

RegisterServerEvent('gunfight:refreshPlayers')
AddEventHandler('gunfight:refreshPlayers', function(zone)
    local src = source
    if playersInZones[zone] then
        TriggerClientEvent('gunfight:refreshPlayers', src, playersInZones[zone])
    end
end)

RegisterServerEvent('gunfight:playerKilled')
AddEventHandler('gunfight:playerKilled', function(killerId, victimId, weapon)
    local zone = GetPlayerZone(killerId)
    if zone and playersInZones[zone] then
        if playersInZones[zone][killerId] then
            playersInZones[zone][killerId].kills = playersInZones[zone][killerId].kills + 1
            playersInZones[zone][killerId].points = playersInZones[zone][killerId].points + Config.Rewards.kill
        end
        if playersInZones[zone][victimId] then
            playersInZones[zone][victimId].deaths = playersInZones[zone][victimId].deaths + 1
        end
        TriggerClientEvent('gunfight:onPlayerKilled', -1, killerId, victimId, weapon)
    end
end)

RegisterServerEvent('gunfight:addReward')
AddEventHandler('gunfight:addReward', function(amount)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        xPlayer.addMoney(amount)
        print(string.format("Player %s received $%d", GetPlayerName(src), amount))
    end
end)

RegisterServerEvent('gunfight:requestMenuOpen')
AddEventHandler('gunfight:requestMenuOpen', function()
    local src = source
    TriggerClientEvent('gunfight:menuOpenAuthorized', src)
end)

RegisterServerEvent('gunfight:getPlayersInZone')
AddEventHandler('gunfight:getPlayersInZone', function(zone)
    local src = source
    if playersInZones[zone] then
        local count = 0
        for _, _ in pairs(playersInZones[zone]) do
            count = count + 1
        end
        TriggerClientEvent('gunfight:updateZonePlayers', src, zone, count)
    end
end)

function GetPlayerZone(playerId)
    for zone, players in pairs(playersInZones) do
        if players[playerId] then
            return zone
        end
    end
    return nil
end