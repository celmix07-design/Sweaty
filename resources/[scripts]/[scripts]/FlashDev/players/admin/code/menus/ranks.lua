local edition = nil
local permissions = nil
local first = true
local saved = false
local colorToNb = {
    ['red'] = 1,
    ['orange'] = 2,
    ['yellow'] = 3,
    ['green'] = 4,
    ['blue'] = 5,
    ['purple'] = 6,
    ['gray'] = 7,
    ['white'] = 8,
    ['black'] = 9,
}

local policeCount = 0

RegisterNetEvent('flashdev:refreshClientSideRanks')
AddEventHandler('flashdev:refreshClientSideRanks', function(refreshTable)
    RanksList = refreshTable
end)

function MenuRank()
    RageUI.Button('Crée un nouveau rank', nil, { RightLabel = flashdevConfig.RightLabel }, true, {
        onSelected = function()
            first = false
            edition = nil
        end,
    }, adminRankscreate)
    if j.encode(RanksList) == '[]' then
        RageUI.Separator('~r~Chargement des ranks...')
    else
        for x, b in pairs(RanksList) do
            if b.rank == 'owner' then
                RageUI.Button(''..colorsText[b.color]..'['..b.label..']~s~', 'Impossible de modifier ou de supprimer\nNom du rank : '..colorsText[b.color]..''..b.rank..'\n~s~Power du rank : '..colorsText[b.color]..''..b.power..'', { RightLabel = flashdevConfig.RightLabel }, false, {})
            else
                RageUI.Button(''..colorsText[b.color]..'['..b.label..']~s~', 'Nom du rank : '..colorsText[b.color]..''..b.rank..'\n~s~Power du rank : '..colorsText[b.color]..''..b.power..'~s~', { RightLabel = 'Modifier '..flashdevConfig.RightLabel }, true, {
                    onSelected = function()
                        first = true
                        edition = b
                        permissions = j.decode(b.perms)
                        paramRank = {
                            rank = b.rank,
                            label = b.label,
                            power = b.power,
                            color = b.color,
                        }
                        paraColorList.Index = colorToNb[b.color]
                    end,
                }, adminRankscreate)
            end
        end
    end
end

function MenuBuilders()
    -- Ouvre le menu RageUI avec les boutons définis
    RageUI.Button("Gang Builders", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            ExecuteCommand("")  -- Remplace par la commande souhaitée
        end,
    })

    RageUI.Button("Drogues Builders", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            ExecuteCommand("")  -- Remplace par la commande souhaitée
        end,
    })

    RageUI.Button("Event Builders", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            ExecuteCommand("")  -- Remplace par la commande souhaitée
        end,
    })

    RageUI.Button("Zone Safe", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            ExecuteCommand("")  -- Remplace par la commande souhaitée
        end,
    })
end

