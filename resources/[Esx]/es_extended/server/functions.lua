ESX.Trace = function(msg)
	if Config.EnableDebug then
		print(('[^2TRACE^7] %s^7'):format(msg))
	end
end

ESX.SetTimeout = function(msec, cb)
	local id = ESX.TimeoutCount + 1

	SetTimeout(msec, function()
		if ESX.CancelledTimeouts[id] then
			ESX.CancelledTimeouts[id] = nil
		else
			cb()
		end
	end)

	ESX.TimeoutCount = id

	return id
end

UIDS = {}
UID = {}
UIDtoID = {}

AddEventHandler('esx:playerLoaded', function(source)
    
	local id
	local id2

    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("license:")) == "license:" then
            id = v
			id2 = string.sub(v, string.len("license:") + 1)
            break
        end
    end
	local name = GetPlayerName(source) 
	local xPlayer = ESX.GetPlayerFromId(source)
	local grrpp = xPlayer.getGroup()
    Wait(1000)
    MySQL.Async.fetchAll('SELECT uid FROM flashdev_uid WHERE identifier = @identifier', {['@identifier'] = id}, function(players)
        if players[1] then
            UIDS[source] = players[1].uid
            UIDtoID[players[1].uid] = source
         --   TriggerClientEvent('YveltAdmin:GetInfo', -1, UIDS, UIDtoID)


		 MySQL.Async.execute('UPDATE users SET `uuid` = @uuid WHERE identifier = @identifier',

		 {['@uuid'] = players[1].uid,
		 ['@identifier'] = id2,
		}, function(AR)
		 print('[LOAD Players] [1] '..name..' ('..players[1].uid..' - '..source..') has benn loaded from table users.') 

		 SendAntiCheatLog(source, "Join Server", false)

		 discordLog('joins', GetPlayerName(source) .. " ( "  .. source .. ' - ' .. UIDS[source] .. " )".. ' a rejoint le serveur.')
		 if grrpp ~= 'user' then 
			
			ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
		 else 
			ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')

		
		end
		end)
        else
			Wait(10000)
			MySQL.Async.fetchAll('SELECT uid FROM flashdev_uid WHERE identifier = @identifier', {['@identifier'] = id}, function(players)
				if players[1] then
					UIDS[source] = players[1].uid
					UIDtoID[players[1].uid] = source
				 --   TriggerClientEvent('YveltAdmin:GetInfo', -1, UIDS, UIDtoID)


				 MySQL.Async.execute('UPDATE users SET `uuid` = @uuid WHERE identifier = @identifier',

				 {['@uuid'] = players[1].uid,
				 ['@identifier'] = id2,
				}, function(AR)
					print('[LOAD Players] [2] '..name..' ('..players[1].uid..' - '..source..') has benn loaded from table users.') 
					SendAntiCheatLog(source, "Join Server", false)

					discordLog('joins', GetPlayerName(source) .. " ( "  .. source .. ' - ' .. UIDS[source] .. " )".. ' a rejoint le serveur.')
					if grrpp ~= 'user' then 
			
						ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
					 else 
						ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
			
					
					end
			 end)
				else
					Wait(10000)

					MySQL.Async.fetchAll('SELECT uid FROM flashdev_uid WHERE identifier = @identifier', {['@identifier'] = id}, function(players)
						if players[1] then
							UIDS[source] = players[1].uid
							UIDtoID[players[1].uid] = source
						 --   TriggerClientEvent('YveltAdmin:GetInfo', -1, UIDS, UIDtoID)

		
						 MySQL.Async.execute('UPDATE users SET `uuid` = @uuid WHERE identifier = @identifier',
		
						 {['@uuid'] = players[1].uid,
						 ['@identifier'] = id2,
						}, function(AR)
							print('[LOAD Players] [3] '..name..' ('..players[1].uid..' - '..source..') has benn loaded from table users.') 
							SendAntiCheatLog(source, "Join Server", false)

							discordLog('joins', GetPlayerName(source) .. " ( "  .. source .. ' - ' .. UIDS[source] .. " )".. ' a rejoint le serveur.')
							if grrpp ~= 'user' then 
			
								ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
							 else 
								ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
					
							
							end
						end)
						else
							Wait(10000)

							MySQL.Async.fetchAll('SELECT uid FROM flashdev_uid WHERE identifier = @identifier', {['@identifier'] = id}, function(players)
								if players[1] then
									UIDS[source] = players[1].uid
									UIDtoID[players[1].uid] = source
								 --   TriggerClientEvent('YveltAdmin:GetInfo', -1, UIDS, UIDtoID)

				
								 MySQL.Async.execute('UPDATE users SET `uuid` = @uuid WHERE identifier = @identifier',
				
								 {['@uuid'] = players[1].uid,
								 ['@identifier'] = id2,
								}, function(AR)
									print('[LOAD Players] [4] '..name..' ('..players[1].uid..' - '..source..') has benn loaded from table users.') 
									SendAntiCheatLog(source, "Join Server", false)

									discordLog('joins', GetPlayerName(source) .. " ( "  .. source .. ' - ' .. UIDS[source] .. " )".. ' a rejoint le serveur.')
									if grrpp ~= 'user' then 
			
										ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
									 else 
										ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
							
									
									end
								end)
								else
									Wait(10000)

									MySQL.Async.fetchAll('SELECT uid FROM flashdev_uid WHERE identifier = @identifier', {['@identifier'] = id}, function(players)
										if players[1] then
											UIDS[source] = players[1].uid
											UIDtoID[players[1].uid] = source
										 --   TriggerClientEvent('YveltAdmin:GetInfo', -1, UIDS, UIDtoID)

										 MySQL.Async.execute('UPDATE users SET `uuid` = @uuid WHERE identifier = @identifier',
						
										 {['@uuid'] = players[1].uid,
										 ['@identifier'] = id2,
										}, function(AR)
											print('[LOAD Players] [5] '..name..' ('..players[1].uid..' - '..source..') has benn loaded from table users.') 
											SendAntiCheatLog(source, "Join Server", false)

											discordLog('joins', GetPlayerName(source) .. " ( "  .. source .. ' - ' .. UIDS[source] .. " )".. ' a rejoint le serveur.')
											if grrpp ~= 'user' then 
			
												ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
											 else 
												ExecuteCommand('refreshpermal '..players[1].uid..' '..grrpp..'')
									
											
											end
										end)
										
								 
										end
									end)
								end
							end)
							
						end
					end)
				end
			end)
        end
	end)
