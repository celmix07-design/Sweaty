ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback("getPlayerRPName", function(source, cb, serverId)
    local xPlayer = ESX.GetPlayerFromId(serverId)
    if xPlayer then
        cb(xPlayer.name) -- Utilisation directe de la propriété `name`
    else
        cb("Inconnu")
    end
end)



RegisterServerEvent('bdv:entrepriseopen:UpdateEntreprise')
AddEventHandler('bdv:entrepriseopen:UpdateEntreprise', function(job, index)
    local xPlayer = ESX.GetPlayerFromId(source)
    print(job, index)
    if xPlayer then
        if not xPlayer.job.name == job then return end
        if index == true then
            TriggerClientEvent('bdv:entrepriseopen:UpdateEntreprise', -1, job, 1)
        elseif index == false then
            TriggerClientEvent('bdv:entrepriseopen:UpdateEntreprise', -1, job, 0)
        end
    end
end)
RegisterServerEvent('lakdar:systemesave')
AddEventHandler('lakdar:systemesave', function()
    local source = source
	ExecuteCommand('save '..source)
    TriggerClientEvent('esx:showNotification', source, "Vos données ont bien été sauvegardées !")

end)
RegisterServerEvent('esx:throwItem')
AddEventHandler('esx:throwItem', function(itemName)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        xPlayer.removeInventoryItem(itemName, 1)
        TriggerClientEvent('esx:showNotification', source, "Vous avez jeté ~r~1x~s~ " .. itemName)
    end
end)

function getMaximumGrade(jobname)
    local queryDone, queryResult = false, nil

    MySQL.Async.fetchAll('SELECT * FROM job_grades WHERE job_name = @jobname ORDER BY `grade` DESC ;', {
        ['@jobname'] = jobname
    }, function(result)
        queryDone, queryResult = true, result
    end)

    while not queryDone do
        Wait(10)
    end

    if queryResult[1] then
        return queryResult[1].grade
    end

    return nil
end

function getAdminCommand(name)
    for i = 1, #Config.Admin, 1 do
        if Config.Admin[i].name == name then
            return i
        end
    end

    return false
end

function isAuthorized(index, group)
    for i = 1, #Config.Admin[index].groups, 1 do
        if Config.Admin[index].groups[i] == group then
            return true
        end
    end

    return false
end

function isEmployed(jobName)
    return (jobName ~= "unemployed" and jobName ~= "unemployed2")
end


ESX.RegisterServerCallback('KorioZ-PersonalMenu:Admin_getUsergroup', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local plyGroup = xPlayer.getGroup()

    if plyGroup ~= nil then
        cb(plyGroup)
    else
        cb('user')
    end
end)

