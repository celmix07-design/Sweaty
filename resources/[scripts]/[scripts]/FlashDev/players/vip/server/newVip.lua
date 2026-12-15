local VipTable = {}
ESX = nil

TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)

AddEventHandler('esx:playerLoaded', function(source)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.fetchAll("SELECT * FROM vips WHERE identifier=@identifier", {
        ['@identifier'] = xPlayer.identifier,
    }, function(data) 
        if data[1] then
            if tonumber(data[1].expiration) <= os.time() then
                xPlayer.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Votre VIP a expiré")
                MySQL.Async.execute('DELETE FROM vips WHERE identifier=@identifier', {
                    ['@identifier'] = xPlayer.identifier,
                })
            else
                local tempsrestant = (((tonumber(data[1].expiration)) - os.time()) / 60)
                local day = (tempsrestant / 60) / 24
                local hrs = (day - math.floor(day)) * 24
                local minutes = (hrs - math.floor(hrs)) * 60
                local txtday = math.floor(day)
                local txthrs = math.floor(hrs)
                local txtminutes = math.ceil(minutes)
                xPlayer.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Votre VIP :\nPrendra fin dans ~b~" .. txtday .. " ~w~jours et ~b~" .. txthrs .. " ~w~heure(s).")
                if not VipTable[xPlayer.identifier] then
                    VipTable[xPlayer.identifier] = true
                end
                TriggerClientEvent('ewen:updateVIP', src, true)
            end
        else
            VipTable[xPlayer.identifier] = false
            TriggerClientEvent('ewen:updateVIP', src, false)
        end
    end)
end)


RegisterNetEvent('SweatyLife:GetVIP')
AddEventHandler('SweatyLife:GetVIP', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(source)
    while not xPlayer do Wait(1) xPlayer = ESX.GetPlayerFromId(source) end
    if not VipTable[xPlayer.identifier] then
        MySQL.Async.fetchAll("SELECT * FROM vips WHERE identifier=@identifier", {
            ['@identifier'] = xPlayer.identifier,
        }, function(data) 
            if data[1] then
                if tonumber(data[1].expiration) <= os.time() then
                    xPlayer.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Votre VIP a expiré")
                    MySQL.Async.execute('DELETE FROM vips WHERE identifier=@identifier', {
                        ['@identifier'] = xPlayer.identifier,
                    })
                else
                    local tempsrestant = (((tonumber(data[1].expiration)) - os.time()) / 60)
                    local day = (tempsrestant / 60) / 24
                    local hrs = (day - math.floor(day)) * 24
                    local minutes = (hrs - math.floor(hrs)) * 60
                    local txtday = math.floor(day)
                    local txthrs = math.floor(hrs)
                    local txtminutes = math.ceil(minutes)
                    xPlayer.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Votre VIP :\nPrendra fin dans ~b~" .. txtday .. " ~w~jours et ~b~" .. txthrs .. " ~w~heure(s).")
                    if not VipTable[xPlayer.identifier] then
                        VipTable[xPlayer.identifier] = true
                    end
                    TriggerClientEvent('ewen:updateVIP', src, true)
                end
            else
                VipTable[xPlayer.identifier] = false
                TriggerClientEvent('ewen:updateVIP', src, false)
            end
        end)
    end
end)

ESX.RegisterUsableItem('vip1', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local TARGET = ESX.GetPlayerFromId(source) 

    if VipTable[TARGET.identifier] then 
        return TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous avez déjà le VIP")
    end 
    xPlayer.removeInventoryItem('vip1', 1)

    if not VipTable[TARGET.identifier] then
        local expiration = (7 * 86400)

        if expiration < os.time() then
            expiration = os.time() + expiration
        end
        MySQL.Async.execute('INSERT INTO vips (identifier, vip, expiration) VALUES (@identifier, @vip, @expiration)', {
            ['@identifier'] = TARGET.identifier,
            ['@vip'] = 1,
            ['@expiration'] = expiration,
        })
        TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous venez d'obtenir un VIP d'une semaine")
        VipTable[TARGET.identifier] = true
        TriggerClientEvent('ewen:updateVIP', TARGET.source, true)
    end
end)

