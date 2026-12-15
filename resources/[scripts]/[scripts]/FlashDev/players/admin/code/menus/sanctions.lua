local submenusanc = RageUI.CreateSubMenu(mainMenu, 'Jail', 'MENU GESTION DES JAILS')

function menuGestPlayerSantions()
    RageUI.Button("Warn", nil, {}, true, {
        onSelected = function()
            local flashdevSanction = KeyboardInput('flashdevSanction', "Entrez la ~r~raison~s~ du warn sur le joueur " .. sanctionSelectedName, '', 30)
            if flashdevSanction then
                ExecuteCommand('warn ' .. PlayersList[selectedPlayer].source .. ' ' .. flashdevSanction)
            else
                flashdevHelper:clientNotification('~r~L\'action a été annulé')
            end
        end
    })

    RageUI.Button("Kick", nil, {}, true, {
        onSelected = function()
            local flashdevSanction = KeyboardInput('flashdevSanction', "Entrez la ~r~raison~s~ du kick sur le joueur " .. sanctionSelectedName, '', 30)
            if flashdevSanction then
                ExecuteCommand('kick ' .. PlayersList[selectedPlayer].source .. ' ' .. flashdevSanction)
            else
                flashdevHelper:clientNotification('~r~L\'action a été annulé')
            end
        end
    })

    RageUI.Button("Jail", nil, {RightLabel = "→"}, true, {}, submenusanc)

    RageUI.Button("Ban", nil, {}, true, {
        onSelected = function()
            local flashdevSanction = KeyboardInput('flashdevSanction', "Entrez le ~r~temps~s~ du ban (1j / 1h / 0)", '', 30)
            local flashdevSanction2 = KeyboardInput('flashdevSanction2', "Entrez la ~r~raison~s~ du ban sur le joueur " .. sanctionSelectedName, '', 30)
            if flashdevSanction and flashdevSanction2 then
                ExecuteCommand('ban ' .. PlayersList[selectedPlayer].source .. ' ' .. flashdevSanction .. ' ' .. flashdevSanction2)
            else
                flashdevHelper:clientNotification('~r~L\'action a été annulé')
            end
        end
    })
end

Citizen.CreateThread(function()
    while true do
        Wait(0)
        RageUI.IsVisible(submenusanc, function()
            RageUI.Button("30 minutes", nil, {}, true, {
                onSelected = function()
                    local raison = KeyboardInput('flashdevSanction', "Entrez la ~r~raison~s~ du jail sur le joueur " .. sanctionSelectedName, '', 30)
                    if raison then
                        ExecuteCommand('jail ' .. PlayersList[selectedPlayer].source .. ' 30m ' .. raison)
                    else
                        flashdevHelper:clientNotification('~r~L\'action a été annulée')
                    end
                end
            })

            RageUI.Button("1 heure", nil, {}, true, {
                onSelected = function()
                    local raison = KeyboardInput('flashdevSanction', "Entrez la ~r~raison~s~ du jail sur le joueur " .. sanctionSelectedName, '', 30)
                    if raison then
                        ExecuteCommand('jail ' .. PlayersList[selectedPlayer].source .. ' 1h ' .. raison)
                    else
                        flashdevHelper:clientNotification('~r~L\'action a été annulée')
                    end
                end
            })

            RageUI.Button("3 heures", nil, {}, true, {
                onSelected = function()
                    local raison = KeyboardInput('flashdevSanction', "Entrez la ~r~raison~s~ du jail sur le joueur " .. sanctionSelectedName, '', 30)
                    if raison then
                        ExecuteCommand('jail ' .. PlayersList[selectedPlayer].source .. ' 3h ' .. raison)
                    else
                        flashdevHelper:clientNotification('~r~L\'action a été annulée')
                    end
                end
            })

            RageUI.Button("~r~CHEAT - 3600 jours", "~r~Attention: Jail très long!", {}, true, {
                onSelected = function()
                    local raison = KeyboardInput('flashdevSanction', "Entrez la ~r~raison~s~ du jail sur le joueur " .. sanctionSelectedName, '', 30)
                    if raison then
                        ExecuteCommand('jail ' .. PlayersList[selectedPlayer].source .. ' 3600d ' .. raison)
                    else
                        flashdevHelper:clientNotification('~r~L\'action a été annulée')
                    end
                end
            })
        end)
    end
end)
