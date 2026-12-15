ESX = nil


RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
end)


RegisterNetEvent('esx:setjob')
AddEventHandler('esx:setjob', function(job)
    ESX.PlayerData.job = job
end)

-- MenuFouille
local Items = {}      
local Armes = {}    
local ArgentSale = {} 
local PlayerData = {}

local function getPlayerInv(player)
	Items = {}
	Armes = {}
	ArgentSale = {}
	
	ESX.TriggerServerCallback('gouv:getOtherPlayerData', function(data)
		for i=1, #data.accounts, 1 do
			if data.accounts[i].name == 'black_money' and data.accounts[i].money > 0 then
				table.insert(ArgentSale, {
					label    = ESX.Math.Round(data.accounts[i].money),
					value    = 'black_money',
					itemType = 'item_account',
					amount   = data.accounts[i].money
				})
	
				break
			end
		end
	
		for i=1, #data.weapons, 1 do
			table.insert(Armes, {
				label    = ESX.GetWeaponLabel(data.weapons[i].name),
				value    = data.weapons[i].name,
				right    = data.weapons[i].ammo,
				itemType = 'item_weapon',
				amount   = data.weapons[i].ammo
			})
		end
	
		for i=1, #data.inventory, 1 do
			if data.inventory[i].count > 0 then
				table.insert(Items, {
					label    = data.inventory[i].label,
					right    = data.inventory[i].count,
					value    = data.inventory[i].name,
					itemType = 'item_standard',
					amount   = data.inventory[i].count
				})
			end
		end
	end, GetPlayerServerId(player))
end

grade = {}
local open = false 
local mainMenu = RageUI.CreateMenu('', 'interaction')
local subMenu = RageUI.CreateSubMenu(mainMenu,'', 'interaction')
local subMenu1 = RageUI.CreateSubMenu(mainMenu,'', 'interaction')
local subMenu2 = RageUI.CreateSubMenu(mainMenu,'', 'interaction')
mainMenu.Display.Header = true 
mainMenu.Closed = function()
  open = false
end