function MenuGestionServ()
 
    local weatherTypes = {
        [GetHashKey("CLEAR")] = "Clair",
        [GetHashKey("EXTRASUNNY")] = "Très Ensoleillé",
        [GetHashKey("CLOUDS")] = "Nuageux",
        [GetHashKey("OVERCAST")] = "Couvert",
        [GetHashKey("RAIN")] = "Pluie",
        [GetHashKey("THUNDER")] = "Orage",
        [GetHashKey("SMOG")] = "Smog",
        [GetHashKey("FOGGY")] = "Brumeux",
        [GetHashKey("XMAS")] = "Neige",
        [GetHashKey("SNOWLIGHT")] = "Légère Neige",
        [GetHashKey("BLIZZARD")] = "Tempête de Neige"
    }


    RageUI.Button("Changer le temps", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local hour = KeyboardInput("flashdev","Entrez l'heure (0-23)", "", 2)
            local minutes = KeyboardInput("flashdev","Entrez les minutes (0-59)", "", 2)
            if hour and minutes then
                ExecuteCommand("time " .. hour .. " " .. minutes)
            end
        end,
    })

    RageUI.Button("Changer la météo", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local weather = KeyboardInput("flashdev","Entrez la météo souhaitée (e.g. CLEAR, RAIN)", "", 10)
            if weather then
                ExecuteCommand("weather " .. weather)
            end
        end,
    })

    RageUI.Button("Freeze Le Temps", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("freezetime")
            end
        end,
    })

    RageUI.Button("Freeze La Météo", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("freezeweather")
            end
        end,
    })

    RageUI.Button("Soleil", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("weather extrasunny")
            end
        end,
    })

    RageUI.Button("6h00", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("time 6 00")
            end
        end,
    })

    RageUI.Button("12h00", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("time 12 00")
            end
        end,
    })

    RageUI.Button("18h00", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("time 18 00")
            end
        end,
    })

    RageUI.Button("00h00", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("time 00 00")
            end
        end,
    })

    RageUI.Button("Affichage des paramètres actuels", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local currentHour, currentMinute = GetClockHours(), GetClockMinutes()
            local currentWeatherHash, _ = GetWeatherTypeTransition()
            local currentWeather = weatherTypes[currentWeatherHash] or "Inconnu"

            ESX.ShowNotification("Heure actuelle : ~b~" .. currentHour .. ":" .. (currentMinute < 10 and "0" or "") .. currentMinute .. "~s~\nMétéo actuelle : ~g~" .. currentWeather)

            print("Heure actuelle : " .. currentHour .. ":" .. currentMinute)
            print("Météo actuelle : " .. currentWeather)
        end,
    })

    RageUI.Button("Alerte météo", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local title = "~r~Annonce météo"
            local weatherAlert = KeyboardInput("flashdev","Entrez l'alerte météo (e.g. Tempête)", "", 50)
            if weatherAlert then
                TriggerEvent('surveillance:announce', title, weatherAlert, 10)
            end
        end,
    })

    RageUI.Button("Creer un Gang", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("creategang")
            end
        end,
    })

    RageUI.Button("Modifier un Gang", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("gestiongang")
            end
        end,
    })

    RageUI.Button("Redémarrer un script", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local scriptName = KeyboardInput("Entrez le nom du script", "", 20)
            if scriptName then
                ExecuteCommand("restart " .. scriptName)
                ESX.ShowNotification("Script ~b~" .. scriptName .. "~s~ redémarré.")
            end
        end,
    })

    RageUI.Button("Stopper un script", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local scriptName = KeyboardInput("Entrez le nom du script", "", 20)
            if scriptName then
                ExecuteCommand("stop " .. scriptName)
                ESX.ShowNotification("Le script ~b~" .. scriptName .. "~s~ a bien été stoppé.")
            end
        end,
    })

    RageUI.Button("Start un script", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local scriptName = KeyboardInput("Entrez le nom du script", "", 20)
            if scriptName then
                ExecuteCommand("start " .. scriptName)
                ESX.ShowNotification("Le script ~b~" .. scriptName .. "~s~ a bien été démarré.")
            end
        end,
    })

    RageUI.Button("Refresh Ressources", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            local confirm = KeyboardInput("flashdev","Etes-vous sûr ? (Oui/Non)", "", 3)
            if confirm and confirm:lower() == "oui" then
                ExecuteCommand("refresh")
            end
        end,
    })

    RageUI.Button("Vider Le Serveur", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            RemoveAllVehicles()
            RemoveAllProps()
            RemoveAllPeds()
            flashdevHelper:clientNotification("Le serveur à été vidé avec succès.")
        end,
    })
end









function RemoveAllVehicles()
    local vehicles = GetAllVehicles()
    for _, vehicle in ipairs(vehicles) do
        if DoesEntityExist(vehicle) then
            DeleteEntity(vehicle)
        end
    end
end

-- Supprimer tous les props
function RemoveAllProps()
    local props = GetAllObjects()
    for _, prop in ipairs(props) do
        if DoesEntityExist(prop) then
            DeleteEntity(prop)
        end
    end
end

-- Supprimer tous les peds
function RemoveAllPeds()
    local peds = GetAllPeds()
    for _, ped in ipairs(peds) do
        if DoesEntityExist(ped) then
            DeleteEntity(ped)
        end
    end
end