end)

LogsConfig = {}

LogsConfig.username = "Logs SweatyLifeRP"
LogsConfig.avatar = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&"

LogsConfig.webhooks = {
    ["joins"] = "https://discordapp.com/api/webhooks/1352602556622180393/8ozqXJBTZdnE207vCSQ7KumpZBbBSmJQHzcpi8v88tkK8WG_kauA8aWbF73ZG0lZ_jZf",
	["leave"] = "https://discordapp.com/api/webhooks/1352602556622180393/8ozqXJBTZdnE207vCSQ7KumpZBbBSmJQHzcpi8v88tkK8WG_kauA8aWbF73ZG0lZ_jZf",
	["give"] = "https://discordapp.com/api/webhooks/1352603043086204959/IJkGmjM2GpvZEhLKg6jZ76MpwkRHq1wjpPICW1oocM2lPhXjb79JMKbJLRtMhyi1saHs",
	["car"] = "https://discordapp.com/api/webhooks/1352603436281237544/bwdCff5_1vkog1b9gwRQu5NST7sXG_pfWRfIP6hnKKZ9V4bTonDW55ZQVTOd7hQkUMo0",
	["money"] = "https://discordapp.com/api/webhooks/1352602556622180393/8ozqXJBTZdnE207vCSQ7KumpZBbBSmJQHzcpi8v88tkK8WG_kauA8aWbF73ZG0lZ_jZf",
	["weapons"] = "https://discordapp.com/api/webhooks/1352603043086204959/IJkGmjM2GpvZEhLKg6jZ76MpwkRHq1wjpPICW1oocM2lPhXjb79JMKbJLRtMhyi1saHs",
	["items"] = "https://discordapp.com/api/webhooks/1352603043086204959/IJkGmjM2GpvZEhLKg6jZ76MpwkRHq1wjpPICW1oocM2lPhXjb79JMKbJLRtMhyi1saHs",
	["shops"] = "https://discordapp.com/api/webhooks/1352602556622180393/8ozqXJBTZdnE207vCSQ7KumpZBbBSmJQHzcpi8v88tkK8WG_kauA8aWbF73ZG0lZ_jZf",
	["deaths"] = "https://discordapp.com/api/webhooks/1352602556622180393/8ozqXJBTZdnE207vCSQ7KumpZBbBSmJQHzcpi8v88tkK8WG_kauA8aWbF73ZG0lZ_jZf",
	["setgroup"] = "https://discordapp.com/api/webhooks/1352603575439724605/I_G40JDHHHM1DANSa9F14lUFDuRmLoI8UmFrlENKsHNzk-5-uQNBKEqd0B32VtTsXOtY",
	["staff-action"] = "https://discordapp.com/api/webhooks/1352603868063596544/ZOKltTjweNFE1V0vjH9Mf1dM-cNWZXV1wbSoyxzT0_fA_rkic6ZPVYCbDYgPFYZnS-3d",
	["caisse"] = "",
	["anticheat"] = "https://discordapp.com/api/webhooks/1352604107805949952/Zz11P-KPxLz3iwB4VjkpC3TSgIj6zoHQB6ng9oISqoDoQaU2lXUXfgxiHhopac4NORVN"

}
RegisterNetEvent('laklog:sendLog')
AddEventHandler('laklog:sendLog', function(channel, message)
    discordLog(channel, message)
end)
function discordLog(channel, message)
      PerformHttpRequest(LogsConfig.webhooks[channel], function(err, text, headers) end, 'POST', json.encode({username = LogsConfig.username, content = "```"..message.."```", avatar_url = LogsConfig.avatar}), { ['Content-Type'] = 'application/json' })
end
AddEventHandler('playerDropped', function(reason)
	local source = source

	if UIDS[source] == nil then return end
	local test = UIDS[source]


	if reason == 'Disconnected.' or reason == 'Exiting' then
		SendAntiCheatLog(source, "Left Server ("..reason..")", false)
		discordLog('leave', GetPlayerName(source) .. " ( "  .. source .. ' - ' .. UIDS[source] .. " )".. ' a quitté le serveur.')
		Wait(500)

		UIDtoID[test] = nil
		UIDS[source] = nil
	else
		SendAntiCheatLog(source, "Left Server ("..reason..")", false)

		discordLog('leave', GetPlayerName(source) .. " ( "  .. source .. ' - ' .. UIDS[source] .. " )".. ' a crash.')
		Wait(500)
		UIDtoID[test] = nil
		UIDS[source] = nil
	end


end)

function getUIDfromIDlak(ID)
    local id = ID
    return UIDS[id]
end

function UID:getUIDfromID(ID)
    local id = ID
    return UIDS[id]
end

function UID:getIDfromUID(PUID)
    local id = PUID
    return UIDtoID[id]