ESX.RegisterServerCallback('bdv:getFactures', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	local bills = {}

	MySQL.Async.fetchAll('SELECT * FROM billing WHERE identifier = @identifier', {
		['@identifier'] = xPlayer.identifier
	}, function(result)
		for i = 1, #result, 1 do
			table.insert(bills, {
				id = result[i].id,
				label = result[i].label,
				amount = result[i].amount,
                paid = result[i].paid,
			})
		end

		cb(bills)
	end)
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_promouvoirplayer', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_promouvoirplayer sur " .. target)

    if (targetXPlayer.job.grade == tonumber(getMaximumGrade(sourceXPlayer.job.name)) - 1) then
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous devez demander une autorisation du ~r~Gouvernement~w~.')
    else
        if source ~= target and sourceXPlayer.job.grade_name == 'boss' and sourceXPlayer.job.name == targetXPlayer.job.name then
            targetXPlayer.setJob(targetXPlayer.job.name, tonumber(targetXPlayer.job.grade) + 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~p~promu ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~p~promu par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas ~r~l\'autorisation~w~.')
        end
    end
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_destituerplayer', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_destituerplayer sur " .. target)

    if (targetXPlayer.job.grade == 0) then
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous ne pouvez pas ~r~rétrograder~w~ davantage.')
    else
        if source ~= target and sourceXPlayer.job.grade_name == 'boss' and sourceXPlayer.job.name == targetXPlayer.job.name then
            targetXPlayer.setJob(targetXPlayer.job.name, tonumber(targetXPlayer.job.grade) - 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~r~rétrogradé ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~r~rétrogradé par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas ~r~l\'autorisation~w~.')
        end
    end
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_recruterplayer', function(target, job)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_recruterplayer sur " .. target)

    if source ~= target and sourceXPlayer.job.grade_name == 'boss' then
        if not isEmployed(targetXPlayer.job.name) then
            targetXPlayer.setJob(job, 0)
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~p~recruté ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~p~embauché par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous ne pouvez pas recruter quelqu\'un déjà embauché.')
        end
    end
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_virerplayer', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_virerplayer sur " .. target)

    if source ~= target and sourceXPlayer.job.grade_name == 'boss' and sourceXPlayer.job.name == targetXPlayer.job.name then
        targetXPlayer.setJob('unemployed', 0)
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~r~viré ' .. targetXPlayer.name .. '~w~.')
        TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~p~viré par ' .. sourceXPlayer.name .. '~w~.')
    else
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas ~r~l\'autorisation~w~.')
    end
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_promouvoirplayer2', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_promouvoirplayer2 sur " .. target)

    if (targetXPlayer.job2.grade == tonumber(getMaximumGrade(sourceXPlayer.job2.name)) - 1) then
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous devez demander une autorisation du ~r~Gouvernement~w~.')
    else
        if source ~= target and sourceXPlayer.job2.grade_name == 'boss' and sourceXPlayer.job2.name == targetXPlayer.job2.name then
            targetXPlayer.setJob2(targetXPlayer.job2.name, tonumber(targetXPlayer.job2.grade) + 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~p~promu ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~p~promu par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas ~r~l\'autorisation~w~.')
        end
    end
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_destituerplayer2', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_destituerplayer2 sur " .. target)

    if (targetXPlayer.job2.grade == 0) then
        TriggerClientEvent('esx:showNotification', _source, 'Vous ne pouvez pas ~r~rétrograder~w~ davantage.')
    else
        if ssource ~= target and sourceXPlayer.job2.grade_name == 'boss' and sourceXPlayer.job2.name == targetXPlayer.job2.name then
            targetXPlayer.setJob2(targetXPlayer.job2.name, tonumber(targetXPlayer.job2.grade) - 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~r~rétrogradé ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~r~rétrogradé par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas ~r~l\'autorisation~w~.')
        end
    end
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_recruterplayer2', function(target, job2)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_recruterplayer2 sur " .. target)

    if source ~= target and sourceXPlayer.job2.grade_name == 'boss' then
        if not isEmployed(targetXPlayer.job2.name) then
            targetXPlayer.setJob2(job2, 0)
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~p~recruté ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~p~embauché par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous ne pouvez pas recruter quelqu\'un déjà embauché.')
        end
    end
end)

RegisterNetEvent('KorioZ-PersonalMenu:Boss_virerplayer2', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") a TriggerServerEvent Boss_virerplayer2 sur " .. target)

    if source ~= target and sourceXPlayer.job2.grade_name == 'boss' and sourceXPlayer.job2.name == targetXPlayer.job2.name then
        targetXPlayer.setJob2('unemployed2', 0)
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~r~viré ' .. targetXPlayer.name .. '~w~.')
        TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~p~viré par ' .. sourceXPlayer.name .. '~w~.')
    else
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas ~r~l\'autorisation~w~.')
    end
end)




RegisterCommand('goto', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    local playerGroup = xPlayer.getGroup()
  
    if playerGroup ~= 'user' then
        if args[1] == nil then 
            TriggerClientEvent('esx:showNotification', source, 'Vous devez spécifier un joueur')
            return
        end
        local ped = GetPlayerPed(args[1])
        local playerCoords = GetEntityCoords(ped)
        TriggerClientEvent('framework:tp', source, playerCoords)
    end
end)
  