function GetAllVehicles()
    local vehicles = {}
    for vehicle in EnumerateVehicles() do
        table.insert(vehicles, vehicle)
    end
    return vehicles
end

-- Fonction pour récupérer tous les props (si ce n'est pas déjà implémenté)
function GetAllObjects()
    local objects = {}
    for object in EnumerateObjects() do
        table.insert(objects, object)
    end
    return objects
end

-- Fonction pour récupérer tous les peds (si ce n'est pas déjà implémenté)
function GetAllPeds()
    local peds = {}
    for ped in EnumeratePeds() do
        table.insert(peds, ped)
    end
    return peds
end
function EnumerateVehicles()
    return coroutine.wrap(function()
        local handle, vehicle = FindFirstVehicle()
        local success
        repeat
            coroutine.yield(vehicle)
            success, vehicle = FindNextVehicle(handle)
        until not success
        EndFindVehicle(handle)
    end)
end

function EnumerateObjects()
    return coroutine.wrap(function()
        local handle, object = FindFirstObject()
        local success
        repeat
            coroutine.yield(object)
            success, object = FindNextObject(handle)
        until not success
        EndFindObject(handle)
    end)
end

function EnumeratePeds()
    return coroutine.wrap(function()
        local handle, ped = FindFirstPed()
        local success
        repeat
            coroutine.yield(ped)
            success, ped = FindNextPed(handle)
        until not success
        EndFindPed(handle)
    end)
end

function MenuCheat()
    RageUI.Button("Supprimer tous les véhicules", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            RemoveAllVehicles()
            flashdevHelper:clientNotification("Tous les véhicules ont été supprimés.")
        end,
    })

    RageUI.Button("Supprimer tous les props", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            RemoveAllProps()
            flashdevHelper:clientNotification("Tous les props ont été supprimés.")
        end,
    })

    RageUI.Button("Supprimer tous les peds", nil, { RightLabel = "→→" }, true, {
        onSelected = function()
            RemoveAllPeds()
            flashdevHelper:clientNotification("Tous les peds ont été supprimés.")
        end,
    })
end



local distanceList = {5, 10, 25, 50}
local selectedDistanceIndex = 1


function EnumerateObjects()
    return coroutine.wrap(function()
        local handle, object = FindFirstObject()
        local success
        repeat
            coroutine.yield(object)
            success, object = FindNextObject(handle)
        until not success
        EndFindObject(handle)
    end)
end


function DeletePropsInRadius(radius)
    local playerPed = PlayerPedId()
    local playerPos = GetEntityCoords(playerPed)

    for prop in EnumerateObjects() do
        local propPos = GetEntityCoords(prop)
        local distance = #(playerPos - propPos)

        if distance <= radius then
            SetEntityAsMissionEntity(prop, true, true)
            DeleteObject(prop)
        end
    end
    print("Tous les props ont été supprimés dans un rayon de " .. radius .. " mètres")
end

-- Fonction pour afficher le menu RageUI
function MenuProps()
    RageUI.List("Supprimer les props dans un rayon de", distanceList, selectedDistanceIndex, nil, {}, true, {
        onListChange = function(index)
            selectedDistanceIndex = index
        end,
        
        onSelected = function()
            local selectedDistance = distanceList[selectedDistanceIndex]
            DeletePropsInRadius(selectedDistance)
        end
    })
end

function MenuZoneLegal()
    RageUI.Button("Police", nil, {}, true, {
        onSelected = function()
        end
    }, legal)
end



function MenuLegal()
    RageUI.Button("Se téléporter", "Vous téléporte au poste de police.", {}, true, {
        onSelected = function()
            local pos = flashdevConfig.PoliceStation
            SetEntityCoords(PlayerPedId(), pos.x, pos.y, pos.z)
            ESX.ShowNotification("Vous avez été téléporté au poste de police.")
        end
    })

    -- Bouton pour définir un joueur comme Police
    RageUI.Button("Définir un joueur comme Police", "Entrer l'ID du joueur.", {}, true, {
        onSelected = function()
            local playerIdInput = KeyboardInput("flashdev_search","Entrez l'ID du joueur à définir comme police", "", 5)
            if playerIdInput and tonumber(playerIdInput) then
                    ExecuteCommand("setjob " .. playerIdInput.. " police 4")
            else
                ESX.ShowNotification("Entrée invalide. Veuillez entrer un ID valide.")
            end
        end
    })

    -- Faux bouton pour afficher le nombre de policiers
    RageUI.Button("Nombre de policiers", nil, {RightLabel = tostring(policeCount)}, true, {})
