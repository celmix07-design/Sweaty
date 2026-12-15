

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
end)


RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

-- MENU FUNCTION --

local open = false 
local mainMenu6 = RageUI.CreateMenu('Interaction', 'Interaction')
mainMenu6.Display.Header = true 
mainMenu6.Closed = function()
  FreezeEntityPosition(PlayerPedId(), false)
  open = false
end

function OpenArmuriePolice()
     if open then 
         open = false
         RageUI.Visible(mainMenu6, false)
         return
     else
         open = true 
         RageUI.Visible(mainMenu6, true)
         CreateThread(function()
         while open do 
            RageUI.IsVisible(mainMenu6,function() 
              
              RageUI.Separator("↓ ~r~   Déposer ses armes  ~s~↓")

              RageUI.Button("~r~Déposer ses armes", nil, {RightLabel = "→→"}, true , {
                onSelected = function() 
                  RemoveAllPedWeapons(PlayerPedId(), true)
                  ESX.ShowNotification("Vous avez ~r~déposé ~s~toutes vos ~r~armes ~s~!")
                  end
                })

                RageUI.Separator("↓ Récupèrer un équipement ↓")
                --if servicepolice then
                for k,v in pairs(cfg_police.armurie) do
                    RageUI.Button("Équipement ~r~"..v.grade, nil, { RightLabel = "→→" }, ESX.PlayerData.job.grade >= v.minimum_grade, {
                        onSelected = function()
                            local pPed = GetPlayerPed(-1)
                            for k,v in pairs(v.weapons) do
                              TriggerServerEvent('armurie:giveweapon', v)  
                              --GiveWeaponToPed(pPed, GetHashKey(v), 255, 1, 0)
                            end
                            ESX.ShowNotification("Armes de service récupérer.")
                        end,
                    })
                end
              --else
                --RageUI.Separator("~r~Vous n\'êtes pas en service")
             -- end

                end)
                Wait(0)
               end
            end)
         end
      end
      

----OUVRIR LE MENU------------

local position = {
	{x = -1098.77, y = -826.18, z = 14.28} 
}

Citizen.CreateThread(function()
    while true do

      local wait = 750

        for k in pairs(position) do
        if ESX.PlayerData.job and ESX.PlayerData.job.name == 'police' then 
            local plyCoords = GetEntityCoords(PlayerPedId(), false)
            local dist = Vdist(plyCoords.x, plyCoords.y, plyCoords.z, position[k].x, position[k].y, position[k].z)

            if dist <= 5.0 then
            wait = 0
            DrawMarker(6, 479.0859, -996.757,  29.71, 0.0, 0.0, 0.0, -90.0, 0.0, 0.0, 1.0, 1.0, 1.0, 69, 112, 246, 150, false, true, 2, true, false, false, false)  

        
            if dist <= 1.0 then
               wait = 0
                Visual.Subtitle("Appuyer sur ~r~[E]~s~ pour intéragir", 1) 
                if IsControlJustPressed(1,51) then
                  FreezeEntityPosition(PlayerPedId(), true)
                    OpenArmuriePolice()
            end
        end
    end
    end
    Citizen.Wait(wait)
    end
end
end)