RegisterCommand('bring', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    local playerGroup = xPlayer.getGroup()

    if playerGroup ~= 'user' then
        if args[1] == nil then 
            TriggerClientEvent('esx:showNotification', source, 'Vous devez spécifier un joueur')
            return
        end
        local ped = GetPlayerPed(source)
        local playerCoords = GetEntityCoords(ped)
        if tonumber(args[1]) == -1 then
            return
        end
        TriggerClientEvent('framework:tp', args[1], playerCoords)
    end
end)

RegisterNetEvent('Admin:ActionTeleport', function(action, id)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)

    if xPlayer.getGroup() ~= "user" then 
        if action == "teleportto" then 
            local ped = GetPlayerPed(id)
            local coord = GetEntityCoords(ped)
            TriggerClientEvent("Admin:ActionTeleport", _source, "teleportto", coord)
        elseif action == "teleportme" then 
            local ped = GetPlayerPed(_source)
            local coord = GetEntityCoords(ped)
            TriggerClientEvent("Admin:ActionTeleport", id, "teleportme", coord)
        elseif action == "teleportpc" then
            local coord = vector3(215.76, -810.12, 30.73)
            TriggerClientEvent("Admin:ActionTeleport", id, "teleportpc", coord)
        end
    else
        TriggerEvent("BanSql:ICheatServer", source, "Le Cheat n'est pas autorisé sur notre serveur [téléportation]")
    end
end)

ESX.RegisterServerCallback("bdv:getradio", function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer.getInventoryItem("radio").count >= 1 then 
        cb(true)
    else
        cb(false)
    end
end)

RegisterNetEvent('bdv:ChangeWeightInventory',function(NewMaxWeight)
    local SECURITY = NewMaxWeight == 150 and true or NewMaxWeight == 200 and true or false

    if SECURITY then
        local xPlayer = ESX.GetPlayerFromId(source)
        xPlayer.setMaxWeight(NewMaxWeight)
    else
        DropPlayer(source, 'Désynchronisation avec le serveur ou Detection de Cheat')
    end
end)

local isHandsup = {}
RegisterNetEvent('bdv:handsup', function(value)
    if not isHandsup[source] then 
        isHandsup[source] = value
    else 
        isHandsup[source] = value
    end
end)

ESX.RegisterServerCallback('KorioZ-PersonalMenu:getHandsUp', function(source, cb, target)
    if isHandsup[target] then 
        cb(isHandsup[target])
    else
        isHandsup[target] = false
        cb(isHandsup[target])
    end
    print(isHandsup[target])
end)

RegisterServerEvent('Twt')
AddEventHandler('Twt', function(message)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	local xPlayers = ESX.GetPlayers()
	local name = xPlayer.getName(_source)
	for i = 1, #xPlayers, 1 do
		local thePlayer = ESX.GetPlayerFromId(xPlayers[i])
		TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], ''..name..'', '', ''..message..'', 'CHAR_TWITTER')
	end
    ANOLogs('', "TWT ","**"..xPlayer.getName(_source).." | " .._source.."**\nTWT : ***"..message.."*** ", 56108)
end)


