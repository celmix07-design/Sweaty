
-- Blips

CreateThread(function()
    for k,v in pairs(ServerConfigLTD.PositionShop) do
        local blip = AddBlipForCoord(v.x, v.y, v.z)
        SetBlipSprite(blip, ServerConfigLTD.BlipSprite)
        SetBlipColour(blip, ServerConfigLTD.BlipColor)
        SetBlipScale(blip, ServerConfigLTD.BlipScale)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(ServerConfigLTD.BlipName)
        EndTextCommandSetBlipName(blip)
    end
    while true do
        timer = 750
        local playerCoords = GetEntityCoords(PlayerPedId())
        for k,v in pairs(ServerConfigLTD.PositionShop) do
            local distance = #(playerCoords - vector3(v.x, v.y, v.z))
            if distance < ServerConfigLTD.drawDistance then
                timer = 0
                DrawMarker(
                    ServerConfig.Marker.type, 
                    v.x, v.y, v.z - 0.98,
                    0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
                    ServerConfig.Marker.x, ServerConfig.Marker.y, ServerConfig.Marker.z,
                    ServerConfig.Marker.r, ServerConfig.Marker.g, ServerConfig.Marker.b,
                    ServerConfig.Marker.a, false, false, 2, ServerConfig.Marker.rotate, nil, nil, false
                )
                if distance < ServerConfigLTD.itrDistance then
                    ESX.ShowHelpNotification(ServerConfigLTD.TextMarker)
                    if IsControlJustPressed(0, ServerConfigLTD.KeyBindOpenMenu) then
                        ShopMenu()
                    end
                end
            elseif distance > 5.0 and distance < 15.0 then
                timer = 750
            end
        end
        Wait(timer)
    end
end)

