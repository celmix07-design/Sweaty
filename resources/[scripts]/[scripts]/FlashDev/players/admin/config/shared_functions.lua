flashdevHelper = {} --- Ne pas toucher, don't touch
flashdevHelper.staffsInfos = {} --- Ne pas toucher, don't touch
flashdevHelper.staffsActive = {} --- Ne pas toucher, don't touch

--- Modifier les couleurs utilisé par les gamertags (Affichage des pseudos)
--- Documentation : https://docs.fivem.net/docs/game-references/hud-colors/
flashdevHelper.colorsNames = {
    ["red"] = 6,
    ["orange"] = 148,
    ["yellow"] = 147,
    ["green"] = 18,
    ["blue"] = 26,
    ["purple"] = 49,
    ["gray"] = 62,
    ["white"] = 59,
    ["black"] = 2,
}

--- Permet de faire une action client lorsque le mode modération devient activé
function flashdevHelper:onStaffModeON()
    TriggerEvent('flashdev:onStaffMode', true, playerGroup)
    if flashdevConfig.staffActive.setPed then
        local model = flashdevConfig.staffActive.ped
        if IsModelInCdimage(model) and IsModelValid(model) then
            RequestModel(model)
            while not HasModelLoaded(model) do
                Wait(0)
            end
            SetPlayerModel(PlayerId(), model)
            SetModelAsNoLongerNeeded(model)
        end
    end
    if flashdevConfig.staffActive.showInfos then
        adminHud = true
        boolHudInfos()
    end
    if flashdevConfig.staffActive.showGamertags then
        adminPseudo = true
        flashdevHelper:displayNames(true)
    end
    if flashdevConfig.staffActive.showBlips then
        adminShowBlipsPlayers = true
        adminBlips()
    end
    if flashdevConfig.staffActive.staffSkin then
        applySkin(playerGroup)
    end
    if flashdevConfig.UseStaffGun then
        delGunStaffActive = true
        local Player = PlayerPedId()
        GiveWeaponToPed(Player, flashdevConfig.StaffGunName, 255, false, true)
        GiveWeaponComponentToPed(Player, flashdevConfig.StaffGunName, "COMPONENT_SNSPISTOL_MK2_CAMO_IND_01_SLIDE")
        GiveWeaponComponentToPed(Player, flashdevConfig.StaffGunName, "COMPONENT_AT_PI_SUPP_02")
        GiveWeaponComponentToPed(Player, flashdevConfig.StaffGunName, "COMPONENT_SNSPISTOL_MK2_CLIP_02")
        GiveWeaponComponentToPed(Player, flashdevConfig.StaffGunName, "COMPONENT_AT_PI_RAIL_02")
        GiveWeaponComponentToPed(Player, flashdevConfig.StaffGunName, "COMPONENT_AT_PI_FLSH_03")
        SetPedInfiniteAmmo(Player, true, flashdevConfig.StaffGunName)
        boolStaffGun()
    end
end

function boolHudInfos()
    boolHud = true

    CreateThread(function()
        while boolHud do
            local text = 'Reports en attentes : ~y~' .. ReportsInfos.Waiting .. ' ~s~| Reports en cours : ~g~' .. ReportsInfos.Taked .. ' ~s~| Staff en ligne : ~b~' .. staffsCount

            SetTextScale(0.30, 0.30)
            SetTextProportional(1)
            SetTextFont(0)
            SetTextCentre(true)
            SetTextEntry("STRING")
            AddTextComponentString(text)
            DrawText(0.5, 0.050)  -- Assurez-vous que les valeurs de position sont correctes

            Wait(5)  -- Attendre 0 ms pour permettre un dessin continu à chaque frame
        end

        -- Effacer le texte une fois que la boucle se termine
        SetTextEntry("STRING")
        AddTextComponentString('')
        DrawText(0.0, 0.0)
    end)
end

