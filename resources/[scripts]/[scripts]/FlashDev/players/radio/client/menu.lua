local pma = exports["pma-voice"]
local open = false
local Radio = {Tick = false, Bruitages = true, Volume = 1}

local Menu_rRadio = RageUI.CreateMenu(ServerConfigRadio.Menu.Title, ServerConfigRadio.Menu.Subtitle)
Menu_rRadio.Closed = function() open = false end
Menu_rRadio.EnableMouse = false

MenuRadio = function()
    RageUI.Visible(Menu_rRadio, true)
    Citizen.CreateThread(function()
        while open do  -- Assure-toi que `open` est bien défini quelque part avant
            RageUI.IsVisible(Menu_rRadio, function()
                -- Button pour allumer/éteindre la radio
                RageUI.Button("Allumer / Eteindre", "Vous permet d'allumer ou d'éteindre la radio", {RightLabel = "→→→"}, true, {onSelected = function()
                    if not Radio.Tick then 
                        Radio.Tick = true 
                        pma:setVoiceProperty("radioEnabled", true)
                        ESX.ShowNotification("~p~Radio Allumée !")
                    else
                        Radio.Tick = false
                        pma:setVoiceProperty("radioEnabled", false)
                        ESX.ShowNotification("~p~Radio Eteinte !")
                    end
                end})

                -- Affichage de l'état de la radio
                if Radio.Tick then
                    RageUI.Separator("Radio: ~g~Allumée")
                    if Radio.Bruitages then 
                        RageUI.Separator("Bruitages: ~g~Activés")
                    else
                        RageUI.Separator("Bruitages: ~p~Désactivés")
                    end

                    -- Gestion du volume
                    if Radio.Volume*100 <= 20 then 
                        ColorRadio = "~g~" 
                    elseif Radio.Volume*100 <= 45 then 
                        ColorRadio ="~y~" 
                    elseif Radio.Volume*100 <= 65 then 
                        ColorRadio ="~o~" 
                    elseif Radio.Volume*100 <= 100 then 
                        ColorRadio ="~p~" 
                    end

                    RageUI.Separator("Volume: "..ColorRadio..ESX.Math.Round(Radio.Volume*100).."~s~ %")

                    -- Button pour augmenter le volume
                    RageUI.Button("Augmenter le volume", "Entrez un pourcentage pour augmenter le volume (1 à 100)", {RightLabel = "→→→"}, true, {onSelected = function()
                        local volume = KeyboardInput("Volume", "Entrez un pourcentage de volume (1 à 100)", "", 3)
                        volume = tonumber(volume)
                        
                        if volume and volume >= 1 and volume <= 100 then
                            Radio.Volume = volume / 100  -- Met à jour le volume
                            ESX.ShowNotification("~g~Volume réglé à " .. volume .. "%")
                        else
                            ESX.ShowNotification("~r~Veuillez entrer un nombre entre 1 et 100.")
                        end
                    end})

                    -- Connexion à une fréquence
                    RageUI.Button("Se connecter à une fréquence", "Choissisez votre fréquence", {RightLabel = Radio.Frequence}, true, {onSelected = function()
                        local verif, Frequence = CheckQuantity(KeyboardInput("Frequence", "Frequence", "", 10))
                        
                        if Frequence <= 999 then
                            Radio.Frequence = Frequence
                            pma:setRadioChannel(Frequence)
                            ESX.ShowNotification("~b~Fréquence définie sur "..Frequence.." MHZ")
                        else
                            ESX.ShowNotification("~p~Vous devez mettre une fréquence entre 1 et 999")
                        end
                    end})

                    -- Déconnexion de la fréquence
                    RageUI.Button("Se déconnecter de la fréquence", "Vous permet de déconnecter de votre fréquence actuelle", {RightLabel = "→→→"}, true, {onSelected = function()
                        pma:setRadioChannel(0)
                        Radio.Frequence = "0"
                        ESX.ShowNotification("Vous vous êtes déconnecter de la fréquence")
                    end})

                    -- Activation/Désactivation des bruitages
                    RageUI.Button("Activer les bruitages", "Vous permet d'activer les bruitages", {RightLabel = "→→→"}, true, {onSelected = function()
                        if Radio.Bruitages then 
                            Radio.Bruitages = false
                            pma:setVoiceProperty("micClicks", false)
                            ESX.ShowNotification("Bruitages radio désactivés")
                        else
                            Radio.Bruitages = true 
                            ESX.ShowNotification("Bruitages radio activés")
                            pma:setVoiceProperty("micClicks", true)
                        end
                    end})

                else
                    RageUI.Separator("Radio: ~p~Eteinte")
                end
            end)

            -- Vérifier si le menu est toujours ouvert
            if not open then
                RMenu:DeleteType(Menu_rRadio)
            end

            Citizen.Wait(1)
        end
    end)
end



Keys.Register(ServerConfigRadio.Menu.KeyToOpenMenu, 'MenuRadio', 'Menu Radio', function()
	if open then 
		return
	else
        if ServerConfigRadio.Item.NeedItem then
			ESX.TriggerServerCallback('rRadio:getItem', function(qtty)
				if qtty >= 1 then
					open = true
					MenuRadio()
				else
					ESX.ShowNotification("~p~Vous n'avez pas de radio")
				end
			end, ServerConfigRadio.Item.NameItem)
		else
			open = true
			MenuRadio()
		end
	end
end)