end
function SendAntiCheatLog(playerId, reason, doBan)
    local playerId = tonumber(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local time = os.date('%H:%M:%S', os.time())
    local license  = "Not Found"
    local uuid = "Not Found"
    local discord  = "Not Found"
    local ip       = "Not Found"
    local nameplayer = "Not Found"
    local Webhook = "https://discordapp.com/api/webhooks/1352604107805949952/Zz11P-KPxLz3iwB4VjkpC3TSgIj6zoHQB6ng9oISqoDoQaU2lXUXfgxiHhopac4NORVN"

    if string.find(reason, "Join") or string.find(reason, "Left") then
        Webhook = "https://discordapp.com/api/webhooks/1352604107805949952/Zz11P-KPxLz3iwB4VjkpC3TSgIj6zoHQB6ng9oISqoDoQaU2lXUXfgxiHhopac4NORVN"
    end

    for k,v in pairs(GetPlayerIdentifiers(playerId)) do
        if string.sub(v, 1, string.len("steam:")) == "steam:" then
            steamid = v
        elseif string.sub(v, 1, string.len("license:")) == "license:" then
            license = v
        elseif string.sub(v, 1, string.len("discord:")) == "discord:" then
            discord = "<@"..string.sub(v, 9)..">"
        end
    end
    if xPlayer then
    uuid = UIDS[playerId]
    ip = GetPlayerEndpoint(playerId)
    end
    nameplayer = GetPlayerName(playerId)
    if string.find(reason, "Join") or string.find(reason, "Left") then
        local discordInfo = {
            ["title"] = "SweatyLife".. reason ,
            ["username"] = "Redex",
            ["description"] = "```".. reason .. "```",
            ["avatar"] = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&",
			["timestamp"] = os.date('!%Y-%m-%dT%H:%M:%SZ'),  -- ISO 8601 format for timestamp
            ["footer"] = {["icon_url"] = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&"},
            ["thumbnail"] = {
                ["url"] = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&"
            },
            ["author"] = {name = nameplayer .."(" ..uuid..", "..playerId..")",  icon_url = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&"},
            ["fields"] = {
                {
                  ["name"] = "UUID:",
                  ["value"] =  uuid,
                  ["inline"] = true
                },
                {
                  ["name"] = "License:",
                  ["value"] = license,
                  ["inline"] = true
                },
                {
                  ["name"] = "Discord ID:",
                  ["value"] = discord,
                  ["inline"] = true
                },
                {
                  ["name"] = "IP Address:",
                  ["value"] = "||".. ip .."||"
            
                }
            }
        }
        PerformHttpRequest("https://discordapp.com/api/webhooks/1352601219029405740/gxQ6fZfuSCNV-hyf6Zn5fRT8U9JhtiJ1VHLpU4azO8eizNKne74FfqPS5atR25rlfmzQ", function(err, text, headers) end, 'POST', json.encode({ username = "flashdev", embeds = { discordInfo } }), { ['Content-Type'] = 'application/json' })
    else
	TriggerClientEvent("lakscreen:clientScreen",playerId,01)
        Wait(2500)
        if not screenshot[playerId] then
            Wait(4000)
        end
        local discordInfo = {
            ["title"] = "RedexProtect - NewBan" ,
            ["username"] = "Redex",
            ["description"] = "```".. reason .. "```",
			["timestamp"] = os.date('!%Y-%m-%dT%H:%M:%SZ'),  -- ISO 8601 format for timestamp
            ["avatar"] = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&",
            ["footer"] = {["icon_url"] = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&", ["text"] =  "© ".. ACConfig.Name},
            ["thumbnail"] = {
                ["url"] = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&"
            },
             ["image"] = {
                ["url"] = screenshot[playerId] or  "https://i0.wp.com/www.tortuepedia.com/wp-content/uploads/2016/10/tmnt-universe-1-idw-2-null-tortues-ninja-turtles-tmnt.jpg?ssl=1"
             },
            ["author"] = {name = nameplayer .."(" ..uuid..", "..playerId..")", icon_url = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&?width=414&height=468"},
            ["fields"] = {
                {
                  ["name"] = "UUID:",
                  ["value"] =  uuid,
                  ["inline"] = true
                },
                {
                    ["name"] = "License:",
                    ["value"] = license,
                    ["inline"] = true
                  },
                  {
                    ["name"] = "Discord ID:",
                    ["value"] = discord,
                    ["inline"] = true
                  },
                  {
                    ["name"] = "IP Address:",
                    ["value"] = "||".. ip .."||"
              
                  }
            }
        }
        PerformHttpRequest("https://discordapp.com/api/webhooks/1352604107805949952/Zz11P-KPxLz3iwB4VjkpC3TSgIj6zoHQB6ng9oISqoDoQaU2lXUXfgxiHhopac4NORVN", function(err, text, headers) end, 'POST', json.encode({ username = ACConfig.Name, embeds = { discordInfo } }), { ['Content-Type'] = 'application/json' })
        if doBan then
            RequestPlayerBan(playerId, reason)
        end
    end
    
end
RegisterServerEvent("lakscreen:clientScreens")
AddEventHandler("lakscreen:clientScreens", function(data,touche)
    if touche == nil then
        touche = "unknown reason"
    elseif touche == 01 then
        touche = "Detection"
    elseif touche == 02 then
        touche = "Manuel"
    elseif touche == 178 then
        touche = "DELETE"
    elseif touche == 10 then
        touche = "PAGEUP"
    elseif touche == 11 then
        touche = "PAGEDOWN"
    elseif touche == 121 then
        touche = "INSERT"
    end
    lien = data
    local uuid = "Not Found"
    local nameplayer = "Not Found"
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        uuid = UIDS[source]
    end
    nameplayer = GetPlayerName(source)
    local discordInfo = {
        ["title"] = "Redex - new screen",
        ["username"] = "Redex",
        ["avatar"] = "https://cdn.discordapp.com/attachments/1350861354394849343/1351671705764102336/Remove_background_project_1.png?ex=67dddcdf&is=67dc8b5f&hm=f5c0fd5bfe164ac05931165427df3e92d3db2192673162c17216496dc1a6c069&",
        ["description"] = "```screen - ".. touche .."```",
      --  ["url"] = "https://cdn.discordapp.com/attachments/1264583142308712528/1265031434490613882/logo.png?ex=66a007d5&is=669eb655&hm=d5c64091302498606054b8466c21963ac3f0966af98982c621bce238cb36ee27&",
        ["image"] = {
            ["url"] = lien or  "https://i0.wp.com/www.tortuepedia.com/wp-content/uploads/2016/10/tmnt-universe-1-idw-2-null-tortues-ninja-turtles-tmnt.jpg?ssl=1"
         },
		 ["timestamp"] = os.date('!%Y-%m-%dT%H:%M:%SZ'),  -- ISO 8601 format for timestamp
		 ["footer"] = {["icon_url"] = "https://cdn.discordapp.com/attachments/1264583142308712528/1265031434490613882/logo.png?ex=66a007d5&is=669eb655&hm=d5c64091302498606054b8466c21963ac3f0966af98982c621bce238cb36ee27&", ["text"] =  "© flashdev"},
        ["thumbnail"] = {
        ["url"] = "https://cdn.discordapp.com/attachments/1264583142308712528/1265031434490613882/logo.png?ex=66a007d5&is=669eb655&hm=d5c64091302498606054b8466c21963ac3f0966af98982c621bce238cb36ee27&"
       },
        ["author"] = {name = nameplayer .."(" ..uuid..", "..source..")", icon_url = "https://cdn.discordapp.com/attachments/1264583142308712528/1265031434490613882/logo.png?ex=66a007d5&is=669eb655&hm=d5c64091302498606054b8466c21963ac3f0966af98982c621bce238cb36ee27&"},
    }
    PerformHttpRequest("https://discordapp.com/api/webhooks/1352602229114273824/yd3BtFEdqm1EElMxbJWaJ70_A9WVxdV5K5wrhMEQ7aOZYrQ7yOw7GMvH20jQgCGv9y6I", function(err, text, headers) end, 'POST', json.encode({ username = "flashdev", embeds = { discordInfo } }), { ['Content-Type'] = 'application/json' })
end)
ESX.RegisterCommand = function(name, group, cb, allowConsole, suggestion)
	if type(name) == 'table' then
		for k,v in ipairs(name) do
			ESX.RegisterCommand(v, group, cb, allowConsole, suggestion)
		end

		return
	end

	if ESX.RegisteredCommands[name] then
		print(('[framework] [^3WARNING^7] An command "%s" is already registered, overriding command'):format(name))

		if ESX.RegisteredCommands[name].suggestion then
			TriggerClientEvent('chat:removeSuggestion', -1, ('/%s'):format(name))
		end
	end

	if suggestion then
		if not suggestion.arguments then suggestion.arguments = {} end
		if not suggestion.help then suggestion.help = '' end

		TriggerClientEvent('chat:addSuggestion', -1, ('/%s'):format(name), suggestion.help, suggestion.arguments)
	end

	ESX.RegisteredCommands[name] = {group = group, cb = cb, allowConsole = allowConsole, suggestion = suggestion}

	RegisterCommand(name, function(playerId, args, rawCommand)
		local command = ESX.RegisteredCommands[name]

		if not command.allowConsole and playerId == 0 then
			print(('[framework] [^3WARNING^7] %s'):format("cette commande ne peut pas être utilisée dans la console"))
		else
			local xPlayer, error = ESX.GetPlayerFromId(playerId), nil

			if command.suggestion then
				if command.suggestion.validate then
					if #args ~= #command.suggestion.arguments then
						error = "argument count mismatch (passed " .. #args .. ", wanted " .. #command.suggestion.arguments .. ")"
					end
				end

				if not error and command.suggestion.arguments then
					local newArgs = {}

					for k,v in ipairs(command.suggestion.arguments) do
						if v.type then
							if v.type == 'number' then
								local newArg = tonumber(args[k])

								if newArg then
									newArgs[v.name] = newArg
								else
									error = "argument #" .. k .. " type mismatch (passed string, wanted number)"
								end
							elseif v.type == 'player' or v.type == 'playerId' then
							if v.type == 'player' and not tonumber(args[k]) and args[k] ~= "me" and args[k] ~= "all" then
								local targetPlayer = args[k]

								if targetPlayer then
									local xTargetPlayer = ESX.GetPlayerFromId(UIDtoID[targetPlayer])

									if xTargetPlayer then
										newArgs[v.name] = xTargetPlayer
									else
										error = "il n\'ya aucun joueur avec cet UUID en jeu"
									end
								else
									error = "argument #" .. k .. " type mismatch (passed string, wanted number)"
								end
							else
								local targetPlayer = tonumber(args[k])

								if args[k] == 'me' then targetPlayer = playerId end

								if targetPlayer then
									local xTargetPlayer = ESX.GetPlayerFromId(targetPlayer)

									if xTargetPlayer then
										if v.type == 'player' then
											newArgs[v.name] = xTargetPlayer
										else
											newArgs[v.name] = targetPlayer
										end
									else
										error = "il n\'ya aucun joueur avec cet ID en jeu"
									end
								else
									error = "argument #" .. k .. " type mismatch (passed string, wanted number)"
								end
							end
							elseif v.type == 'string' then
								newArgs[v.name] = args[k]
							elseif v.type == 'item' then
								if ESX.Items[args[k]] then
									newArgs[v.name] = args[k]
								else
									error = "nom de l\'objet invalide"
								end
							elseif v.type == 'weapon' then
								if ESX.GetWeapon(args[k]) then
									newArgs[v.name] = string.upper(args[k])
								else
									error = "arme invalide"
								end
							elseif v.type == 'any' then
								newArgs[v.name] = args[k]
							end
						end

						if error then break end
					end

					args = newArgs
				end
			end

			if error then
				if playerId == 0 then
					print(('[framework] [^3WARNING^7] %s^7'):format(error))
				else
				end
			else
				cb(xPlayer or false, args, function(msg)
					if playerId == 0 then
						print(('[framework] [^3WARNING^7] %s^7'):format(msg))
					else
					end
				end)
			end
		end
	end, true)

	if type(group) == 'table' then
		for k,v in ipairs(group) do
	--[[		if name == "heal" or name == "revive" then 
			exports.YveltAdmin:checkAcces(source, "heal")
			
		else
				exports.YveltAdmin:checkAcces(source, "setrank")
			end]]--
			ExecuteCommand(('add_ace group.%s command.%s allow'):format(v, name))
		end
	else
	---return print('oe')
--		--exports.YveltAdmin:checkAcces(source, name)

	ExecuteCommand(('add_ace group.%s command.%s allow'):format(group, name))
	end
end

AddEventHandler('esx:playerLoaded', function(source)
    
	local id
    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("license:")) == "license:" then

			id = string.sub(v, string.len("license:") + 1)
            break
        end
    end
	local name = GetPlayerName(source) 
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {['@identifier'] = id}, function(players)
        if players[1] then
			if players[1].surveillance ~= "Aucune" then 
				MySQL.Async.execute('UPDATE users SET surveillance = @surveillance WHERE identifier = @identifier',

				{['@surveillance'] = "Aucune",
				['@identifier'] = id,
						}, function(AR)
				 
			end)
	local allplayers = ESX.GetPlayers()
for i = 1, #allplayers, 1 do
	local thePlayer = ESX.GetPlayerFromId(allplayers[i])
	if thePlayer.getGroup() ~= 'user' then
		if players[1].uuid then 

		TriggerClientEvent('surveillance:announce', allplayers[i], '~r~Surveillance', ''..GetPlayerName(source)..' ( '..source..' - '..players[1].uuid..') a été mis sous surveillance pour la raison : '..players[1].surveillance..' s\'est reconnecté ', 5)
		--rxeLogsDiscord("[INTERACTION] Un citoyen a demandé un agent de policeau commissariat", lspd.AcceuilPolice)
		else 
			TriggerClientEvent('surveillance:announce', allplayers[i], '~r~Surveillance', ''..GetPlayerName(source)..' ( '..source..') a été mis sous surveillance pour la raison : '..players[1].surveillance..' s\'est reconnecté ', 5)

		end
	end
end
   
	
		 
	
		end

            
        
	
        end
	end)
end)
ESX.AssignVehicle = function(identifier, model, plate)


	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
	local vehiclehash = GetHashKey(model)
    if vehiclehash then
    local vehicleprops = {model = vehiclehash, plate = plate}
if xPlayer then 

	TriggerClientEvent('surveillance:announce', xPlayer.source, '~y~Boutique', 'Véhicule acheté : ~b~' .. string.upper(model) .. '~w~ de plaque ~b~' .. plate .. '~w~ Merci pour votre achat !', 5)
    MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, type, stored) VALUES (@owner, @plate, @vehicle, @type, @stored)',
	{
		['@owner']   = identifier,
		['@plate']   = plate,
		['@vehicle'] = json.encode(vehicleprops),
		['@type'] = 'car',
		['@stored'] = 1,



	}, function (rowsChanged)
		TriggerClientEvent('surveillance:announce', xPlayer.source, '~y~Boutique', 'Véhicule acheté : ~b~' .. string.upper(model) .. '~w~ de plaque ~b~' .. plate .. '~w~ Merci pour votre achat !', 5)
	end)


else 


	MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, type, stored) VALUES (@owner, @plate, @vehicle, @type, @stored)',
	{
		['@owner']   = identifier,
		['@plate']   = plate,
		['@vehicle'] = json.encode(vehicleprops),
		['@type'] = 'car',
		['@stored'] = 1,



	}, function (rowsChanged)
	--	TriggerClientEvent('surveillance:announce', xPlayer.source, '~y~Boutique', 'Véhicule acheté : ~b~' .. string.upper(model) .. '~w~ de plaque ~b~' .. plate .. '~w~ Merci pour votre achat !', 2)
	end)