--- Permet de faire une action client lorsque le mode modération devient désactivé
----
function flashdevHelper:onStaffModeOFF()
    TriggerEvent('flashdev:onStaffMode', false, playerGroup)
    
    -- Remettre le skin du joueur si nécessaire
    if flashdevConfig.staffActive.setPed then
        ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
            if skin then
                TriggerEvent('skinchanger:loadSkin', skin)
            end
        end)
    end

    -- Retirer le Staff Gun si activé
    if flashdevConfig.UseStaffGun then
        delGunStaffActive = false
        local Player = PlayerPedId()
        SetPedInfiniteAmmo(Player, false, flashdevConfig.StaffGunName)
        RemoveWeaponFromPed(Player, flashdevConfig.StaffGunName)
    end

    -- Remettre le skin du joueur
    if flashdevConfig.staffActive.staffSkin then
        ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
            if skin then
                TriggerEvent('skinchanger:loadSkin', skin)
            end
        end)
    end
end

--- Permet de revive une personne (client)
---@param a number ID Temporaire d'un joueur
function flashdevHelper:revivePlayer(targetId, playerName)
    if flashdevHelper:getAcces(player, 'revive') then
        ExecuteCommand('revive '..targetId)
        local embed = {
            title = 'Revive',
            description = '**Action :** `Revive`\n**Joueur : ** `'..playerName..'` (ID : `'..targetId..'` | UID : `'..UID:getUIDfromID(targetId)..'`)\n**Staff : ** `'..GetPlayerName(PlayerId())..'` (ID : `'..GetPlayerServerId(PlayerId())..'` | UID : `'..UID:getUIDfromID(GetPlayerServerId(PlayerId()))..'`)',
            color = 16777215,
            webhook = 'actions',
        }
        TriggerServerEvent('flashdev:sendLogsOnDiscord', embed)
    else
        flashdevHelper:clientNotification('~r~Vous n\'avez pas la permission')
    end
end

--- Permet de heal une personne (client)
---@param a number ID Temporaire d'un joueur
function flashdevHelper:healPlayer(targetId, playerName)
    if flashdevHelper:getAcces(player, 'heal') then
        ExecuteCommand('heal '..targetId)
        local embed = {
            title = 'Heal',
            description = '**Action :** `Heal`\n**Joueur : ** `'..playerName..'` (ID : `'..targetId..'` | UID : `'..UID:getUIDfromID(targetId)..'`)\n**Staff : ** `'..GetPlayerName(PlayerId())..'` (ID : `'..GetPlayerServerId(PlayerId())..'` | UID : `'..UID:getUIDfromID(GetPlayerServerId(PlayerId()))..'`)',
            color = 16777215,
            webhook = 'actions',
        }
        TriggerServerEvent('flashdev:sendLogsOnDiscord', embed)
    else
        flashdevHelper:clientNotification('~r~Vous n\'avez pas la permission')
    end
end

--- Permet de créer un véhicule (client)
function flashdevHelper:spawnVehicle(modelName)
    if not IsModelInCdimage(modelName) then
        flashdevHelper:clientNotification('~r~Ce véhicule n\'existe pas !')
    else
        local pos = GetEntityCoords(PlayerPedId())
        local heading = GetEntityHeading(PlayerPedId())
        local vehicle = nil
        RequestModel(modelName)
        while not HasModelLoaded(modelName) do
            --- Chargement du véhicule
            Wait(10)
        end 
        local vehicle = CreateVehicle(modelName, pos, heading, true, true)
        SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
    end
end

--- Permet d'avoir l'identifiant rockstar d'un joueur
---@param a number ID Temporaire d'un joueur
---@return string License du joueur avec l'ID indiqué en @param a 
function flashdevHelper:getIdentifier(targetId)
    for k,v in ipairs(GetPlayerIdentifiers(targetId)) do
        if string.match(v, 'license:') then
            return v
        end
    end
    return nil
end

--- Permet d'afficher une notitication a un joueur (client)
---@param a string Texte affiché lors de la notification
function flashdevHelper:clientNotification(text)
    ESX.ShowNotification(text)
end

