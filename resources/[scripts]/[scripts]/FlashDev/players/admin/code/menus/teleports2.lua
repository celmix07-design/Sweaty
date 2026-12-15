function MenuTeleport2() 
    RageUI.List('Téléportations rapide', flashdevConfig.FastTravel, IndexFasttravel, nil, {}, true, {
        onListChange = function(Index, Item)
            IndexFasttravel = Index;
        end,
        onSelected = function(Index, Item)
            TriggerServerEvent('flashdev:SetPedToCoords', sanctionSelectedId, sanctionSelectedId, Item.Position)
        end
    })
    RageUI.Button('Crée une nouvelle téléportation', nil, { RightLabel = flashdevConfig.RightLabel }, true, {
        onSelected = function()
            flashdevCreatetp = KeyboardInput('flashdevCreatetp', "Entrez le "..ServerConfig.color.."nom~s~ de la téléportation", '', 20)
            if flashdevCreatetp ~= '' or flashdevCreatetp ~= nil then
                Coords = GetEntityCoords(PlayerPedId())
            else
                flashdevHelper:clientNotification('~r~Veuillez donner un nom au votre téléportation custom !')
            end
        end,
        onActive = function()
            if Coords ~= nil then
                DrawMarker(21, Coords, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 245, 66, 66, 255, true, true, p19, true)                                
            end
        end
    })
    if Coords ~= nil then
        RageUI.Button('Changer la position', nil, { RightLabel = flashdevConfig.RightLabel }, true, {
            onSelected = function()
                Coords = GetEntityCoords(PlayerPedId())
            end,
            onActive = function()
                if Coords ~= nil then
                    DrawMarker(21, Coords, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 245, 66, 66, 255, true, true, p19, true)                                
                end
            end
        })
        RageUI.Button('~g~Confirmer la création', nil, {RightBadge = RageUI.BadgeStyle.Tick}, true, {
            onSelected = function()
                TriggerServerEvent('flashdevAdmi:CreateCustomTP', flashdevCreatetp, Coords)
                flashdevHelper:clientNotification('~g~La téléportation a été crée !')
                flashdevCreatetp = nil
                Coords = nil
                CreateThread(function()
                    Wait(100)
                    Callback.triggerServerCallback('flashdevAdmin:getTP', function(tp)
                        TpList = tp
                    end)
                end)
            end,
            onActive = function()
                if Coords ~= nil then
                    DrawMarker(21, Coords, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 245, 66, 66, 255, true, true, p19, true)                                
                end
            end
        })
        RageUI.Button('~r~Annuler la création', nil, {RightBadge = RageUI.BadgeStyle.Alert}, true, {
            onSelected = function()
                flashdevHelper:clientNotification('~r~La création a été annulé !')
                flashdevCreatetp = nil
                Coords = nil
            end,
            onActive = function()
                if Coords ~= nil then
                    DrawMarker(21, Coords, 0.0, 0.0, 0.0, 0.0,0.0,0.0, 0.3,0.3, 0.3, 245, 66, 66, 255, true, true, p19, true)                                
                end
            end
        })
    end
    RageUI.Checkbox("Mode suppression", nil, adminDeletemode, { }, {
        onSelected = function(Index)
            adminDeletemode = Index
        end
    })
    Separator('Vos téléportations custom')
    if TpList == nil then
        if json.encode(TpList) ~= '[]' then
            RageUI.Separator()
            RageUI.Separator('~r~Chargement de vos données...')
            RageUI.Separator()
        else
            RageUI.Separator()
            RageUI.Separator('~r~Vous n\'avez pas de téléportation définie !')
            RageUI.Separator()
        end
    else
        for k,v in pairs(TpList) do 
            if adminDeletemode then
                RageUI.Button(v.label, 'UUID : '..v.id, { RightLabel = '🗑' }, true, {
                    onSelected = function()
                        TriggerServerEvent('flashdevAdmin:DeleteCustomTP', v.id)
                        CreateThread(function()
                            Wait(100)
                            Callback.triggerServerCallback('flashdevAdmin:getTP', function(tp)
                                TpList = tp
                            end)
                        end)
                    end
                })
            else
                RageUI.Button(v.label, nil, { RightLabel = flashdevConfig.RightLabel }, true, {
                    onSelected = function()
                        --print(tonumber(json.decode(v.coords.x)), tonumber(json.decode(v.coords.y)), tonumber(json.decode(v.coords.z)))
                        TriggerServerEvent('flashdev:SetPedToCoords', sanctionSelectedId, 0, json.decode(v.coords.x), json.decode(v.coords.y), json.decode(v.coords.z))
                        --SetEntityCoords(PlayerPedId(), json.decode(v.coords.x), json.decode(v.coords.y), json.decode(v.coords.z))
                    end
                })
            end
        end
    end
end