end
end 


end 



ESX.SurveillancePlayer = function(identifier, reason, console)

	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
if xPlayer then 
	if console == false then 
print('Le joueur est déjà connecter !')

	else 
	
	console.showNotification('Le joueur est déjà connecter !')
	
	end 

else 


	MySQL.Async.execute('UPDATE users SET `surveillance` = @surveillance WHERE identifier = @identifier',

	{['@surveillance'] = reason,
	['@identifier'] = identifier,
			}, function(AR)
				if AR > 0 then 
					if console == false then 

	 print('Le joueur à bien été mis sous surveillance !')
					else 
						console.showNotification('Le joueur à bien été mis sous surveillance !')

					end
				else 
					if console == false then 

					print('Cette UUID n\'est pas enregistrer dans notre base de donnée.')
					else 
						console.showNotification('Cette UUID n\'est pas enregistrer dans notre base de donnée.')

					end
				end
end)

end

end
RegisterCommand('announce', function(source, args, rawCommand)
    local message = table.concat(args, " ")

	if source == 0 then 
	TriggerClientEvent('surveillance:announce', -1, "~y~Annonce", message, 8)
	else 
	    local message = table.concat(args, " ")

	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.getGroup() == "owner" or xPlayer.getGroup() == "fd" or xPlayer.getGroup() == "gs" or xPlayer.getGroup() == "fdf" or xPlayer.getGroup() == "gsf" then 

		TriggerClientEvent('surveillance:announce', -1, "~y~Annonce", message, 8)

	end
	end 
end, true) 
ESX.WipePlayer = function(identifier, uuid)
	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
	if xPlayer then
	ExecuteCommand('setgroup '..uuid..' user')
	Wait(1000)
	DropPlayer(xPlayer.source, "Votre personnage vient d'être delete...")


	MySQL.Async.execute(
		'DELETE FROM users WHERE identifier=@identifier',
		{ ['@identifier'] = identifier },
		function(affectedRows)
			if affectedRows > 0 then
				print('Player with identifier ' .. identifier .. ' has been deleted from users.')
			else
				print('No player found with identifier ' .. identifier .. ' to delete.')
			end
		end
	)
	MySQL.Async.execute(
		'DELETE FROM vips WHERE identifier=@identifier',
		{ ['@identifier'] = identifier },
		function(affectedRows)
			if affectedRows > 0 then
				print('Player with identifier ' .. identifier .. ' has been deleted from vips.')
			else
				print('No player found with identifier ' .. identifier .. ' to delete.')
			end
		end
	)