function OpenMenuGouv()
	if open then 
		open = false
		RageUI.Visible(mainMenu, false)
		return
	else
		open = true 
		RageUI.Visible(mainMenu, true)
		CreateThread(function()
		while open do 
		   RageUI.IsVisible(mainMenu,function() 

			RageUI.Checkbox("Prendre son service", nil, servicegouv, {}, {
                onChecked = function(index, items)
                    servicegouv = true
					ESX.ShowNotification("~g~Vous avez pris votre service !")
                end,
                onUnChecked = function(index, items)
                    servicegouv = false
					ESX.ShowNotification("~b~Vous avez quitter votre service !")
                end
            })

			if servicegouv then

			RageUI.Separator("↓ ~b~Annonces ~s~↓")

			RageUI.Button("Annonces", nil, {RightLabel = "→→"}, true , {
				onSelected = function()
				end
			}, subMenu1)

			RageUI.Separator("↓ ~b~Gestion ~s~↓")

			RageUI.Button("Gestion Citoyen", nil, {RightLabel = "→→"}, true , {
				onSelected = function()
				end
			}, subMenu2)


		end
		end)

        RageUI.IsVisible(subMenu2,function()

            local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
            if closestPlayer ~= -1 and closestDistance < 3 then
				RageUI.Button("Fouiller", nil, {RightLabel = "→"}, true, {
					onSelected = function() 
						if closestDistance <= 5.0 then 
							getPlayerInv(closestPlayer)
							ExecuteCommand("me fouille l'individu")	
						end
					end,
				}, subMenu)
            else
                RageUI.Button("~b~Personne autour de toi !", nil, {}, false, {})
            end

			local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
			RageUI.Button("Menotter/démenotter", nil, {RightLabel = "→"}, true, {
				onSelected = function() 
					local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
   
					if closestPlayer == -1 or closestDistance > 3.0 then
					ESX.ShowNotification('Aucun joueur proche')
				else
					TriggerServerEvent('gouv:handcuff', GetPlayerServerId(closestPlayer))
				end
			end
		})


	local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
	RageUI.Button("Escorter", nil, {RightLabel = "→"}, true, {
		onSelected = function() 
			local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
   
			if closestPlayer == -1 or closestDistance > 3.0 then
			ESX.ShowNotification('Aucun joueur proche')
		else
			TriggerServerEvent('gouv:drag', GetPlayerServerId(closestPlayer))
		end
	end
})



      local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
      RageUI.Button("Mettre dans un véhicule", nil, {RightLabel = "→"}, true, {
	       onSelected = function() 
		local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
   
		if closestPlayer == -1 or closestDistance > 3.0 then
		ESX.ShowNotification('Aucun joueur proche')
	else
		TriggerServerEvent('gouv:putInVehicle', GetPlayerServerId(closestPlayer))
	end
end
})

      local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
      RageUI.Button("Sortir du véhicule", nil, {RightLabel = "→"}, true, {
	     onSelected = function() 
			local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
   
		if closestPlayer == -1 or closestDistance > 3.0 then
		ESX.ShowNotification('Aucun joueur proche')
	else
		 TriggerServerEvent('gouv:OutVehicle', GetPlayerServerId(closestPlayer))
	 end
  end
  })

end)

  RageUI.IsVisible(subMenu,function()

	local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
    
	RageUI.Separator("↓ ~b~Argent(s) sale(s) ~s~↓")
	for k,v  in pairs(ArgentSale) do
		RageUI.Button("Argent sale :", nil, {RightLabel = "~g~"..v.label.."$"}, true, {
			onSelected = function() 
				--local combien = KeyboardInput("Combien ?", '' , '', 8)
				--if tonumber(combien) > v.amount then
					--RageUI.Popup({message = "~b~quantité invalide"})
				--else
					--TriggerServerEvent('gouv:confiscatePlayerItem', GetPlayerServerId(closestPlayer), v.itemType, v.value, tonumber(combien))
				--end
				--RageUI.GoBack()
			end
		})
	end

	RageUI.Separator("↓ ~b~Objet(s) ~s~↓")
	for k,v  in pairs(Items) do
		RageUI.Button(v.label, nil, {RightLabel = "~g~x"..v.right}, true, {
			onSelected = function() 
				--local combien = KeyboardInput("Combien ?", '' , '', 8)
				--if tonumber(combien) > v.amount then
					--RageUI.Popup({message = "~b~quantité invalide"})
				--else
					--TriggerServerEvent('gouv:confiscatePlayerItem', GetPlayerServerId(closestPlayer), v.itemType, v.value, tonumber(combien))
				--end
				--RageUI.GoBack()
			end
		})
	end

	RageUI.Separator("↓ ~b~Arme(s) ~s~↓")

	for k,v  in pairs(Armes) do
		RageUI.Button(v.label, nil, {RightLabel = "com ~g~"..v.right.. " ~s~munitions"}, true, {
			onSelected = function() 
				--local combien = KeyboardInput("Combien ?", '' , '', 8)
				--if tonumber(combien) > v.amount then
					--RageUI.Popup({message = "~b~quantité invalide"})
				--else
					--TriggerServerEvent('gouv:confiscatePlayerItem', GetPlayerServerId(closestPlayer), v.itemType, v.value, tonumber(combien))
				--end
				--RageUI.GoBack()
			end
		})
	end


end)

RageUI.IsVisible(subMenu1,function()

	RageUI.Button("Annonce [~g~Ouvertures~s~]", nil, {RightLabel = "→"}, true , {
		onSelected = function()
			TriggerServerEvent('Ouvre:gouvernement')
		end
	})

	RageUI.Button("Annonce [~b~Fermetures~s~]", nil, {RightLabel = "→"}, true , {
		onSelected = function()
			TriggerServerEvent('Ferme:gouvernement')
		end
	})

	RageUI.Button("Annonce [~b~Recrutement~s~]", nil, {RightLabel = "→"}, true , {
		onSelected = function()
			TriggerServerEvent('Recru:gouvernement')
		end
	})

	RageUI.Button("Message [~b~Personnalisé~s~]", nil, {RightLabel = "→"}, true , {
		onSelected = function()
			local te = KeyboardInput("test",'Entrez votre annonce personalisé', '','', 100)
			ExecuteCommand("gouv " ..te)
		end
	})


		   end)
           Wait(0)
          end
       end)
    end
  end
  

Keys.Register('F6', 'gouvernement', 'Ouvrir le menu gouvernement', function()
	if ESX.PlayerData.job and ESX.PlayerData.job.name == 'gouvernement' then
    	OpenMenuGouv()
	end
end)

