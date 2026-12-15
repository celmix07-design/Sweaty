

RegisterNetEvent('lakwipe:openclientmenu')
AddEventHandler('lakwipe:openclientmenu', function(target)

OpenLakwipeMenu(target)
end)
function KeyboardInput(entryTitle, textEntry, inputText, maxLength)
    AddTextEntry(entryTitle, textEntry)
    DisplayOnscreenKeyboard(1, entryTitle, "", inputText, "", "", "", maxLength)

    while UpdateOnscreenKeyboard() == 0 do
        Citizen.Wait(5)
    end

    local result = GetOnscreenKeyboardResult()
    
    if result then
        return result
    else
        return nil
    end
end

function OpenLakwipeMenu(SelectedPlayer)

    AdminMenu = {
        Base = {
            Title = "Wipe",
            HeaderColor = {255, 0, 0}
        },
        Data = {
            currentMenu = "Menu Wipe"
        },
        Events = {
            onSelected = function(self, _, btn, PMenu, menuData, currentButton, currentSlt, result)
                if btn.action == "wipeweapon" then 
					
                    local reason = KeyboardInput("ADMIN_WIPE", "Raison du wipe ?", "", 100)
                    if reason ~= nil and reason:match("%S") then
                        TriggerServerEvent('admin:WipeArme', tonumber(SelectedPlayer), btn.weaponname, reason)
           ESX.ShowNotification("L'arme "..btn.weaponlabel.." à bien été retiré !")
                        CloseMenu()
                    end
                end
            end,
        },
        Menu = {
            ["Menu Wipe"] = {
                b = {}  -- Initialisation de la table des boutons
            }
        }
    }

    ESX.TriggerServerCallback("lakwipe:getOtherPlayerData", function(data)
        for i = 1, #data.loadout, 1 do
            table.insert(AdminMenu.Menu["Menu Wipe"].b, {
                name = data.loadout[i].label,  -- Remplacez "fdz" par le nom de l'arme ou tout autre label pertinent
                action = "wipeweapon",
                weaponlabel = data.loadout[i].label,  -- Ajoutez le nom de l'arme pour pouvoir le récupérer dans l'événement

                weaponname = data.loadout[i].name,  -- Ajoutez le nom de l'arme pour pouvoir le récupérer dans l'événement
                slidemax = {"Wipe"}
            })
        end
        -- Ouvrir le menu après avoir rempli les boutons
        CreateMenu(AdminMenu)
    end, SelectedPlayer)
end