RegisterServerEvent('Entreprise')
AddEventHandler('Entreprise', function(message)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	local xPlayers = ESX.GetPlayers()

	for i = 1, #xPlayers, 1 do
		local thePlayer = ESX.GetPlayerFromId(xPlayers[i])

            if xPlayer.job.name == "abateur" then
			TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Abateur', ''..message..'', '')

            elseif xPlayer.job.name == "ambulance" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Ambulance', ''..message..'', 'CHAR_EMS')

            elseif xPlayer.job.name == "bahamas" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Bahamas', ''..message..'', 'CHAR_BAHAMAS')

            elseif xPlayer.job.name == "ble" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Ble', ''..message..'', '')

            elseif xPlayer.job.name == "brasseur" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Brasseur', ''..message..'', '')

            elseif xPlayer.job.name == "carshop" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Concess', ''..message..'', 'CHAR_CONCESSIONNAIRE')

            elseif xPlayer.job.name == "gouvernement" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Gouvernement', ''..message..'', '')

            elseif xPlayer.job.name == "lscustom" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'LS Custom', ''..message..'', 'CHAR_LSCUSTOM')

            elseif xPlayer.job.name == "mecano" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Mecano', ''..message..'', 'CHAR_MECANO')

            elseif xPlayer.job.name == "mcustom" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'MCustom', ''..message..'', 'CHAR_MECANO')

            elseif xPlayer.job.name == "police" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'LSPD', ''..message..'', '')

            elseif xPlayer.job.name == "rafineur" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Rafineur', ''..message..'', '')

            elseif xPlayer.job.name == "realestateagent" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Agent Imo', ''..message..'', 'CHAR_IMMO')

            elseif xPlayer.job.name == "sheriff" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'LSSD', ''..message..'', '')

            elseif xPlayer.job.name == "tabac" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Tabac', ''..message..'', 'CHAR_TABAC')

            elseif xPlayer.job.name == "taxi" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Taxi', ''..message..'', 'CHAR_TAXI')

            elseif xPlayer.job.name == "unicorn" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Unicorn', ''..message..'', 'CHAR_UNICORN')

            elseif xPlayer.job.name == "vigne" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Vigneron', ''..message..'', 'CHAR_VIGNERONS')

            elseif xPlayer.job.name == "burger" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Burger Shot', ''..message..'', '')

            elseif xPlayer.job.name == "cafe" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Crucial Fix', ''..message..'', '')

            elseif xPlayer.job.name == "galaxy" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Galaxy Club', ''..message..'', 'CHAR_GALAXY')

            elseif xPlayer.job.name == "tequila" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Taquila-La', ''..message..'', 'CHAR_TEQUILALA')

            elseif xPlayer.job.name == "uber" then
                TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Uber Eat', ''..message..'', '')
            end
	end
end)

RegisterServerEvent('Ano')
AddEventHandler('Ano', function(message)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	local xPlayers = ESX.GetPlayers()
	for i = 1, #xPlayers, 1 do
		local thePlayer = ESX.GetPlayerFromId(xPlayers[i])
		TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Anonyme', ''..message..'', 'CHAR_ANO')
	end
    ANOLogs('', "TWT ANO","**"..xPlayer.getName(_source).." | " .._source.."**\nTWT ANO : ***"..message.."*** ", 56108)
end)

function ANOLogs(webhook, name, message, color)
	-- Modify here your discordWebHook username = name, content = message,embeds = embeds
    local date = os.date('*t')
  
  if date.day < 10 then date.day = '0' .. tostring(date.day) end
  if date.month < 10 then date.month = '0' .. tostring(date.month) end
  if date.hour < 10 then date.hour = '0' .. tostring(date.hour) end
  if date.min < 10 then date.min = '0' .. tostring(date.min) end
  if date.sec < 10 then date.sec = '0' .. tostring(date.sec) end

  local time = '\nDate: **`' .. date.day .. '.' .. date.month .. '.' .. date.year .. ' - ' .. (date.hour) .. ':' .. date.min .. ':' .. date.sec .. '`**'

  local embeds = {
	  {
          ["title"]= message .. time,
		  ["type"]="rich",
		  ["color"] =color,
		  ["footer"]=  {
			  ["text"]= "SweatyLife Logs",
		 },
	  }
  }
  
	if message == nil or message == '' then return FALSE end
	PerformHttpRequest(webhook, function(err, text, headers) end, 'POST', json.encode({ username = name,embeds = embeds}), { ['Content-Type'] = 'application/json' })
end

ESX.RegisterServerCallback("bdv:shop:GetSocietyInfo", function(source, cb, society)
    cb(SocietyCache[society])
end)