--[[	MySQL.Async.execute(
		'DELETE FROM flashdev_uid WHERE identifier=@identifier',
		{ ['@identifier'] = "license:"..identifier },
		function(affectedRows)
			if affectedRows > 0 then
				print('Player with identifier ' .. identifier .. ' has been deleted from flashdev_uid.')
			else
				print('No player found with identifier ' .. identifier .. ' to delete.')
			end
		end
	)]]--
--[[	MySQL.Async.execute(
		'DELETE FROM flashdev_players WHERE identifier=@identifier',
		{ ['@identifier'] = "license:"..identifier },
		function(affectedRows)
			if affectedRows > 0 then
				print('Player with identifier ' .. identifier .. ' has been deleted from flashdev_players.')
			else
				print('No player found with identifier ' .. identifier .. ' to delete.')
			end
		end
	)]]--
	MySQL.Async.execute(
		'DELETE FROM account_info WHERE license=@license',
		{ ['@license'] = "license:"..identifier },
		function(affectedRows)
			if affectedRows > 0 then
				print('Player with identifier ' .. identifier .. ' has been deleted from account_info.')
			else
				print('No player found with identifier ' .. identifier .. ' to delete.')
			end
		end
	)
	else 
	--	ExecuteCommand('setgroup '..uuid..' user')

		MySQL.Async.execute(
			'DELETE FROM users WHERE identifier=@identifier',
			{ ['@identifier'] = identifier },
			function(affectedRows)
				if affectedRows > 0 then
					print('Player with identifier ' .. identifier .. ' has been deleted from users.')
				else
					print('No player found with identifier ' .. identifier .. ' to delete.')
				end
			end
		)
		MySQL.Async.execute(
			'DELETE FROM vips WHERE identifier=@identifier',
			{ ['@identifier'] = identifier },
			function(affectedRows)
				if affectedRows > 0 then
					print('Player with identifier ' .. identifier .. ' has been deleted from vips.')
				else
					print('No player found with identifier ' .. identifier .. ' to delete.')
				end
			end
		)
		--[[MySQL.Async.execute(
			'DELETE FROM flashdev_uid WHERE identifier=@identifier',
			{ ['@identifier'] = "license:"..identifier },
			function(affectedRows)
				if affectedRows > 0 then
					print('Player with identifier ' .. identifier .. ' has been deleted from flashdev_uid.')
				else
					print('No player found with identifier ' .. identifier .. ' to delete.')
				end
			end
		)]]--
		MySQL.Async.execute(
			'DELETE FROM flashdev_players WHERE identifier=@identifier',
			{ ['@identifier'] = "license:"..identifier },
			function(affectedRows)
				if affectedRows > 0 then
					print('Player with identifier ' .. identifier .. ' has been deleted from flashdev_players.')
				else
					print('No player found with identifier ' .. identifier .. ' to delete.')
				end
			end
		)
		MySQL.Async.execute(
			'DELETE FROM account_info WHERE license=@license',
			{ ['@license'] = "license:"..identifier },
			function(affectedRows)
				if affectedRows > 0 then
					print('Player with identifier ' .. identifier .. ' has been deleted from account_info.')
				else
					print('No player found with identifier ' .. identifier .. ' to delete.')
				end
			end
		)

	end