end

function  MenuZoneIllegal()
    RageUI.Button("Police", nil, {}, true, {
        onSelected = function()
            -- Récupère les coordonnées du poste de police depuis flashdevConfig
            local pos = flashdevConfig.PoliceStation
            -- Téléporte le joueur à ces coordonnées
            SetEntityCoords(PlayerPedId(), pos.x, pos.y, pos.z)
            ESX.ShowNotification("Vous avez été téléporté au poste de police.")
        end
    })
end


function MenuCreateRank()
    RageUI.Button('Restaurer les paramètres', nil, {RightLabel = "🗑"}, true, {
        onSelected = function()
            for k, v in pairs(paramList) do
                v.default = false
            end
            paramRank = {
                rank = nil,
                label = nil,
                power = nil,
                perms = nil,
                color = 'red',
            }
        end
    })
    if not edition then
        if paramRank.rank ~= nil and paramRank.label ~= nil and paramRank.power ~= nil then
            RageUI.Button('Créer le nouveau rank', nil, {RightBadge = RageUI.BadgeStyle.Tick}, true, {
                onSelected = function()
                    TriggerServerEvent('flashdev:createNewRank', paramRank, paramList)
                end
            })
        else
            RageUI.Button('Créer le nouveau rank', nil, {RightBadge = RageUI.BadgeStyle.Tick}, false, {})
        end
        Separator('Créer un nouveau rank')
    else
        RageUI.Button('~g~Enregistrer les modifications', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                flashdevHelper:clientNotification('~g~Modifications sauvegardés')
                TriggerServerEvent('flashdev:saveRank', paramRank, permissions)
            end
        })
        RageUI.Button('~r~Supprimer ce rank', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                local text = KeyboardInput('flashdev', "Entrez \"~r~confirmer~s~\" pour supprimer le rank", '', 20)
                if text == 'confirmer' then
                    flashdevHelper:clientNotification('~g~Suppression effectué !')
                    TriggerServerEvent('flashdev:deleteRank', edition.rank)
                    RageUI.GoBack()
                else
                    flashdevHelper:clientNotification('~r~Vous avez annulé la supression')
                end
            end
        })
        Separator('Édition du rank : '..edition.label)
    end
    if paramRank.rank then
        if not edition then
            RageUI.Button('Définir le nom du rank', nil, {RightLabel = paramRank.rank}, true, {
                onSelected = function()
                    paramRank.rank = KeyboardInput('flashdevMsg', "Entrez le ~r~nom~s~ du rank ~c~(Pas de maj, pas d'espace)", '', 16)
                end
            })
        else
            RageUI.Button('Définir le nom du rank', 'Impossible de modifier le nom du rank', {RightLabel = flashdevConfig.RightLabel}, false, {})
        end
    else
        if not edition then
            RageUI.Button('Définir le nom du rank', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
                onSelected = function()
                    paramRank.rank = KeyboardInput('flashdevMsg', "Entrez le ~r~nom~s~ du rank ~c~(Pas de maj, pas d'espace)", '', 16)
                end
            })
        else
            RageUI.Button('Définir le nom du rank', 'Impossible de modifier le nom du rank', {RightLabel = flashdevConfig.RightLabel}, false, {})
        end
    end
    if paramRank.label then
        RageUI.Button('Définir le label du rank', nil, {RightLabel = paramRank.label}, true, {
            onSelected = function()
                paramRank.label = KeyboardInput('flashdevMsg', "Entrez le ~r~label~s~ du rank", '', 32)
            end
        })
    else
        RageUI.Button('Définir le label du rank', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onSelected = function()
                paramRank.label = KeyboardInput('flashdevMsg', "Entrez le ~r~label~s~ du rank", '', 32)
            end
        })
    end
    if paramRank.power then
        RageUI.Button('Définir le power du rank', nil, {RightLabel = paramRank.power}, true, {
            onSelected = function()
                paramRank.power = KeyboardInput('flashdevMsg', "Entrez le ~r~power~s~ du rank ~c~(1 - 99)", '', 2)
                if tonumber(paramRank.power) > 100 then
                    paramRank.power = nil
                    flashdevHelper:clientNotification('~r~Le grade le plus haut doit être owner !')
                else
                    if tonumber(paramRank.power) == 0 then
                        paramRank.power = nil
                        flashdevHelper:clientNotification('~r~Le minimum de power est de 1 !')
                    end
                end
            end
        })
    else
        RageUI.Button('Définir le power du rank', nil, {RightLabel = flashdevConfig.RightLabel}, true, {
            onSelected = function()
                paramRank.power = KeyboardInput('flashdevMsg', "Entrez le ~r~power~s~ du rank ~c~(1 - 99)", '', 2)
                if tonumber(paramRank.power) then
                    if tonumber(paramRank.power) > 100 then
                        paramRank.power = nil
                        flashdevHelper:clientNotification('~r~Le grade le plus haut doit être owner !')
                    else
                        if tonumber(paramRank.power) == 0 then
                            paramRank.power = nil
                            flashdevHelper:clientNotification('~r~Le minimum de power est de 1 !')
                        end
                    end
                else
                    paramRank.power = nil
                end
            end
        })
    end
    RageUI.List("Attribuer la couleur", paraColorList, (paraColorList.Index or 1), false, {}, true, {
        onListChange = function(Index)
            paraColorList.Index = Index
            paramRank.color = colorsNb[''..Index..''] -- en anglais
            print(paramRank.color)
        end,
        onSelected = function(Index)
        end
    })
    Separator('Gestion des permissions')
    if not edition then
        RageUI.Button('Attribuer toutes les permissions', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                for k, v in pairs(paramList) do
                    v.default = true
                end
            end
        })
    else
        RageUI.Button('Attribuer toutes les permissions', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                for k, v in pairs(paramList) do
                    permissions[v.name] = true
                end
            end
        })
    end
    if not edition then
        for k, v in pairs(paramList) do
            if v.label ~= nil then
                if v.default then
                    RageUI.Checkbox('~g~'..v.label, nil, v.default, {}, {
                        onSelected = function(Index)
                            v.default = Index
                        end
                    })
                else
                    RageUI.Checkbox(v.label, nil, v.default, {}, {
                        onSelected = function(Index)
                            v.default = Index
                        end
                    })
                end
            end
        end
    else
        for k, v in pairs(paramList) do
            if permissions then
                if v.label ~= nil then
                    local request = v.name
                    local check = tostring(request)
                    if permissions[check] then
                        RageUI.Checkbox('~g~'..v.label, nil, permissions[check], {}, {
                            onSelected = function(Index)
                                permissions[check] = Index
                            end
                        })
                    else
                        RageUI.Checkbox(v.label, nil, permissions[check], {}, {
                            onSelected = function(Index)
                                permissions[check] = Index
                            end
                        })
                    end
                end
            end
        end
    end
    --[[
            paramRank = {
                rank = nil,
                label = nil,
                power = nil,
                perms = nil,
                color = 'red',
            }
    ]]
    if not edition then
        if paramRank.rank ~= nil and paramRank.label ~= nil and paramRank.power ~= nil then
            RageUI.Button('Créer le nouveau rank', nil, {RightBadge = RageUI.BadgeStyle.Tick}, true, {
                onSelected = function()
                    TriggerServerEvent('flashdev:createNewRank', paramRank, paramList)
                end
            })
        else
            RageUI.Button('Créer le nouveau rank', nil, {RightBadge = RageUI.BadgeStyle.Tick}, false, {})
        end
    else
        RageUI.Button('~r~Enregistrer les modifications', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                flashdevHelper:clientNotification('~g~Modifications sauvegardés')
                TriggerServerEvent('flashdev:saveRank', paramRank, paramList)
            end
        })
    end
end