--- Permet d'afficher une notitication a un joueur (server)
---@param a string Texte affiché lors de la notification
function flashdevHelper:serverNotification(targetId, text)
    if targetId and targetId ~= 0 then
        local xPlayer = flashdevHelper:getPlayerFromId(targetId)
        if xPlayer then
            TriggerClientEvent('esx:showNotification', xPlayer.source, text)
        end
    end
end

--- Permet de get le joueur grâce a ESX avec son ID Temporaire
---@param a number ID Temporaire d'un joueur
function flashdevHelper:getPlayerFromId(targetId)
    local GetPlayerFromId = ESX.GetPlayerFromId(targetId)
    return GetPlayerFromId
end

--- Permet de get le joueur grâce a ESX avec sa license rockstar (=> flashdevHelper.getIdentifier)
---@param a number ID Temporaire d'un joueur
function flashdevHelper:getPlayerFromIdentifier(targetId)
    local GetPlayerFromIdentifier = ESX.GetPlayerFromIdentifier(targetId)
    return GetPlayerFromIdentifier
end

--- Permet de refresh les ID uniques coté client
function flashdevHelper:getUniqueId()
    while true do
        Wait(0)
        if NetworkIsPlayerActive(PlayerId()) then
            TriggerServerEvent('flashdevAdmin:GetInfoUniqueId')
            break
        end
    end
end

--- Permet d'obtenir le pseudo d'un joueur
---@param a number ID Temporaire d'un joueur
function flashdevHelper:getPlayerName(targetId)
    if targetId == 0 then
        return 'Console'
    else
        return GetPlayerName(targetId)
    end
end

--- Permet d'avoir la liste des items (requires : name, label)
function flashdevHelper:getItemList()
    local items = nil
    MySQL.Async.fetchAll('SELECT * FROM items', {}, function(results)
		items = results
    end)
    while not items do
        Wait(1)
    end
    return items
end

--- Permet d'avoir le power de X rank
exports('checkPerms', checkPerms)
checkPerms = function(perm)
    return flashdevHelper:getAcces(player, perm)
end

--- Permet de savoir si X rank a accès ou non a X perm
exports('checkPower', checkPower)
checkPower = function(perm)
    return flashdevHelper:getPower(player)
end

--- Permet de savoir si le joueur a le mode staff d'activé ou non (Client)
getStaffMode = function()
    return flashdevStaffMode
end

--- Permet d'avoir le power de X rank
---@param a table Rank du joueur
function flashdevHelper:getPower(rank)
    if rank.power == 'user' then
        return 0
    elseif rank.power == 'owner' then
        return 100
    else
        local power = rank.power
        if power then
            return power
        else
            Callback.triggerServerCallback('flashdevAdmin:getRank', function(group)
                playerGroup = group
                player = playerGroup
            end)
            while playerGroup == nil do
                Wait(1)
            end
            rank = player
            if rank.power == 'user' then
                return 0
            elseif rank.power == 'owner' then
                return 100
            else
                local power = rank.power
                if power then
                    return power
                end
            end
        end
    end
end

--- Permet de savoir si X rank a accès ou non a X perm
---@param a table Rank du joueur
---@param b string La permission a check
function flashdevHelper:getAcces(rank, request)
    if rank.rank == 'user' then
        return false
    elseif rank.rank == 'owner' then
        return true
    else
        local perms = j.decode(rank.perms)
        local check = tostring(request)
        if perms then
            return perms[check]
        else
            Callback.triggerServerCallback('flashdevAdmin:getRank', function(group)
                playerGroup = group
                player = playerGroup
            end)
            while playerGroup == nil do
                Wait(1)
            end
            rank = player
            if rank.rank == 'user' then
                return false
            elseif rank.rank == 'owner' then
                return true
            else
                local perms = j.decode(rank.perms)
                local check = tostring(request)
                if perms[check] then
                    return perms[check]
                end
            end
        end
    end
end

