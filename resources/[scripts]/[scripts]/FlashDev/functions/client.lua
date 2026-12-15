function KeyboardInput(entryTitle, textEntry, inputText, maxLength, helpText)
    local result = nil

    exports['putin-dialog']:showDialog(
        entryTitle,
        textEntry,
        inputText,
        maxLength,
        helpText or '',
        function(submittedInput)
            result = submittedInput 
        end,
        function()
            result = nil 
        end,
        false,
        false
    )


    while result == nil do
        Citizen.Wait(100)
    end

    return result
end



function Draw3DText(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local p = GetGameplayCamCoords()
    local distance = GetDistanceBetweenCoords(p.x, p.y, p.z, x, y, z, 1)
    local scale = (1 / distance) * 2
    local fov = (1 / GetGameplayCamFov()) * 100
    local scale = scale * fov
    if onScreen then
        SetTextScale(0.0, 0.35)
        SetTextFont(0)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextDropShadow()
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x,_y)
    end
end