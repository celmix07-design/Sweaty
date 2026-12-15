RegisterServerEvent('sCore:UpdateEntreprise')
AddEventHandler('sCore:UpdateEntreprise', function(job, index)
    local xPlayer = ESX.GetPlayerFromId(source)
    print(job, index)
    if xPlayer then
        if not xPlayer.job.name == job then return end
        if index == true then
            TriggerClientEvent('sCore:UpdateEntreprise', -1, job, 1)
        elseif index == false then
            TriggerClientEvent('sCore:UpdateEntreprise', -1, job, 0)
        end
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


ESX.RegisterServerCallback('KorioZ-PersonalMenu:Admin_getUsergroup', function(cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local plyGroup = xPlayer.getGroup()

    if plyGroup ~= nil then
        cb(plyGroup)
    else
        cb('user')
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_promouvoirplayer', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_promouvoirplayer sur " .. target)

    if (targetXPlayer.job.grade == tonumber(getMaximumGrade(sourceXPlayer.job.name)) - 1) then
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous devez demander une autorisation du Gouvernement~w~.')
    else
        if source ~= target and sourceXPlayer.job.grade_name == 'boss' and sourceXPlayer.job.name == targetXPlayer.job.name then
            targetXPlayer.setJob(targetXPlayer.job.name, tonumber(targetXPlayer.job.grade) + 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~g~promu ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~g~promu par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas l\'autorisation~w~.')
        end
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_destituerplayer', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_destituerplayer sur " .. target)

    if (targetXPlayer.job.grade == 0) then
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous ne pouvez pas rétrograder~w~ davantage.')
    else
        if source ~= target and sourceXPlayer.job.grade_name == 'boss' and sourceXPlayer.job.name == targetXPlayer.job.name then
            targetXPlayer.setJob(targetXPlayer.job.name, tonumber(targetXPlayer.job.grade) - 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez rétrogradé ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été rétrogradé par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas l\'autorisation~w~.')
        end
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_recruterplayer', function(target, job)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_recruterplayer sur " .. target)

    if source ~= target and sourceXPlayer.job.grade_name == 'boss' then
        if not isEmployed(targetXPlayer.job.name) then
            targetXPlayer.setJob(job, 0)
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~g~recruté ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~g~embauché par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous ne pouvez pas recruter quelqu\'un déjà embauché.')
        end
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_virerplayer', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_virerplayer sur " .. target)

    if source ~= target and sourceXPlayer.job.grade_name == 'boss' and sourceXPlayer.job.name == targetXPlayer.job.name then
        targetXPlayer.setJob('unemployed', 0)
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez viré ' .. targetXPlayer.name .. '~w~.')
        TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~g~viré par ' .. sourceXPlayer.name .. '~w~.')
    else
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas l\'autorisation~w~.')
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_promouvoirplayer2', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_promouvoirplayer2 sur " .. target)

    if (targetXPlayer.job2.grade == tonumber(getMaximumGrade(sourceXPlayer.job2.name)) - 1) then
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous devez demander une autorisation du Gouvernement~w~.')
    else
        if source ~= target and sourceXPlayer.job2.grade_name == 'boss' and sourceXPlayer.job2.name == targetXPlayer.job2.name then
            targetXPlayer.setJob2(targetXPlayer.job2.name, tonumber(targetXPlayer.job2.grade) + 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~g~promu ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~g~promu par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas l\'autorisation~w~.')
        end
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_destituerplayer2', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_destituerplayer2 sur " .. target)

    if (targetXPlayer.job2.grade == 0) then
        TriggerClientEvent('esx:showNotification', _source, 'Vous ne pouvez pas rétrograder~w~ davantage.')
    else
        if ssource ~= target and sourceXPlayer.job2.grade_name == 'boss' and sourceXPlayer.job2.name == targetXPlayer.job2.name then
            targetXPlayer.setJob2(targetXPlayer.job2.name, tonumber(targetXPlayer.job2.grade) - 1)

            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez rétrogradé ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été rétrogradé par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas l\'autorisation~w~.')
        end
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_recruterplayer2', function(target, job2)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_recruterplayer2 sur " .. target)

    if source ~= target and sourceXPlayer.job2.grade_name == 'boss' then
        if not isEmployed(targetXPlayer.job2.name) then
            targetXPlayer.setJob2(job2, 0)
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez ~g~recruté ' .. targetXPlayer.name .. '~w~.')
            TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~g~embauché par ' .. sourceXPlayer.name .. '~w~.')
        else
            TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous ne pouvez pas recruter quelqu\'un déjà embauché.')
        end
    end
end)

FS.RegisterNetEvent('KorioZ-PersonalMenu:Boss_virerplayer2', function(target)
    if target == -1 then return end
    local sourceXPlayer = ESX.GetPlayerFromId(source)
    local targetXPlayer = ESX.GetPlayerFromId(target)
			
	print("Le Joueur " .. GetPlayerName(source) .. " (" .. source .. ") aFS.TriggerServerEvent Boss_virerplayer2 sur " .. target)

    if source ~= target and sourceXPlayer.job2.grade_name == 'boss' and sourceXPlayer.job2.name == targetXPlayer.job2.name then
        targetXPlayer.setJob2('unemployed2', 0)
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous avez viré ' .. targetXPlayer.name .. '~w~.')
        TriggerClientEvent('esx:showNotification', target, 'Vous avez été ~g~viré par ' .. sourceXPlayer.name .. '~w~.')
    else
        TriggerClientEvent('esx:showNotification', sourceXPlayer.source, 'Vous n\'avez pas l\'autorisation~w~.')
    end
end)

local isHandsup = {}
RegisterNetEvent('Mowgli:handsup', function(value)
    if not isHandsup[source] then 
        isHandsup[source] = value
    else 
        isHandsup[source] = value
    end
end)

ESX.RegisterServerCallback('KorioZ-PersonalMenu:getHandsUp', function(cb, target)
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
		TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Twitter', ''..name..' /~w~ '..message..'', 'CHAR_TWITTER')
	end
end)