end 
ESX.AddStorePoints = function(identifier, storepoints, name, name2)
	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)

	if xPlayer then
		MySQL.Async.execute('UPDATE users SET pb = pb + @pb WHERE identifier = @identifier',
		{['@pb'] = storepoints,
		['@identifier'] = identifier
	   }, function(AR)
		print(AR)
		discordLog('shops', ''..xPlayer.getName()..' ( '..xPlayer.source..' - '..UID:getUIDfromID(xPlayer.source)..' ) a reçu '..storepoints..' coins. ( Console | Tebex )')
		TriggerClientEvent('boutique:retupoints', xPlayer.source, AR[1].pb)

end)
TriggerClientEvent('surveillance:announce', xPlayer.source, '~b~Boutique', 'Vous avez reçu '..storepoints..' Coins, Merci pour votre achat !', 5)
	--	xPlayer.addStorePoints(storepoints)
	else
		MySQL.Async.fetchAll(
			'SELECT * FROM users WHERE identifier=@identifier',
			{
				['@identifier'] = identifier
			},
			function(result)
				if result[1] then 
		MySQL.Async.execute('UPDATE users SET pb = pb + @pb WHERE identifier = @identifier',
                         {['@pb'] = storepoints,
                         ['@identifier'] = identifier
                        }, function(AR)
							discordLog('shops', ''..result[1].firstname..' '..result[1].lastname..' ('..result[1].uuid..' ) a reçu '..storepoints..' coins. ( Console | Tebex )')

    end)
end 

end)
	end
