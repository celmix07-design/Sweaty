Reports = {}
ReportsSessionId = 0
ReportsInfos = {
    Active = 0,
    Taked = 0,
    Finish = 0,
}

Callback.registerServerCallback('flashdev:getReportList', function(source)
    return {Reports}
end)

RegisterCommand('report', function(source, args)
    local _src = source 
    local argument = table.concat(args, ' ', 1)
    local xPlayer = flashdevHelper:getPlayerFromId(_src)

    if _src == 0 then
        print(' ')
        print('Voici l\'état des reports actuellement :')
        print('Reports actif : '..ReportsInfos.Active)
        print('Reports en attente : '..ReportsInfos.Active - ReportsInfos.Taked.. '')
        print('Reports pris en charge : '..ReportsInfos.Taked)
        print('Reports terminé : '..ReportsInfos.Finish)
        print(' ')
    else
        if Reports[source] then
            flashdevHelper:serverNotification(xPlayer.source, '~r~Vous avez déjà un report actif')
            return
        else
            if argument == '' then
                if flashdevConfig.ReportRaison then
                    flashdevHelper:serverNotification(xPlayer.source, '~r~Vous devez indiquer une raison')
                    return
                else
                    argument = 'Aucune raison fournis'
                end
            end
            ReportsSessionId = ReportsSessionId + 1 
            local players = {}
            local xPlayers = ESX.GetPlayers()
            
            if PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)] then
                Reports[source] = {
                    date = os.date("%d")..'/'..os.date("%m")..'/'..os.date("%Y")..' à '..os.date("%H")..'h'..os.date("%M")..' et '..os.date("%S")..' secondes',
                    heure = os.date("%H")..'h'..os.date("%M")..' et '..os.date("%S")..' secondes',
                    uid = UID:getUIDfromID(_src),
                    source = _src,
                    name = GetPlayerName(_src),
                    rank = PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)].rank,
                    job1 = flashdevHelper:getJob(xPlayer.source).name,
                    job2 = flashdevHelper:getJob2(xPlayer.source).name,
                    rankName = PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)].rank,
                    rankLabel = '['..RanksList[PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)].rank].label..']',
                    rankColor = RanksList[PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)].rank].color,
                    rankPower = RanksList[PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)].rank].power,
                    raison = argument,
                    state = 'waiting',
                    takedBy = '?',
                    id = ReportsSessionId,
                }
            else
                Reports[source] = {
                    date = os.date("%d")..'/'..os.date("%m")..'/'..os.date("%Y")..' à '..os.date("%H")..'h'..os.date("%M")..' et '..os.date("%S")..' secondes',
                    heure = os.date("%H")..'h'..os.date("%M")..' et '..os.date("%S")..' secondes',
                    uid = UID:getUIDfromID(_src),
                    source = _src,
                    name = GetPlayerName(_src),
                    rank = 'Joueur',
                    job1 = flashdevHelper:getJob(xPlayer.source).name,
                    job2 = flashdevHelper:getJob2(xPlayer.source).name,
                    rankName = 'Joueur',
                    rankLabel = '[ Joueur ]',
                    rankColor = '~s~',
                    rankPower = 0,
                    raison = argument,
                    state = 'waiting',
                    takedBy = '?',
                    id = ReportsSessionId,
                }
            end

            local embed = {
                title = 'Création d\'un report',
                description = 'Le joueur `'..GetPlayerName(_src)..'` (ID : `'.._src..'` | UID : `'..UID:getUIDfromID(_src)..'`) vient de faire un report (Report n°`'..ReportsSessionId..'`)\nRaison du report : `'..argument..'`',
                color = 16777215,
                webhook = 'report',
            }

            flashdevHelper:sendWebhook(embed)

            flashdevHelper:serverNotification(xPlayer.source, '~g~Votre report a été envoyé !')

            for i=1, #xPlayers, 1 do
                local xPlayerS = flashdevHelper:getPlayerFromId(xPlayers[i])
                if xPlayerS then
                    if PlayersRanks[flashdevHelper:getIdentifier(xPlayerS.source)] then
                        flashdevHelper:serverNotification(xPlayerS.source, '~g~Un report vient d\'arriver ('..ReportsSessionId..') !')
                        TriggerClientEvent('flashdev:ReceiveReportsList', xPlayerS.source, Reports)
                    end
                end
            end
        end
    end
