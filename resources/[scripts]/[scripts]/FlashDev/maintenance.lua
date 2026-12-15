-- Début de la maintenance

local Licensestaff = {
    Staff = {
        ["license:f0d01d86271c972071d8f2449d1ae59646401f23"] = true,
    },
}

local maintenance = false

local function getLicense(src)
     for k,v in pairs(GetPlayerIdentifiers(src))do
          if string.sub(v, 1, string.len("license:")) == "license:" then
               return v
          end
     end
end

local function devStart(state)
     if state then
        maintenance = true
          local xPlayers = ESX.GetPlayers()
          for i = 1, #xPlayers, 1 do
               if not Licensestaff.Staff[getLicense(xPlayers[i])] then
                    print("Le joueur ^4"..GetPlayerName(xPlayers[i]).."^0 connexion ^1reffusé^0 (^5Dev^0)")
                    DropPlayer(xPlayers[i], "\nInformation\nLe serveur est actuellement en Maintenance !")
               else
                    print("Le joueur ^4"..GetPlayerName(xPlayers[i]).."^0 connexion ^2accepté^0 (^5Dev^0)")
               end
          end
     else
        maintenance = false
     end
end

Citizen.CreateThread(function()
    devStart(maintenance)
end)

AddEventHandler('playerConnecting', function(name, setReason)
    if maintenance then
         if not Licensestaff.Staff[getLicense(source)] then
            print("Le joueur ^4"..name.."^0 connexion ^1reffusé^0 (^5REBOOT DU SERVEUR^0)")
            setReason("\n\nServeur en REBOOT, plus d'informations sur discord !\n\n" .. ServerConfig.discordInviteLink)
            CancelEvent()
            return
         end
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(60*1000*4)
        if maintenance then
            print("Maintenance ^2détecté^0 !")
            local xPlayers = ESX.GetPlayers()
            for i = 1, #xPlayers, 1 do
                 if not Licensestaff.Staff[getLicense(xPlayers[i])] then
                      print("Le joueur ^4"..GetPlayerName(xPlayers[i]).."^0 est ^1reffusé^0 dans la REBOOT et je le kick .")
                      DropPlayer(xPlayers[i], "\nInformation\nLe serveur est actuellement en REBOOT !")
                 else
                      print("Le joueur ^4"..GetPlayerName(xPlayers[i]).."^0 est ^2accepté^0 dans la REBOOT .")
                 end
            end
        else
            print("Maintenance ^1non détecté^0 !")
        end
    end
end)

RegisterCommand("maintenance", function(source)
    if source == 0 then
         if not maintenance then
              print("Maintenance ^2actif^0 !")
              devStart(true)
         else
              print("Maintenance non ^1actif^0 !")
              devStart(false)
         end
    end
end)

-- Fin de la maintenance