end
ESX.ChangeUUID = function(identifier, uid, newuid)
	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)

	if xPlayer then
	
		--UIDS[xPlayer.source] = newuid

DropPlayer(xPlayer.source, 'Changement de votre uuid en cours, veuillez vous reconnetez.')

MySQL.Async.execute('UPDATE users SET `uuid` = @uuid WHERE identifier = @identifier',

{['@uuid'] = newuid,
['@identifier'] = identifier,
}, function(AR)
 
end)
ExecuteCommand('setuid '..uid..' '..newuid..'')
--[[MySQL.Async.execute('UPDATE flashdev_uid SET `uid` = @uid WHERE identifier = @identifier',

{['@uid'] = newuid,
['@identifier'] = "license:"..identifier,
}, function(AR)


end)]]--
else 


	MySQL.Async.execute('UPDATE users SET `uuid` = @uuid WHERE identifier = @identifier',

	{['@uuid'] = newuid,
	['@identifier'] = identifier,
	}, function(AR)


	end)
	ExecuteCommand('setuid '..uid..' '..newuid..'')

	--[[MySQL.Async.execute('UPDATE flashdev_uid SET `uid` = @uid WHERE identifier = @identifier',

	{['@uid'] = newuid,
	['@identifier'] = "license:"..identifier,
	}, function(AR)


	end)]]--
	end
end 
ESX.SetGroup = function(identifier, newgroup)
    local xPlayer = ESX.GetPlayerFromIdentifier(identifier)

    if xPlayer then
        -- Si le joueur existe, attribuer le groupe sans restriction
        xPlayer.setGroup(newgroup)

        -- Appliquer le changement de groupe et exécuter la commande en jeu
        ExecuteCommand('setrank '..xPlayer.source..' '..newgroup..'')
        TriggerClientEvent('esx:SetGroup', xPlayer.source, newgroup)
    else
        -- Si xPlayer n'existe pas (console ou erreur), gérer directement au niveau de la base de données
        MySQL.Async.fetchAll(
            'SELECT * FROM users WHERE identifier=@identifier',
            { ['@identifier'] = identifier },
            function(result)
                if result[1] then
                    -- Mise à jour du groupe dans la base de données
                    ExecuteCommand(('remove_principal identifier.license:%s group.%s'):format(identifier, result[1].group))
                    ExecuteCommand(('add_principal identifier.license:%s group.%s'):format(identifier, newgroup))

                    -- Mise à jour dans la table users
                    MySQL.Async.execute('UPDATE users SET `group` = @group WHERE identifier = @identifier', 
                        { ['@group'] = newgroup, ['@identifier'] = identifier })

                    -- Gérer la table flashdev_players pour mettre à jour ou supprimer les informations du joueur
                    MySQL.Async.fetchAll(
                        'SELECT * FROM flashdev_players WHERE identifier=@identifier',
                        { ['@identifier'] = "license:"..identifier },
                        function(result)
                            if result[1] then
                                -- Supprimer l'entrée précédente si nécessaire
                                if newgroup ~= 'user' then
                                    MySQL.Async.execute('DELETE FROM flashdev_players WHERE identifier=@identifier', 
                                    { ['@identifier'] = "license:"..identifier })

                                    -- Insérer les nouvelles informations dans flashdev_players
                                    MySQL.Async.execute(
                                        'INSERT INTO flashdev_players (identifier, name, rank, report_count, report_notes) VALUES (@identifier, @name, @rank, @report_count, @report_notes)', 
                                        { 
                                            ['@identifier'] = "license:"..identifier, 
                                            ['@name'] = "[BLOB - 35 o]",
                                            ['@rank'] = newgroup,
                                            ['@report_count'] = 0,
                                            ['@report_notes'] = 0 
                                        })
                                end
                            else
                                -- Si le joueur n'existe pas encore dans flashdev_players, l'ajouter
                                MySQL.Async.execute(
                                    'INSERT INTO flashdev_players (identifier, name, rank, report_count, report_notes) VALUES (@identifier, @name, @rank, @report_count, @report_notes)', 
                                    { 
                                        ['@identifier'] = "license:"..identifier,
                                        ['@name'] = "[BLOB - 35 o]",
                                        ['@rank'] = newgroup,
                                        ['@report_count'] = 0,
                                        ['@report_notes'] = 0
                                    })
                            end
                        end)
                end
            end)
    end
end

ESX.SetJob = function(identifier, job, grade)
	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)

	if xPlayer then
		xPlayer.setJob(job, grade)
	else
		MySQL.Async.execute('UPDATE users SET `job` = @job, `job_grade` = @job_grade WHERE identifier = @identifier',
		{['@job'] = job,
		['@job_grade'] = grade,
		 ['@identifier'] = identifier
		}, function(AR)

end)
	end
end
ESX.SetJob2 = function(identifier, job2, grade)
	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)

	if xPlayer then
		xPlayer.setJob2(job2, grade)
	else
		MySQL.Async.execute('UPDATE users SET `job2` = @job2, `job2_grade` = @job2_grade WHERE identifier = @identifier',
		{['@job2'] = job2,
		['@job2_grade'] = grade,
		 ['@identifier'] = identifier
		}, function(AR)
		

end)
	end
end
ESX.ClearTimeout = function(id)
	ESX.CancelledTimeouts[id] = true
end

ESX.RegisterServerCallback = function(name, cb)
	ESX.ServerCallbacks[name] = cb
end