end)

RegisterServerEvent('flashdev:updateReport')
AddEventHandler('flashdev:updateReport', function(action, s)
    local xPlayer = flashdevHelper:getPlayerFromId(source)
    if PlayersRanks[flashdevHelper:getIdentifier(xPlayer.source)] then

        local players = {}
        local xPlayers = ESX.GetPlayers()

        if action == 'taked' then
            local embed = {
                title = 'Prise en charge d\'un report',
                description = 'Le joueur `'..GetPlayerName(source)..'` (ID : `'..source..'` | UID : `'..UID:getUIDfromID(source)..'`) vient de prendre en charge un report (Report n°`'..s.id..'`)\nRaison du report : `'..s.raison..'`',
                color = 4838724,
                webhook = 'report',
            }

            flashdevHelper:sendWebhook(embed)

            Reports[s.source].state = 'taked'
            Reports[s.source].takedBy = GetPlayerName(source)

            flashdevHelper:serverNotification(s.source, '~g~Report pris en charge par '..GetPlayerName(source)..' !')
            for i=1, #xPlayers, 1 do
                local xPlayerS = flashdevHelper:getPlayerFromId(xPlayers[i])
                if xPlayerS then
                    if PlayersRanks[flashdevHelper:getIdentifier(xPlayerS.source)] then
                        flashdevHelper:serverNotification(xPlayerS.source, '~g~Le staff '..GetPlayerName(source)..' a pris le report n°'..s.id..' en charge !')
                        TriggerClientEvent('flashdev:ReceiveReportsList', xPlayerS.source, Reports)
                    end
                end
            end
        elseif action == 'finish' then
            local embed = {
                title = 'Fermeture d\'un report',
                description = 'Le joueur `'..GetPlayerName(source)..'` (ID : `'..source..'` | UID : `'..UID:getUIDfromID(source)..'`) vient de fermer un report (Report n°`'..s.id..'`)\nRaison du report : `'..s.raison..'`',
                color = 13976644,
                webhook = 'report',
            }

            flashdevHelper:sendWebhook(embed)

            local id = s.id
            Reports[s.source] = nil
            flashdevHelper:serverNotification(s.source, '~g~Report cloturé par '..GetPlayerName(source)..' !')
            antiCheatAvis['id:'..s.source] = flashdevHelper:getIdentifier(xPlayer.source)

            -- print('flashdevHelper:getIdentifier(xPlayer.source)', flashdevHelper:getIdentifier(xPlayer.source))
            -- print('antiCheatAvis[\'id:\'..source] : ', antiCheatAvis['id:'..source])
            -- print('xPlayer.source', xPlayer.source)

            TriggerClientEvent('flashdev:LaisseUnAvis', s.source, GetPlayerName(source))
            for i=1, #xPlayers, 1 do
                local xPlayerS = flashdevHelper:getPlayerFromId(xPlayers[i])
                if xPlayerS then
                    if PlayersRanks[flashdevHelper:getIdentifier(xPlayerS.source)] then
                        flashdevHelper:serverNotification(xPlayerS.source, '~g~Le staff '..GetPlayerName(source)..' a cloturé le report n°'..id..'')
                        TriggerClientEvent('flashdev:ReceiveReportsList', xPlayerS.source, Reports)
                    end
                end
            end
        else
            DropPlayer(source, "flashdevShield : Tentative de triche (bypass trigger : \"flashdev:updateReport\")")
        end
    else
        DropPlayer(source, "flashdevShield : Tentative de triche (bypass trigger : \"flashdev:updateReport\")")
    end
end)