RegisterServerEvent('Entreprise')
AddEventHandler('Entreprise', function(message)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	local xPlayers = ESX.GetPlayers()

	for i = 1, #xPlayers, 1 do
		local thePlayer = ESX.GetPlayerFromId(xPlayers[i])

        if xPlayer.job.name == "ambulance" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Ambulance', ''..message..'', 'CHAR_EMS')

        elseif xPlayer.job.name == "carshop" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Concess', ''..message..'', 'CHAR_CONCESSIONNAIRE')

        elseif xPlayer.job.name == "gouvernement" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Gouvernement', ''..message..'', '')

        elseif xPlayer.job.name == "mecano" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Mecano', ''..message..'', 'CHAR_MECANO')

        elseif xPlayer.job.name == "police" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'LSPD', ''..message..'', '')

        elseif xPlayer.job.name == "realestateagent" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Agent Imo', ''..message..'', 'CHAR_IMMO')

        elseif xPlayer.job.name == "tabac" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Tabac', ''..message..'', 'CHAR_TABAC')

        elseif xPlayer.job.name == "taxi" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Taxi', ''..message..'', 'CHAR_TAXI')

        elseif xPlayer.job.name == "unicorn" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Unicorn', ''..message..'', 'CHAR_UNICORN')

        elseif xPlayer.job.name == "vigne" then
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Vigneron', ''..message..'', 'CHAR_VIGNERONS')
        end
     end
end)

RegisterServerEvent('Ano')
AddEventHandler('Ano', function(message)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	local xPlayers = ESX.GetPlayers()
    if xPlayer.job.name == "police" or xPlayer.job.name == "sheriff" or xPlayer.job.name == "fbi" then
        
    else
        for i = 1, #xPlayers, 1 do
            TriggerClientEvent('esx:showAdvancedNotification', xPlayers[i], '', 'Anonyme', ''..message..'', 'CHAR_ANO')
        end
    end
end)

RegisterNetEvent("Mowgli:pass")
AddEventHandler("Mowgli:pass", function(level, type, model)
    local source = source;
    local xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.fetchAll("SELECT * FROM pass WHERE licence = @a", {["@a"] = xPlayer.identifier},
    function(result)
        if result[1] then
            for k, v in pairs(result) do
                if result[1].niveau >= level then
                    TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, 'PNLRP', '~r~Erreur', '~s~D\'après nos données vous avez déjà récuperer cette recompense.',  'CHAR_SEALIFE', 0)
                    return
                else
                    if type == "item" then
                        xPlayer.addInventoryItem(model, 20)
                    end
                    if type == "car" then
                        local plate = CreateRandomPlateText()
                        MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle) VALUES (@owner, @plate, @vehicle)', {
                            ['@owner']   = xPlayer.identifier,
                            ['@plate']   = plate,
                            ['@vehicle'] = '{"plate":"'..plate..'","model":"'..model..'"}'
                        }, function(rowsChange)
                        end)
                    end
                    if type == "coins" then
                        print("ici")
                        local fivem = Server:GetIdentifiers(source)['fivem'];
                        if fivem == nil then 
                            TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, 'PNLRP', 'PNL~s~Pass', '~s~Vous devez lié votre compte CFX afin d\'obtenir votre récompense.',  'CHAR_SEALIFE', 0)
                            return
                        else 
                            local res = fivem:gsub("fivem:", "")
                            LiteMySQL:Insert('tebex_players_wallet', {
                                identifiers = res,
                                transaction = "PNL~s~Pass : "..model,
                                price = '0',
                                currency = 'Points',
                                points = model,
                            }, function()
                                print("Coins envoyé à "..fivem.." !")
                            end);  
                        end
                    end
                    if type == "money" then
                        xPlayer.addAccountMoney("bank", model)
                    end
                
                    TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, 'PNLRP', 'PNLy~s~Pass', '~s~Vous avez récuperer votre ~y~récompense~s~, continuez comme ça !',  'CHAR_SEALIFE', 0)
                    MySQL.Async.execute("UPDATE pass SET niveau = @a WHERE licence = @b",     
                    {["@b"] = xPlayer.identifier, ["@a"] = level},function () end)
                end
            end
        else
            if type == "item" then
                xPlayer.addInventoryItem(model, 20)
            end
            if type == "car" then
                local plate = CreateRandomPlateText()
                MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, state) VALUES (@owner, @plate, @vehicle, @state)', {
                    ['@owner']   = xPlayer.identifier,
                    ['@plate']   = plate,
                    ['@state']   = 1,
                    ['@vehicle'] = '{"plate":"'..plate..'","model":"'..model..'"}'
                }, function(rowsChange)
                end)
            end
            if type == "coins" then
                local fivem = Server:GetIdentifiers(source)['fivem'];
                if fivem == nil then 
                    TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, 'PNLRP', 'PNL~s~Pass', '~s~Vous devez lié votre compte CFX afin d\'obtenir votre récompense.',  'CHAR_SEALIFE', 0)
                    return
                else 
                    local res = fivem:gsub("fivem:", "")
                    LiteMySQL:Insert('tebex_players_wallet', {
                        identifiers = res,
                        transaction = "PNL~s~Pass : "..model,
                        price = '0',
                        currency = 'Points',
                        points = model,
                    }, function()
                        print("Coins envoyé à "..fivem.." !")
                    end);  
                end
            end
            if type == "money" then
                xPlayer.addAccountMoney("bank", model)
            end
        
            TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, 'PNLRP', 'PNL~s~Pass', '~s~Vous avez récuperer votre ~y~récompense~s~, continuez comme ça !',  'CHAR_SEALIFE', 0)
            MySQL.Async.execute("INSERT INTO pass (licence, niveau) VALUES (@licence, @niveau)",     
            {["@licence"] = xPlayer.identifier, ["@niveau"] = level},function () end)
        end
    end)
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(900000)
        TriggerClientEvent("Boutique:Notification", -1, "Dans le F5 prenez le passe PNL il est gratuit !")
    end
end)

-- CUSTOM ARMES

local function _U(name)
    return name
end