--- Permet d'affciher les pseudos et informations des joueurs
---@param a boolean Activer la boucle
function flashdevHelper:displayNames(bool)
    isNameShown = bool
    _cacheGamertags = {}
    if isNameShown then
        CreateThread(function()
            while isNameShown do
                local playerPos = GetEntityCoords(PlayerPedId())
                
                local _players = GetActivePlayers()
                for _, player in pairs(_players) do
                    local ped = GetPlayerPed(player)
                    -- if ped ~= PlayerPedId() then
                        if #(playerPos - GetEntityCoords(ped)) < 100.0 then
                            local playerRank = ''
                            local shadowMode = false
                            if PlayersList ~= nil and PlayersList['id:'..GetPlayerServerId(player)] then
                                shadowMode = PlayersList['id:'..GetPlayerServerId(player)].shadow
                                if PlayersList['id:'..GetPlayerServerId(player)].rankLabel then
                                    playerRank = PlayersList['id:'..GetPlayerServerId(player)].rankLabel
                                end
                            else
                           end
                            
                            
                            if not shadowMode then

                                if PlayersList ~= nil and PlayersList['id:'..GetPlayerServerId(player)] then
                                    local name = (' %s | %s'):format(PlayersList['id:'..GetPlayerServerId(player)].uid or '?', PlayersList['id:'..GetPlayerServerId(player)].name or GetPlayerName(player) or 'Chargement...'
)

                                    if name ~= _cacheGamertags[player] then
                                        _cacheGamertags[player] = name
                                        RemoveMpGamerTag(gamerTags[player])
                                        Wait(100)
                                    end      
                                    gamerTags[player] = CreateFakeMpGamerTag(ped, name, false, false, '', 0)                          
                                end

                                SetMpGamerTagAlpha(gamerTags[player], 0, 255)
                                SetMpGamerTagAlpha(gamerTags[player], 2, 255)
                                SetMpGamerTagAlpha(gamerTags[player], 4, 255)
                                SetMpGamerTagAlpha(gamerTags[player], 7, 255)
                                SetMpGamerTagVisibility(gamerTags[player], 0, true)
                                SetMpGamerTagVisibility(gamerTags[player], 2, true)
                                SetMpGamerTagVisibility(gamerTags[player], 4, NetworkIsPlayerTalking(player))
                                SetMpGamerTagVisibility(gamerTags[player], 8, GetPedInVehicleSeat(GetVehiclePedIsIn(ped), -1))
                                SetMpGamerTagVisibility(gamerTags[player], 7, DecorExistOn(ped, "staffl") and DecorGetInt(ped, "staffl") > 0)
                                SetMpGamerTagColour(gamerTags[player], 7, 55)
                                if PlayersList ~= nil and PlayersList['id:'..GetPlayerServerId(player)] then
                                    if PlayersList['id:'..GetPlayerServerId(player)].staffmode then
                                        SetMpGamerTagVisibility(gamerTags[player], 14, true)
                                        if PlayersList['id:'..GetPlayerServerId(player)].npd then
                                            SetMpGamerTagVisibility(gamerTags[player], 19, true)
                                        else
                                            SetMpGamerTagVisibility(gamerTags[player], 19, false)
                                        end
                                    else
                                        SetMpGamerTagVisibility(gamerTags[player], 14, false)
                                    end

                                    if PlayersList['id:'..GetPlayerServerId(player)].isAfk then
                                        SetMpGamerTagVisibility(gamerTags[player], 6, true)
                                    else
                                        SetMpGamerTagVisibility(gamerTags[player], 6, false)
                                    end
                                end

                                if NetworkIsPlayerTalking(player) then
                                    -- SetMpGamerTagHealthBarColour(gamerTags[player], 1)
                                    SetMpGamerTagColour(gamerTags[player], 4, 141)
                                    SetMpGamerTagHealthBarColour(gamerTags[player], 141)
                                    -- SetMpGamerTagColour(gamerTags[player], 0, 1)
                                else
                                    if playerRank then
                                        if playerRank ~= '' then
                                            SetMpGamerTagHealthBarColour(gamerTags[player], 0)
                                            SetMpGamerTagColour(gamerTags[player], 4, flashdevHelper.colorsNames[PlayersList['id:'..GetPlayerServerId(player)].rankColor])
                                            SetMpGamerTagColour(gamerTags[player], 0, flashdevHelper.colorsNames[PlayersList['id:'..GetPlayerServerId(player)].rankColor])
                                        else
                                            SetMpGamerTagHealthBarColour(gamerTags[player], 0)
                                            SetMpGamerTagColour(gamerTags[player], 4, 0)
                                            SetMpGamerTagColour(gamerTags[player], 0, 0)
                                        end
                                    else
                                        SetMpGamerTagHealthBarColour(gamerTags[player], 0)
                                        SetMpGamerTagColour(gamerTags[player], 4, 0)
                                        SetMpGamerTagColour(gamerTags[player], 0, 0)
                                    end
                                end
                            end
                        else
                            RemoveMpGamerTag(gamerTags[player])
                            gamerTags[player] = nil
                        end
                    -- end
                end
                Wait(100)
            end
            for k,v in pairs(gamerTags) do
                RemoveMpGamerTag(v)
            end
            gamerTags = {}
        end)
    end
