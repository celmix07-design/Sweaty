---@author Razzway
---@version 3.0

ESX = exports["es_extended"]:getSharedObject()

playerIdentity = {
    firstname = __["undefinited"],
    name = __["undefinited"],
    height = __["undefinited"],
    birthday = __["undefinited"],
    sex = __["undefinited"],
}



local FirstSpawn, PlayerLoaded = true, false

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    PlayerLoaded = true
end)

AddEventHandler('playerSpawned', function()
    CreateThread(function()
        while not PlayerLoaded do
            Citizen.Wait(10)
        end
        if FirstSpawn then
            ESX.TriggerServerCallback(_Config.events.skin..':getPlayerSkin', function(skin, jobSkin)
                if skin == nil then
                    TriggerEvent(_Config.events.skinchanger..':loadSkin', {sex = 0})
                    Wait(10)
                    Utils:spawnCinematic()
                    _Client.open:identityMenu()
                else
                    TriggerEvent(_Config.events.skinchanger..':loadSkin', skin)
                end
            end)
            FirstSpawn = false
        end
    end)
end)

RegisterNetEvent(_Prefix..':saveSkin')
AddEventHandler(_Prefix..':saveSkin', function()
    TriggerEvent(_Config.events.skinchanger..':getSkin', function(skin)
        TriggerServerEvent(_Config.events.skin..':save', skin)
    end)
end)

RegisterCommand("openCharacterMenu", function()
    -- Appel de la fonction pour ouvrir le menu de création de personnage
   _Client.open:identityMenu()
end, false)

-- Définissez une commande en chat pour une ouverture facile via /openCharacterMenu
RegisterNetEvent("client:openCharacterMenu")
AddEventHandler("client:openCharacterMenu", function()
   _Client.open:identityMenu()
end)