ESX.RegisterUsableItem('vip2', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local TARGET = ESX.GetPlayerFromId(source) 

    if VipTable[TARGET.identifier] then 
        return TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous avez déjà le VIP")
    end 
    xPlayer.removeInventoryItem('vip2', 1)

    if not VipTable[TARGET.identifier] then
        local expiration = (14 * 86400)

        if expiration < os.time() then
            expiration = os.time() + expiration
        end
        MySQL.Async.execute('INSERT INTO vips (identifier, vip, expiration) VALUES (@identifier, @vip, @expiration)', {
            ['@identifier'] = TARGET.identifier,
            ['@vip'] = 1,
            ['@expiration'] = expiration,
        })
        TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous venez d'obtenir un VIP de 2 semaines")
        VipTable[TARGET.identifier] = true
        TriggerClientEvent('ewen:updateVIP', TARGET.source, true)
    else 
        TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous avez déjà le VIP")
    end
end)

ESX.RegisterUsableItem('vip3', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local TARGET = ESX.GetPlayerFromId(source) 

    if VipTable[TARGET.identifier] then 
        return TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous avez déjà le VIP")
    end 
    xPlayer.removeInventoryItem('vip3', 1)

    if not VipTable[TARGET.identifier] then
        local expiration = (21 * 86400)

        if expiration < os.time() then
            expiration = os.time() + expiration
        end
        MySQL.Async.execute('INSERT INTO vips (identifier, vip, expiration) VALUES (@identifier, @vip, @expiration)', {
            ['@identifier'] = TARGET.identifier,
            ['@vip'] = 1,
            ['@expiration'] = expiration,
        })
        TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous venez d'obtenir un VIP de 3 semaines")
        VipTable[TARGET.identifier] = true
        TriggerClientEvent('ewen:updateVIP', TARGET.source, true)
    else 
        TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous avez déjà le VIP")
    end
end)

ESX.RegisterUsableItem('vip4', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local TARGET = ESX.GetPlayerFromId(source) 

    if VipTable[TARGET.identifier] then 
        return TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous avez déjà le VIP")
    end 
    xPlayer.removeInventoryItem('vip4', 1)

    if not VipTable[TARGET.identifier] then
        local expiration = (30 * 86400)

        if expiration < os.time() then
            expiration = os.time() + expiration
        end
        MySQL.Async.execute('INSERT INTO vips (identifier, vip, expiration) VALUES (@identifier, @vip, @expiration)', {
            ['@identifier'] = TARGET.identifier,
            ['@vip'] = 1,
            ['@expiration'] = expiration,
        })
        TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous venez d'obtenir un VIP d'un mois")
        VipTable[TARGET.identifier] = true
        TriggerClientEvent('ewen:updateVIP', TARGET.source, true)
    else 
        TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous avez déjà le VIP")
    end
end)



RegisterCommand('addstorevip',function(source, args)
    if source == 0 then
        if args[1] then
            MySQL.Async.fetchAll('SELECT * FROM users WHERE uuid = @uuid', {['@uuid'] = args[1]}, function(players)
                if players[1] then
                    MySQL.Async.fetchAll('SELECT * FROM vips WHERE identifier = @identifier', {['@identifier'] = players[1].identifier}, function(checkvip)
                        if not checkvip[1] then
                            if not VipTable[players[1].identifier] then
                                local TARGET = ESX.GetPlayerFromIdentifier(players[1].identifier)

                                local expiration = (30 * 86400)

                                if expiration < os.time() then
                                    expiration = os.time() + expiration
                                end
                                MySQL.Async.execute('INSERT INTO vips (identifier, vip, expiration) VALUES (@identifier, @vip, @expiration)', {
                                    ['@identifier'] = players[1].identifier,
                                    ['@vip'] = 1,
                                    ['@expiration'] = expiration,
                                })

                                if TARGET then 
                                    TARGET.showNotification(ServerConfig.color .. ServerConfig.serverName .. " ~w~Vous venez d'obtenir un VIP")
                                    TriggerClientEvent('ewen:updateVIP', TARGET.source, true)
                                end 

                                VipTable[players[1].identifier] = true
                            end
                        end 
                    end)
                end 
            end)
        end
    end
end)

function GetVIP(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if VipTable[xPlayer.identifier] == true then 
        return true
    else
        return false
    end
end