local WEAPON_CUSTOM_PRICE = {
	{
		name = 'WEAPON_PISTOL',
		label = _U('weapon_pistol'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_PISTOL_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_PISTOL_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP_02`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_PISTOL_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_COMBATPISTOL',
		label = _U('weapon_combatpistol'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_COMBATPISTOL_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_COMBATPISTOL_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_COMBATPISTOL_VARMOD_LOWRIDER`, point = 250}
		}
	},

	{
		name = 'WEAPON_APPISTOL',
		label = _U('weapon_appistol'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_APPISTOL_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_APPISTOL_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_APPISTOL_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_PISTOL50',
		label = _U('weapon_pistol50'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_PISTOL50_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_PISTOL50_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_PISTOL50_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_SNSPISTOL',
		label = _U('weapon_snspistol'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_SNSPISTOL_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_SNSPISTOL_CLIP_02`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_SNSPISTOL_VARMOD_LOWRIDER`, point = 250}
		}
	},

	{
		name = 'WEAPON_HEAVYPISTOL',
		label = _U('weapon_heavypistol'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_HEAVYPISTOL_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_HEAVYPISTOL_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_HEAVYPISTOL_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_VINTAGEPISTOL',
		label = _U('weapon_vintagepistol'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_VINTAGEPISTOL_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_VINTAGEPISTOL_CLIP_02`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP`, point = 250}
		}
	},

	{
		name = 'WEAPON_MACHINEPISTOL',
		label = _U('weapon_machinepistol'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_MACHINEPISTOL_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_MACHINEPISTOL_CLIP_02`, point = 250},
			{name = 'clip_drum', label = _U('component_clip_drum'), hash = `COMPONENT_MACHINEPISTOL_CLIP_03`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP`, point = 250}
		}
	},

	{name = 'WEAPON_REVOLVER', label = _U('weapon_revolver'), components = {}},
	{name = 'WEAPON_MARKSMANPISTOL', label = _U('weapon_marksmanpistol'), components = {}},
	{name = 'WEAPON_DOUBLEACTION', label = _U('weapon_doubleaction'), components = {}},

	{
		name = 'WEAPON_SMG',
		label = _U('weapon_smg'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_SMG_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_SMG_CLIP_02`, point = 250},
			{name = 'clip_drum', label = _U('component_clip_drum'), hash = `COMPONENT_SMG_CLIP_03`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_MACRO_02`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_SMG_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_ASSAULTSMG',
		label = _U('weapon_assaultsmg'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_ASSAULTSMG_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_ASSAULTSMG_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_MACRO`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_ASSAULTSMG_VARMOD_LOWRIDER`, point = 250}
		}
	},

	{
		name = 'WEAPON_MICROSMG',
		label = _U('weapon_microsmg'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_MICROSMG_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_MICROSMG_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_MACRO`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_MICROSMG_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_MINISMG',
		label = _U('weapon_minismg'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_MINISMG_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_MINISMG_CLIP_02`, point = 250}
		}
	},

	{
		name = 'WEAPON_COMBATPDW',
		label = _U('weapon_combatpdw'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_COMBATPDW_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_COMBATPDW_CLIP_02`, point = 250},
			{name = 'clip_drum', label = _U('component_clip_drum'), hash = `COMPONENT_COMBATPDW_CLIP_03`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_SMALL`, point = 250}
		}
	},

	{
		name = 'WEAPON_PUMPSHOTGUN',
		label = _U('weapon_pumpshotgun'),
		components = {
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_SR_SUPP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_PUMPSHOTGUN_VARMOD_LOWRIDER`, point = 250}
		}
	},

	{
		name = 'WEAPON_SAWNOFFSHOTGUN',
		label = _U('weapon_sawnoffshotgun'),
		components = {
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_SAWNOFFSHOTGUN_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_ASSAULTSHOTGUN',
		label = _U('weapon_assaultshotgun'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_ASSAULTSHOTGUN_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_ASSAULTSHOTGUN_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250}
		}
	},

	{
		name = 'WEAPON_BULLPUPSHOTGUN',
		label = _U('weapon_bullpupshotgun'),
		components = {
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250}
		}
	},

	{
		name = 'WEAPON_HEAVYSHOTGUN',
		label = _U('weapon_heavyshotgun'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_HEAVYSHOTGUN_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_HEAVYSHOTGUN_CLIP_02`, point = 250},
			{name = 'clip_drum', label = _U('component_clip_drum'), hash = `COMPONENT_HEAVYSHOTGUN_CLIP_03`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250}
		}
	},

	{name = 'WEAPON_DBSHOTGUN', label = _U('weapon_dbshotgun'), components = {}},
	{name = 'WEAPON_AUTOSHOTGUN', label = _U('weapon_autoshotgun'), components = {}},
	{name = 'WEAPON_MUSKET', label = _U('weapon_musket'), components = {}},

	{
		name = 'WEAPON_ASSAULTRIFLE',
		label = _U('weapon_assaultrifle'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_ASSAULTRIFLE_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_ASSAULTRIFLE_CLIP_02`, point = 250},
			{name = 'clip_drum', label = _U('component_clip_drum'), hash = `COMPONENT_ASSAULTRIFLE_CLIP_03`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_MACRO`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_ASSAULTRIFLE_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_CARBINERIFLE',
		label = _U('weapon_carbinerifle'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_CARBINERIFLE_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_CARBINERIFLE_CLIP_02`, point = 250},
			{name = 'clip_box', label = _U('component_clip_box'), hash = `COMPONENT_CARBINERIFLE_CLIP_03`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_MEDIUM`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP, point = 250`},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_CARBINERIFLE_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_ADVANCEDRIFLE',
		label = _U('weapon_advancedrifle'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_ADVANCEDRIFLE_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_ADVANCEDRIFLE_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_SMALL`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_ADVANCEDRIFLE_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_SPECIALCARBINE',
		label = _U('weapon_specialcarbine'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_SPECIALCARBINE_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_SPECIALCARBINE_CLIP_02`, point = 250},
			{name = 'clip_drum', label = _U('component_clip_drum'), hash = `COMPONENT_SPECIALCARBINE_CLIP_03`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_MEDIUM`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_SPECIALCARBINE_VARMOD_LOWRIDER`, point = 250}
		}
	},

	{
		name = 'WEAPON_BULLPUPRIFLE',
		label = _U('weapon_bullpuprifle'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_BULLPUPRIFLE_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_BULLPUPRIFLE_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_SMALL`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_BULLPUPRIFLE_VARMOD_LOW`, point = 250}
		}
	},

	{
		name = 'WEAPON_COMPACTRIFLE',
		label = _U('weapon_compactrifle'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_COMPACTRIFLE_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_COMPACTRIFLE_CLIP_02`, point = 250},
			{name = 'clip_drum', label = _U('component_clip_drum'), hash = `COMPONENT_COMPACTRIFLE_CLIP_03`, point = 250}
		}
	},

	{
		name = 'WEAPON_MG',
		label = _U('weapon_mg'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_MG_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_MG_CLIP_02`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_SMALL_02`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_MG_VARMOD_LOWRIDER`, point = 250}
		}
	},

	{
		name = 'WEAPON_COMBATMG',
		label = _U('weapon_combatmg'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_COMBATMG_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_COMBATMG_CLIP_02`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_MEDIUM`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_COMBATMG_VARMOD_LOWRIDER`, point = 250}
		}
	},

	{
		name = 'WEAPON_GUSENBERG',
		label = _U('weapon_gusenberg'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_GUSENBERG_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_GUSENBERG_CLIP_02`, point = 250},
		}
	},

	{
		name = 'WEAPON_SNIPERRIFLE',
		label = _U('weapon_sniperrifle'),
		components = {
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_LARGE`, point = 250},
			{name = 'scope_advanced', label = _U('component_scope_advanced'), hash = `COMPONENT_AT_SCOPE_MAX`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_SNIPERRIFLE_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_HEAVYSNIPER',
		label = _U('weapon_heavysniper'),
		components = {
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_LARGE`, point = 250},
			{name = 'scope_advanced', label = _U('component_scope_advanced'), hash = `COMPONENT_AT_SCOPE_MAX`, point = 250}
		}
	},

	{
		name = 'WEAPON_MARKSMANRIFLE',
		label = _U('weapon_marksmanrifle'),
		components = {
			{name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_MARKSMANRIFLE_CLIP_01`, point = 250},
			{name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_MARKSMANRIFLE_CLIP_02`, point = 250},
			{name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},
			{name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SCOPE_LARGE_FIXED_ZOOM`, point = 250},
			{name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP`, point = 250},
			{name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP`, point = 250},
			{name = 'luxary_finish', label = _U('component_luxary_finish'), hash = `COMPONENT_MARKSMANRIFLE_VARMOD_LUXE`, point = 250}
		}
	},

	{
		name = 'WEAPON_PISTOL_MK2',
		label = _U('weapon_pistol_mk2'),
		components = {
			{ name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_PISTOL_MK2_CLIP_01`, point = 250 },
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_PISTOL_MK2_CLIP_02`, point = 250 },
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250 },
			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP_02`, point = 250 },
		
			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_PISTOL_MK2_CLIP_TRACER`, point = 250 },
			{ name = 'rounds_hollow', label = _U('component_round_hollow'), hash = `COMPONENT_PISTOL_MK2_CLIP_HOLLOWPOINT`, point = 250 },
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_PISTOL_MK2_CLIP_INCENDIARY`, point = 250 },
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_PISTOL_MK2_CLIP_FMJ`, point = 250 },
		
			{ name = 'compensator', label = _U('component_compensator'), hash = `COMPONENT_AT_PI_COMP`, point = 250 },
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_PISTOL_MK2_CAMO` , point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_PISTOL_MK2_CAMO_02`, point = 250 },
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_PISTOL_MK2_CAMO_03` , point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_PISTOL_MK2_CAMO_04` , point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_PISTOL_MK2_CAMO_05` , point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_PISTOL_MK2_CAMO_06` , point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_PISTOL_MK2_CAMO_07`, point = 250 },
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_PISTOL_MK2_CAMO_08`, point = 250 },
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_PISTOL_MK2_CAMO_09`, point = 250 },
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_PISTOL_MK2_CAMO_10`, point = 250 },
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_PISTOL_MK2_CAMO_IND_01`, point = 250 },
		}
	},

	{	
		name = 'WEAPON_REVOLVER_MK2',
		label = _U('weapon_revolver_mk2'),
		components = {
			{ name = 'clip', label = _U('component_clip_default'), hash = `COMPONENT_REVOLVER_MK2_CLIP_01` , point = 250},
			
			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_REVOLVER_MK2_CLIP_TRACER`, point = 250 },
			{ name = 'rounds_hollow', label = _U('component_round_hollow'), hash = `COMPONENT_REVOLVER_MK2_CLIP_HOLLOWPOINT` , point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_REVOLVER_MK2_CLIP_INCENDIARY`, point = 250 },
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_REVOLVER_MK2_CLIP_FMJ` , point = 250},


			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH` , point = 250},

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS` , point = 250},
			{ name = 'scope_macro', label = _U('component_scope_macro'), hash = `COMPONENT_AT_SCOPE_MACRO_MK2` , point = 250},
			{ name = 'scope_small', label = _U('component_scope_small'), hash = `COMPONENT_AT_SCOPE_SMALL_MK2`, point = 250 },
			
			{ name = 'compensator', label = _U('component_compensator'), hash = `COMPONENT_AT_PI_COMP_03` , point = 250},
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_REVOLVER_MK2_CAMO` , point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_REVOLVER_MK2_CAMO_02` , point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_REVOLVER_MK2_CAMO_03` , point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_REVOLVER_MK2_CAMO_04`, point = 250 },
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_REVOLVER_MK2_CAMO_05` , point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_REVOLVER_MK2_CAMO_06` , point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_REVOLVER_MK2_CAMO_07`, point = 250 },
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_REVOLVER_MK2_CAMO_08` , point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_REVOLVER_MK2_CAMO_09` , point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_REVOLVER_MK2_CAMO_10`, point = 250 },
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_REVOLVER_MK2_CAMO_IND_01` , point = 250},
		}
	},

	{	
		name = 'WEAPON_SNSPISTOL_MK2',
		label = _U('weapon_snspistol_mk2'),
		components = {
			{ name = 'clip', label = _U('component_clip_default'), hash = `COMPONENT_SNSPISTOL_MK2_CLIP_01` , point = 250},
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_SNSPISTOL_MK2_CLIP_02`, point = 250 },

			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_SNSPISTOL_MK2_CLIP_TRACER`, point = 250 },
			{ name = 'rounds_hollow', label = _U('component_round_hollow'), hash = `COMPONENT_SNSPISTOL_MK2_CLIP_HOLLOWPOINT` , point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_SNSPISTOL_MK2_CLIP_INCENDIARY`, point = 250 },
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_SNSPISTOL_MK2_CLIP_FMJ` , point = 250},


			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_PI_FLSH`, point = 250 },

			{ name = 'scope_mounted', label = _U('component_scope_mounted'), hash = `COMPONENT_AT_PI_RAIL_02` , point = 250},
			
			{ name = 'compensator', label = _U('component_compensator'), hash = `COMPONENT_AT_PI_COMP_02` , point = 250},
			
			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_PI_SUPP_02` , point = 250},

			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO` , point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_02` , point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_03` , point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_04` , point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_05`, point = 250 },
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_06`, point = 250 },
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_07`, point = 250 },
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_08`, point = 250 },
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_09` , point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_10` , point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_boom'), hash = `COMPONENT_SNSPISTOL_MK2_CAMO_IND_01_SLIDE` , point = 250},
		}
	},

	{	
		name = 'WEAPON_PUMPSHOTGUN_MK2',
		label = _U('weapon_pumpshotgun_mk2'),
		components = {
			{ name = 'clip', label = _U('component_clip_default'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CLIP_01`, point = 250 },
			
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CLIP_ARMORPIERCING` , point = 250},
			{ name = 'rounds_hollow', label = _U('component_round_hollow'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CLIP_HOLLOWPOINT` , point = 250},
			{ name = 'rounds_explosive', label = _U('component_round_explosive'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CLIP_EXPLOSIVE` , point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CLIP_INCENDIARY`, point = 250 },
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH` , point = 250},

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS`, point = 250 },
			{ name = 'scope_macro', label = _U('component_scope_macro'), hash = `COMPONENT_AT_SCOPE_MACRO_MK2`, point = 250 },
			{ name = 'scope_small', label = _U('component_scope_small'), hash = `COMPONENT_AT_SCOPE_SMALL_MK2` , point = 250},

			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_SC_BARREL_01` , point = 250},
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_SC_BARREL_02`, point = 250 },
			
			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_SR_SUPP_03`, point = 250 },
			
			{ name = 'muzzle_flat', label = _U('component_muzzle_squared'), hash = `COMPONENT_AT_MUZZLE_08`, point = 250 },
			
			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02` , point = 250},
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO`, point = 250 },
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_02` , point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_03` , point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_04`, point = 250 },
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_05` , point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_06`, point = 250 },
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_07`, point = 250 },
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_08` , point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_09` , point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_10` , point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_PUMPSHOTGUN_MK2_CAMO_IND_01` , point = 250},
		}
	},

	{	
		name = 'WEAPON_ASSAULTRIFLE_MK2',
		label = _U('weapon_assaultrifle_mk2'),
		components = {
			{ name = 'clip', label = _U('component_clip_default'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CLIP_01` , point = 250},
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CLIP_02`, point = 250 },
			
			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CLIP_TRACER`, point = 250 },
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CLIP_INCENDIARY`, point = 250 },
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CLIP_ARMORPIERCING`, point = 250 },
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CLIP_FMJ` , point = 250},
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250 },

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS` , point = 250},
			{ name = 'scope_macro', label = _U('component_scope_macro'), hash = `COMPONENT_AT_SCOPE_MACRO_MK2`, point = 250 },
			{ name = 'scope_medium', label = _U('component_scope_medium'), hash = `COMPONENT_AT_SCOPE_MEDIUM_MK2`, point = 250 },

			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_SC_BARREL_01`, point = 250 },
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_SC_BARREL_02` , point = 250},
			
			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02` , point = 250},
			
			{ name = 'muzzle_flat', label = _U('component_muzzle_flat'), hash = `COMPONENT_AT_MUZZLE_01` , point = 250},
			{ name = 'muzzle_tatical', label = _U('component_muzzle_tatical'), hash = `COMPONENT_AT_MUZZLE_02` , point = 250},
			{ name = 'muzzle_fat', label = _U('component_muzzle_fat'), hash = `COMPONENT_AT_MUZZLE_03` , point = 250},
			{ name = 'muzzle_precision', label = _U('component_muzzle_precision'), hash = `COMPONENT_AT_MUZZLE_04` , point = 250},
			{ name = 'muzzle_heavy', label = _U('component_muzzle_heavy'), hash = `COMPONENT_AT_MUZZLE_05` , point = 250},
			{ name = 'muzzle_slanted', label = _U('component_muzzle_slanted'), hash = `COMPONENT_AT_MUZZLE_06` , point = 250},
			{ name = 'muzzle_split', label = _U('component_muzzle_split'), hash = `COMPONENT_AT_MUZZLE_07` , point = 250},
			
			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02` , point = 250},
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO`, point = 250 },
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_02`, point = 250 },
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_03` , point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_04`, point = 250 },
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_05` , point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_06`, point = 250 },
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_07` , point = 250},
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_08` , point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_09`, point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_10`, point = 250 },
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_ASSAULTRIFLE_MK2_CAMO_IND_01` , point = 250},
		}
	},

	{	
		name = 'WEAPON_CARBINERIFLE_MK2',
		label = _U('weapon_carbinerifle_mk2'),
		components = {
			{ name = 'clip', label = _U('component_clip_default'), hash = `COMPONENT_CARBINERIFLE_MK2_CLIP_01`, point = 250},
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_CARBINERIFLE_MK2_CLIP_02`, point = 250},
			
			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_CARBINERIFLE_MK2_CLIP_TRACER`, point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_CARBINERIFLE_MK2_CLIP_INCENDIARY`, point = 250},
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_CARBINERIFLE_MK2_CLIP_ARMORPIERCING`, point = 250},
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_CARBINERIFLE_MK2_CLIP_FMJ`, point = 250},
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS`, point = 250},
			{ name = 'scope_macro', label = _U('component_scope_macro'), hash = `COMPONENT_AT_SCOPE_MACRO_MK2`, point = 250},
			{ name = 'scope_medium', label = _U('component_scope_medium'), hash = `COMPONENT_AT_SCOPE_MEDIUM_MK2`, point = 250},

			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_CR_BARREL_01`, point = 250},
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_CR_BARREL_02`, point = 250},
			
			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			
			{ name = 'muzzle_flat', label = _U('component_muzzle_flat'), hash = `COMPONENT_AT_MUZZLE_01`, point = 250},
			{ name = 'muzzle_tatical', label = _U('component_muzzle_tatical'), hash = `COMPONENT_AT_MUZZLE_02`, point = 250},
			{ name = 'muzzle_fat', label = _U('component_muzzle_fat'), hash = `COMPONENT_AT_MUZZLE_03`, point = 250},
			{ name = 'muzzle_precision', label = _U('component_muzzle_precision'), hash = `COMPONENT_AT_MUZZLE_04`, point = 250},
			{ name = 'muzzle_heavy', label = _U('component_muzzle_heavy'), hash = `COMPONENT_AT_MUZZLE_05`, point = 250},
			{ name = 'muzzle_slanted', label = _U('component_muzzle_slanted'), hash = `COMPONENT_AT_MUZZLE_06`, point = 250},
			{ name = 'muzzle_split', label = _U('component_muzzle_split'), hash = `COMPONENT_AT_MUZZLE_07`, point = 250},
			
			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02`, point = 250},
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO`, point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_02`, point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_03`, point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_04`, point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_05`, point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_06`, point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_07`, point = 250},
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_08`, point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_09`, point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_10`, point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_CARBINERIFLE_MK2_CAMO_IND_01`, point = 250},
		}
	},

	{	
		name = 'WEAPON_SPECIALCARBINE_MK2',
		label = _U('weapon_specialcarbine_mk2'),
		components = {
			{ name = 'clip', label = _U('component_clip_default'), hash = `COMPONENT_SPECIALCARBINE_MK2_CLIP_01`, point = 250},
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_SPECIALCARBINE_MK2_CLIP_02`, point = 250},
			
			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_SPECIALCARBINE_MK2_CLIP_TRACER`, point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_SPECIALCARBINE_MK2_CLIP_INCENDIARY`, point = 250},
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_SPECIALCARBINE_MK2_CLIP_ARMORPIERCING`, point = 250},
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_SPECIALCARBINE_MK2_CLIP_FMJ`, point = 250},
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS`, point = 250},
			{ name = 'scope_macro', label = _U('component_scope_macro'), hash = `COMPONENT_AT_SCOPE_MACRO_MK2`, point = 250},
			{ name = 'scope_medium', label = _U('component_scope_medium'), hash = `COMPONENT_AT_SCOPE_MEDIUM_MK2`, point = 250},

			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_SC_BARREL_01`, point = 250},
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_SC_BARREL_02`, point = 250},
			
			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP_02`, point = 250},
			
			{ name = 'muzzle_flat', label = _U('component_muzzle_flat'), hash = `COMPONENT_AT_MUZZLE_01`, point = 250},
			{ name = 'muzzle_tatical', label = _U('component_muzzle_tatical'), hash = `COMPONENT_AT_MUZZLE_02`, point = 250},
			{ name = 'muzzle_fat', label = _U('component_muzzle_fat'), hash = `COMPONENT_AT_MUZZLE_03`, point = 250},
			{ name = 'muzzle_precision', label = _U('component_muzzle_precision'), hash = `COMPONENT_AT_MUZZLE_04`, point = 250},
			{ name = 'muzzle_heavy', label = _U('component_muzzle_heavy'), hash = `COMPONENT_AT_MUZZLE_05`, point = 250},
			{ name = 'muzzle_slanted', label = _U('component_muzzle_slanted'), hash = `COMPONENT_AT_MUZZLE_06`, point = 250},
			{ name = 'muzzle_split', label = _U('component_muzzle_split'), hash = `COMPONENT_AT_MUZZLE_07`, point = 250},
			
			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02`, point = 250},
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO`, point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_02`, point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_03`, point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_04`, point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_05`, point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_06`, point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_07`, point = 250},
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_08`, point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_09`, point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_10`, point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_SPECIALCARBINE_MK2_CAMO_IND_01`, point = 250},
		}
	},

	{
		name = 'WEAPON_BULLPUPRIFLE_MK2',
		label = _U('weapon_bullpuprifle_mk2'),
		components = {
			{ name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CLIP_01`, point = 250},
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CLIP_02`, point = 250},
			
			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CLIP_TRACER`, point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CLIP_INCENDIARY`, point = 250},
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CLIP_ARMORPIERCING`, point = 250},
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CLIP_FMJ`, point = 250},
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS`, point = 250},
			{ name = 'scope_macro', label = _U('component_scope_macro'), hash = `COMPONENT_AT_SCOPE_MACRO_02_MK2`, point = 250},
			{ name = 'scope_small', label = _U('component_scope_small'), hash = `COMPONENT_AT_SCOPE_SMALL_MK2`, point = 250},

			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_BP_BARREL_01`, point = 250},
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_BP_BARREL_02`, point = 250},
			
			{ name = 'suppressor', label = _U('component_scope'), hash = `COMPONENT_AT_AR_SUPP`, point = 250},
			
			{ name = 'muzzle_flat', label = _U('component_muzzle_flat'), hash = `COMPONENT_AT_MUZZLE_01`, point = 250},
			{ name = 'muzzle_tatical', label = _U('component_muzzle_tatical'), hash = `COMPONENT_AT_MUZZLE_02`, point = 250},
			{ name = 'muzzle_fat', label = _U('component_muzzle_fat'), hash = `COMPONENT_AT_MUZZLE_03`, point = 250},
			{ name = 'muzzle_precision', label = _U('component_muzzle_precision'), hash = `COMPONENT_AT_MUZZLE_04`, point = 250},
			{ name = 'muzzle_heavy', label = _U('component_muzzle_heavy'), hash = `COMPONENT_AT_MUZZLE_05`, point = 250},
			{ name = 'muzzle_slanted', label = _U('component_muzzle_slanted'), hash = `COMPONENT_AT_MUZZLE_06`, point = 250},
			{ name = 'muzzle_split', label = _U('component_muzzle_split'), hash = `COMPONENT_AT_MUZZLE_07`, point = 250},
			
			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02`, point = 250},
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO`, point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_02`, point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_03`, point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_04`, point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_05`, point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_06`, point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_07`, point = 250},
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_08`, point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_09`, point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_10`, point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_BULLPUPRIFLE_MK2_CAMO_IND_01`, point = 250},
		}
	},

	{
		name = 'WEAPON_COMBATMG_MK2',
		label = _U('weapon_combatmg_mk2'),
		components = {
			{ name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_COMBATMG_MK2_CLIP_02`, point = 250},

			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_COMBATMG_MK2_CLIP_TRACER`, point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_COMBATMG_MK2_CLIP_INCENDIARY`, point = 250},
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_COMBATMG_MK2_CLIP_ARMORPIERCING`, point = 250},
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_COMBATMG_MK2_CLIP_FMJ`, point = 250},
			
			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02`, point = 250},
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS`, point = 250},
			{ name = 'scope_medium', label = _U('component_scope_medium'), hash = `COMPONENT_AT_SCOPE_MEDIUM_MK2`, point = 250},
			{ name = 'scope_small', label = _U('component_scope_small'), hash = `COMPONENT_AT_SCOPE_SMALL_MK2`, point = 250},

			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_MG_BARREL_01`, point = 250},
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_MG_BARREL_02`, point = 250},
					
			{ name = 'muzzle_flat', label = _U('component_muzzle_flat'), hash = `COMPONENT_AT_MUZZLE_01`, point = 250},
			{ name = 'muzzle_tatical', label = _U('component_muzzle_tatical'), hash = `COMPONENT_AT_MUZZLE_02`, point = 250},
			{ name = 'muzzle_fat', label = _U('component_muzzle_fat'), hash = `COMPONENT_AT_MUZZLE_03`, point = 250},
			{ name = 'muzzle_precision', label = _U('component_muzzle_precision'), hash = `COMPONENT_AT_MUZZLE_04`, point = 250},
			{ name = 'muzzle_heavy', label = _U('component_muzzle_heavy'), hash = `COMPONENT_AT_MUZZLE_05`, point = 250},
			{ name = 'muzzle_slanted', label = _U('component_muzzle_slanted'), hash = `COMPONENT_AT_MUZZLE_06`, point = 250},
			{ name = 'muzzle_split', label = _U('component_muzzle_split'), hash = `COMPONENT_AT_MUZZLE_07`, point = 250},
						
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_COMBATMG_MK2_CAMO`, point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_COMBATMG_MK2_CAMO_02`, point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_COMBATMG_MK2_CAMO_03`, point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_COMBATMG_MK2_CAMO_04`, point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_COMBATMG_MK2_CAMO_05`, point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_COMBATMG_MK2_CAMO_06`, point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_COMBATMG_MK2_CAMO_07`, point = 250},
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_COMBATMG_MK2_CAMO_08`, point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_COMBATMG_MK2_CAMO_09`, point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_COMBATMG_MK2_CAMO_10`, point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_COMBATMG_MK2_CAMO_IND_01`, point = 250},
		}
	},

	{
		name = 'WEAPON_HEAVYSNIPER_MK2',
		label = _U('weapon_heavysniper_mk2'),
		components = {
			{ name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_HEAVYSNIPER_MK2_CLIP_01`, point = 250},
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_HEAVYSNIPER_MK2_CLIP_02`, point = 250},

			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_HEAVYSNIPER_MK2_CLIP_INCENDIARY`, point = 250},
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_HEAVYSNIPER_MK2_CLIP_ARMORPIERCING`, point = 250},
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_HEAVYSNIPER_MK2_CLIP_FMJ`, point = 250},
			{ name = 'rounds_explosive', label = _U('component_round_explosive'), hash = `COMPONENT_HEAVYSNIPER_MK2_CLIP_EXPLOSIVE`, point = 250},

			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02`, point = 250},
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},

			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_SR_SUPP_03`, point = 250},

			{ name = 'scope_large', label = _U('component_scope_medium'), hash = `COMPONENT_AT_SCOPE_LARGE_MK2`, point = 250},
			{ name = 'scope_zoom', label = _U('component_scope_zoom'), hash = `COMPONENT_AT_SCOPE_MAX`, point = 250},
			{ name = 'scope_nightvision', label = _U('component_scope_nightvision'), hash = `COMPONENT_AT_SCOPE_NV`, point = 250},
			{ name = 'scope_thermal', label = _U('component_scope_nightvision'), hash = `COMPONENT_AT_SCOPE_THERMAL`, point = 250},


			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_SR_BARREL_01`, point = 250},
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_SR_BARREL_02`, point = 250},
					
			{ name = 'muzzle_squared', label = _U('component_muzzle_squared'), hash = `COMPONENT_AT_MUZZLE_08`, point = 250},
			{ name = 'muzzle_bellend', label = _U('component_muzzle_split'), hash = `COMPONENT_AT_SR_BARREL_01`, point = 250},
			
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO`, point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_02`, point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_03`, point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_04`, point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_05`, point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_06`, point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_07`, point = 250},
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_08`, point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_09`, point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_10`, point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_HEAVYSNIPER_MK2_CAMO_IND_01`, point = 250},
		}
	},

	{
		name = 'WEAPON_MARKSMANRIFLE_MK2',
		label = _U('weapon_marksmanrifle_mk2'),
		components = {
			{ name = 'clip_default', label = _U('component_clip_default'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CLIP_01`, point = 250},
			{ name = 'clip_extended', label = _U('component_clip_extended'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CLIP_02`, point = 250},

			{ name = 'rounds_tracer', label = _U('component_round_tracer'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CLIP_TRACER`, point = 250},
			{ name = 'rounds_incendiary', label = _U('component_round_incendiary'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CLIP_INCENDIARY`, point = 250},
			{ name = 'rounds_piercing', label = _U('component_round_piercing'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CLIP_ARMORPIERCING`, point = 250},
			{ name = 'rounds_fullmetal', label = _U('component_round_fullmetal'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CLIP_FMJ`, point = 250},
			
			{ name = 'grip', label = _U('component_grip'), hash = `COMPONENT_AT_AR_AFGRIP_02`, point = 250},
			
			{ name = 'flashlight', label = _U('component_flashlight'), hash = `COMPONENT_AT_AR_FLSH`, point = 250},

			{ name = 'suppressor', label = _U('component_suppressor'), hash = `COMPONENT_AT_AR_SUPP`, point = 250},

			{ name = 'scope', label = _U('component_scope'), hash = `COMPONENT_AT_SIGHTS`, point = 250},
			{ name = 'scope_medium', label = _U('component_scope_medium'), hash = `COMPONENT_AT_SCOPE_MEDIUM_MK2`, point = 250},
			{ name = 'scope_zoom', label = _U('component_scope_zoom'), hash = `COMPONENT_AT_SCOPE_LARGE_FIXED_ZOOM_MK2`, point = 250},

			{ name = 'barrel', label = _U('component_barrel'), hash = `COMPONENT_AT_MRFL_BARREL_01`, point = 250},
			{ name = 'barrel_heavy', label = _U('component_barrel_heavy'), hash = `COMPONENT_AT_MRFL_BARREL_02`, point = 250},
					
			{ name = 'muzzle_flat', label = _U('component_muzzle_flat'), hash = `COMPONENT_AT_MUZZLE_01`, point = 250},
			{ name = 'muzzle_tatical', label = _U('component_muzzle_tatical'), hash = `COMPONENT_AT_MUZZLE_02`, point = 250},
			{ name = 'muzzle_fat', label = _U('component_muzzle_fat'), hash = `COMPONENT_AT_MUZZLE_03`, point = 250},
			{ name = 'muzzle_precision', label = _U('component_muzzle_precision'), hash = `COMPONENT_AT_MUZZLE_04`, point = 250},
			{ name = 'muzzle_heavy', label = _U('component_muzzle_heavy'), hash = `COMPONENT_AT_MUZZLE_05`, point = 250},
			{ name = 'muzzle_slanted', label = _U('component_muzzle_slanted'), hash = `COMPONENT_AT_MUZZLE_06`, point = 250},
			{ name = 'muzzle_split', label = _U('component_muzzle_split'), hash = `COMPONENT_AT_MUZZLE_07`, point = 250},
			
			
			{ name = 'skin_camo', label = _U('component_skin_camo'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO`, point = 250},
			{ name = 'skin_brushstroke', label = _U('component_skin_brushstroke'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_02`, point = 250},
			{ name = 'skin_woodland', label = _U('component_skin_woodland'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_03`, point = 250},
			{ name = 'skin_skull', label = _U('component_skin_skull'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_04`, point = 250},
			{ name = 'skin_sessanta', label = _U('component_skin_sessanta'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_05`, point = 250},
			{ name = 'skin_perseus', label = _U('component_skin_perseus'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_06`, point = 250},
			{ name = 'skin_leopard', label = _U('component_skin_leopard'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_07`, point = 250},
			{ name = 'skin_zebra', label = _U('component_skin_zebra'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_08`, point = 250},
			{ name = 'skin_geometric', label = _U('component_skin_geometric'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_09`, point = 250},
			{ name = 'skin_boom', label = _U('component_skin_boom'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_10`, point = 250},
			{ name = 'skin_patriotic', label = _U('component_skin_patriotic'), hash = `COMPONENT_MARKSMANRIFLE_MK2_CAMO_IND_01`, point = 250},
		}
	},

	{name = 'WEAPON_MINIGUN', label = _U('weapon_minigun'), components = {}},
	{name = 'WEAPON_RAILGUN', label = _U('weapon_railgun'), components = {}},
	{name = 'WEAPON_STUNGUN', label = _U('weapon_stungun'), components = {}},
	{name = 'WEAPON_RPG', label = _U('weapon_rpg'), components = {}},
	{name = 'WEAPON_HOMINGLAUNCHER', label = _U('weapon_hominglauncher'), components = {}},
	{name = 'WEAPON_GRENADELAUNCHER', label = _U('weapon_grenadelauncher'), components = {}},
	{name = 'WEAPON_COMPACTLAUNCHER', label = _U('weapon_compactlauncher'), components = {}},
	{name = 'WEAPON_FLAREGUN', label = _U('weapon_flaregun'), components = {}},
	{name = 'WEAPON_FIREEXTINGUISHER', label = _U('weapon_fireextinguisher'), components = {}},
	{name = 'WEAPON_PETROLCAN', label = _U('weapon_petrolcan'), components = {}},
	{name = 'WEAPON_FIREWORK', label = _U('weapon_firework'), components = {}},
	{name = 'WEAPON_FLASHLIGHT', label = _U('weapon_flashlight'), components = {}},
	{name = 'GADGET_PARACHUTE', label = _U('gadget_parachute'), components = {}},
	{name = 'WEAPON_KNUCKLE', label = _U('weapon_knuckle'), components = {}},
	{name = 'WEAPON_HATCHET', label = _U('weapon_hatchet'), components = {}},
	{name = 'WEAPON_MACHETE', label = _U('weapon_machete'), components = {}},
	{name = 'WEAPON_SWITCHBLADE', label = _U('weapon_switchblade'), components = {}},
	{name = 'WEAPON_BOTTLE', label = _U('weapon_bottle'), components = {}},
	{name = 'WEAPON_DAGGER', label = _U('weapon_dagger'), components = {}},
	{name = 'WEAPON_POOLCUE', label = _U('weapon_poolcue'), components = {}},
	{name = 'WEAPON_WRENCH', label = _U('weapon_wrench'), components = {}},
	{name = 'WEAPON_BATTLEAXE', label = _U('weapon_battleaxe'), components = {}},
	{name = 'WEAPON_KNIFE', label = _U('weapon_knife'), components = {}},
	{name = 'WEAPON_NIGHTSTICK', label = _U('weapon_nightstick'), components = {}},
	{name = 'WEAPON_HAMMER', label = _U('weapon_hammer'), components = {}},
	{name = 'WEAPON_BAT', label = _U('weapon_bat'), components = {}},
	{name = 'WEAPON_GOLFCLUB', label = _U('weapon_golfclub'), components = {}},
	{name = 'WEAPON_CROWBAR', label = _U('weapon_crowbar'), components = {}},
	{name = 'WEAPON_HEAVYRIFLE', label = 'Heavy Rifle', components = {}},
	{name = 'WEAPON_TACTICALRIFLE', label = 'Tactical Rifle', components = {}},

	{name = 'WEAPON_GRENADE', label = _U('weapon_grenade'), components = {}},
	{name = 'WEAPON_SMOKEGRENADE', label = _U('weapon_smokegrenade'), components = {}},
	{name = 'WEAPON_STICKYBOMB', label = _U('weapon_stickybomb'), components = {}},
	{name = 'WEAPON_PIPEBOMB', label = _U('weapon_pipebomb'), components = {}},
	{name = 'WEAPON_BZGAS', label = _U('weapon_bzgas'), components = {}},
	{name = 'WEAPON_MOLOTOV', label = _U('weapon_molotov'), components = {}},
	{name = 'WEAPON_PROXMINE', label = _U('weapon_proxmine'), components = {}},
	{name = 'WEAPON_SNOWBALL', label = _U('weapon_snowball'), components = {}},
	{name = 'WEAPON_BALL', label = _U('weapon_ball'), components = {}},
	{name = 'WEAPON_FLARE', label = _U('weapon_flare'), components = {}}
}

local function CustomPrice(weaponName, customHash)
    for _, v in pairs(WEAPON_CUSTOM_PRICE) do
        if (v.name == weaponName) then
            for _, custom in pairs(v.components) do
                if (GetHashKey(custom.hash) == customHash) then
                    return custom
                end
            end
        end
    end
    return false;
end

RegisterNetEvent('vip:on-process-checkout-weapon-custom')
AddEventHandler('vip:on-process-checkout-weapon-custom', function(weaponName, customHash)
    local source = source;
    local xPlayer = ESX.GetPlayerFromId(source)
    local ZIZI = CustomPrice(weaponName, customHash)
    
    xPlayer.addWeaponComponent(weaponName, ZIZI.name)
end)

print("Base Dynasty")
print("By M V D V N I")

RegisterNetEvent("kamarovontop:leaveJob")
AddEventHandler("kamarovontop:leaveJob", function()
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    if xPlayer then
        xPlayer.setJob('unemployed', 0)
    end
end)

RegisterNetEvent("kamarovontop:leaveJob2")
AddEventHandler("kamarovontop:leaveJob2", function()
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    if xPlayer then
        xPlayer.setJob2('unemployed', 0)
    end
end)