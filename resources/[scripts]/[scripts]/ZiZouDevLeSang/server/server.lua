ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('Bcore:BracoSuperetteStartToServer')
AddEventHandler('Bcore:BracoSuperetteStartToServer', function(store)
    TriggerClientEvent('Bcore:BracoSuperetteStartClient', -1, store)
end)

RegisterServerEvent('Bcore:SetNotifBracoSuperetteLSPD')
AddEventHandler('Bcore:SetNotifBracoSuperetteLSPD', function(store)
    local _src = source
    TriggerClientEvent("Bcore:addnotiflspdbracosuperette", -1, store)
end)

--- start
ESX.RegisterServerCallback('Bcore:requiredinfoBracoSuperette', function(source, cb, store)
    local _src = source
    local copcount = 0
    local Players = ESX.GetPlayers()
	local xPlayer = ESX.GetPlayerFromId(_src)
    for i = 1, #Players, 1 do
        local xPlayer = ESX.GetPlayerFromId(Players[i])

        if xPlayer.job.name == "police" then
            copcount = copcount + 1
        end
    end
    if copcount >= Config.Shops[store].cops then
        if (os.time() - Config.Shops[store].cooldownsuperette) > Config.Shops[store].lastsuperette then
            cb(true)
        else
            cb(false)
            TriggerClientEvent('esx:showNotification', _src, 
            "Vous avez déjà effectué un Braquage de supérette, attendez : "
             ..math.floor((Config.Shops[store].cooldownsuperette - (os.time() - Config.Shops[store].lastsuperette)) / 60)..":"..math.fmod(Config.Shops[store].cooldownsuperette - (os.time() - Config.Shops[store].lastsuperette),60))
        end
    else
        cb('no_cops')
    end
end)

-- finish
RegisterServerEvent('Bcore:FinishBracoSuperette')
AddEventHandler('Bcore:FinishBracoSuperette', function(store)
    local _src = source
    Config.Shops[store].robbed = false
    Config.Shops[store].lastsuperette = os.time()
    local xPlayer = ESX.GetPlayerFromId(_src)
    local randomAmount = math.random(Config.Shops[store].money[1], Config.Shops[store].money[2])
    xPlayer.addMoney(randomAmount)
    TriggerClientEvent('esx:showNotification', _src, "Vous avez réussi le braquage et vous avez reçu : ~g~"..randomAmount.."$~s~")
    Wait(120000)
    TriggerClientEvent('Bcore:BracoSuperetteResetStore', -1, store)
end)

---annulation
RegisterServerEvent('Bcore:AnnuleBracoSuperette')
AddEventHandler('Bcore:AnnuleBracoSuperette', function(store)
    local src = source
    Config.Shops[store].robbed = false
    Config.Shops[store].lastsuperette = os.time()
    Wait(120000)
    TriggerClientEvent('Bcore:BracoSuperetteResetStore', -1, store)
end)

RegisterServerEvent('Bcore:ReloadPedFromBracoSuperette')
AddEventHandler('Bcore:ReloadPedFromBracoSuperette', function(store)
    TriggerClientEvent('Bcore:BracoSuperetteResetStore', -1, store)
end)