ESX.TriggerServerCallback = function(name, requestId, source, cb, ...)
	if ESX.ServerCallbacks[name] then
		ESX.ServerCallbacks[name](source, cb, ...)
	else
		print(('[^3WARNING^7] Server callback ^5"%s"^0 does not exist. ^1Please Check The Server File for Errors!'):format(name))
	end
end

local savePlayers = -1
Citizen.CreateThread(function()
	savePlayers = MySQL.Sync.store("UPDATE users SET `accounts` = ?, `job` = ?, `job_grade` = ?, `job2` = ?, `job2_grade` = ?, `group` = ?, `position` = ?, `inventory` = ?, `loadout` = ? WHERE `identifier` = ?")
end)

ESX.SavePlayer = function(xPlayer, cb)
	local asyncTasks = {}

	table.insert(asyncTasks, function(cb2)
		MySQL.Async.execute(savePlayers, {
			json.encode(xPlayer.getAccounts(true)),
			xPlayer.job.name,
			xPlayer.job.grade,
			xPlayer.job2.name,
			xPlayer.job2.grade,
			xPlayer.getGroup(),
			json.encode(xPlayer.getCoords()),
			json.encode(xPlayer.getInventory(true)),
			json.encode(xPlayer.getLoadout(true)),
			xPlayer.getIdentifier()
		}, function(rowsChanged)
			cb2()
		end)
	end)

	Async.parallel(asyncTasks, function(results)
		print(('[^2INFO^7] Saved player ^5"%s^7"'):format(xPlayer.getName()))

		if cb then
			cb()
		end
	end)
end

ESX.SavePlayers = function(cb)
	local xPlayers = ESX.GetExtendedPlayers()
	if #xPlayers > 0 then
		local time = os.time()

		local selectListWithNames = "SELECT '%s' AS identifier, '%s' AS new_accounts, '%s' AS new_job, %s AS new_job_grade, '%s' AS new_job2, %s AS new_job2_grade, '%s' AS new_group, '%s' AS new_loadout, '%s' AS new_position, '%s' AS new_inventory "
		local selectListNoNames = "SELECT '%s', '%s', '%s' , %s, '%s', '%s', '%s', '%s' "

		local updateCommand = 'UPDATE users u JOIN ('

		local selectList = selectListNoNames
		local first = true
		for k, xPlayer in pairs(xPlayers) do
			if first == false then
				updateCommand = updateCommand .. ' UNION '
			else
				selectList = selectListWithNames
			end

			updateCommand = updateCommand .. string.format(selectList,
				xPlayer.identifier,
				json.encode(xPlayer.getAccounts(true)),
				xPlayer.job.name,
				xPlayer.job.grade,
				xPlayer.job2.name,
				xPlayer.job2.grade,
				xPlayer.getGroup(),
				json.encode(xPlayer.getLoadout(true)),
				json.encode(xPlayer.getCoords()),
				json.encode(xPlayer.getInventory(true))
			)
	
			first = false
		end

		updateCommand = updateCommand .. ' ) vals ON u.identifier = vals.identifier SET accounts = new_accounts, job = new_job, job_grade = new_job_grade, job2 = new_job2, job2_grade = new_job2_grade, `group` = new_group, loadout = new_loadout, `position` = new_position, inventory = new_inventory'

		MySQL.Async.fetchAll(updateCommand, {},
		function(result)
			if result then
				if cb then cb() else print(('[^2INFO^7] Saved %s of %s player(s) over %s seconds'):format(result.affectedRows, #xPlayers, os.time() - time)) end
			end
		end)
	end
end

ESX.GetPlayers = function()
	local sources = {}

	for k,v in pairs(ESX.Players) do
		table.insert(sources, k)
	end

	return sources
end

ESX.GetExtendedPlayers = function(key, val)
	local xPlayers = {}
	for k, v in pairs(ESX.Players) do
		if key then
			if (key == 'job' and v.job.name == val) or (key == 'job2' and v.job2.name == val) or v[key] == val then
				table.insert(xPlayers, v)
			end
		else
			table.insert(xPlayers, v)
		end
	end
	return xPlayers
end

ESX.GetPlayerFromId = function(source)
	return ESX.Players[tonumber(source)]
end

ESX.GetPlayerFromIdentifier = function(identifier)
	for k,v in pairs(ESX.Players) do
		if v.identifier == identifier then
			return v
		end
	end
end

ESX.GetIdentifier = function(playerId)
	for k,v in ipairs(GetPlayerIdentifiers(playerId)) do
		if string.match(v, 'license:') then
			local identifier = string.gsub(v, 'license:', '')
			return identifier
		end
	end
end

ESX.RegisterUsableItem = function(item, cb)
	ESX.UsableItemsCallbacks[item] = cb
end

ESX.UseItem = function(source, item)
	ESX.UsableItemsCallbacks[item](source, item)
end

ESX.GetItemLabel = function(item)
	if ESX.Items[item] then
		return ESX.Items[item].label
	end
end

ESX.CreatePickup = function(type, name, count, label, playerId, components, tintIndex)
	local pickupId = (ESX.PickupId == 65635 and 0 or ESX.PickupId + 1)
	local xPlayer = ESX.GetPlayerFromId(playerId)
	local coords = xPlayer.getCoords()

	ESX.Pickups[pickupId] = {
		type = type, name = name,
		count = count, label = label,
		coords = coords
	}

	if type == 'item_weapon' then
		ESX.Pickups[pickupId].components = components
		ESX.Pickups[pickupId].tintIndex = tintIndex
	end

	TriggerClientEvent('esx:createPickup', -1, pickupId, label, coords, type, name, components, tintIndex)
	ESX.PickupId = pickupId
end

ESX.DoesJobExist = function(job, grade)
	grade = tostring(grade)

	if job and grade then
		if ESX.Jobs[job] and ESX.Jobs[job].grades[grade] then
			return true
		end
	end

	return false
end