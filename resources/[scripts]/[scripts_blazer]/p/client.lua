RegisterNetEvent('showImageOnScreen')
AddEventHandler('showImageOnScreen', function(imageUrl)
    -- Affiche l'image ou GIF via NUI avec un fond sombre
    SetNuiFocus(true, true)  -- Focus sur l'interface NUI
    SendNUIMessage({
        action = 'showImage',
        url = imageUrl
    })

    -- Masque l'image après 5 secondes
    Citizen.Wait(5000)

    -- Cache l'image après 5 secondes
    SetNuiFocus(false, false)
    SendNUIMessage({
        action = 'hideImage'
    })
end)

-- Permet de cacher l'image manuellement (ex : en appuyant sur 'Esc')
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if IsControlJustPressed(0, 177) then -- Si la touche "Retour" (Esc) est appuyée
            SetNuiFocus(false, false)
            SendNUIMessage({
                action = 'hideImage'
            })
        end
    end
end)