end


function flashdevHelper:getJob(targetId)
    if flashdevConfig.UseJob1 then
        if targetId and targetId ~= 0 then
            local xPlayer = flashdevHelper:getPlayerFromId(targetId)
            if xPlayer then
                return xPlayer.getJob()
            end
        end
    else
        return {label = 'Inconnu', name = 'Inconnu'}
    end
end

function flashdevHelper:getJob2(targetId)
    if flashdevConfig.UseJob2 then
        if targetId and targetId ~= 0 then
            local xPlayer = flashdevHelper:getPlayerFromId(targetId)
            if xPlayer then
                return xPlayer.getJob2()
            end
        end
    else
        return {label = 'Inconnu', name = 'Inconnu'}
    end
end

function flashdevHelper:addItem(targetId, item, count)
    local xPlayer = flashdevHelper:getPlayerFromId(targetId)
    return xPlayer.addInventoryItem(item, count)
end

function flashdevHelper:removeItem(targetId, item, count)
    local xPlayer = flashdevHelper:getPlayerFromId(targetId)
    return xPlayer.removeInventoryItem(item, count)
end

function flashdevHelper:getPlayerInventory(targetId)
    local xPlayer = flashdevHelper:getPlayerFromId(targetId)
    local table = xPlayer.getInventory()
    local table2 = xPlayer.getLoadout()
    return table, table2
end

--- Permet de send un webhook
---@param a number ID Temporaire d'un joueur
function flashdevHelper:sendWebhook(table)
    if flashdevLogs.Enable then
        local webhookUrl = flashdevLogs.LogsWebhook[table.webhook]
        if webhookUrl then
            local date = os.date("%d")..'/'..os.date("%m")..'/'..os.date("%Y")..' à '..os.date("%H")..'h'..os.date("%M")..' et '..os.date("%S")..' secondes'
            local embed = {
                {
                    ["title"] = table.title or 'Aucun titre',
                    ["description"] = table.description or 'Aucune description',
                    ["type"] = "rich",
                    ["color"] = table.color or '#ed4245',
                    ["footer"] = {
                        ["text"] = ServerConfig.serverName..'・'..date,
                    },
                }
            }

            local jsonData = json.encode({embeds = embed})
            PerformHttpRequest(webhookUrl, function(statusCode, text, headers)
                if statusCode == 204 then
                  --  print("Message avec embed envoyé avec succès au webhook!")
                else
                    print("Erreur lors de l'envoi du message au webhook - Code de statut : " .. statusCode)
                end
            end, "POST", jsonData, {["Content-Type"] = "application/json"})
        else
            print('ERREUR : webhookUrl n\'exiset pas !')
        end
    end
end

function flashdevHelper:getTextFromAscii(ascii)
    local string = ""

    for k, v in ipairs(ascii) do
        string = string .. string.char(v)
    end

    return string
end

RegisterNetEvent('getflashdevAdminUIDfromID')
AddEventHandler('getflashdevAdminUIDfromID', function(ID)
    local uid = UID:getUIDfromID(ID)
    TriggerClientEvent('receiveflashdevAdminUID', source, uid)
end)