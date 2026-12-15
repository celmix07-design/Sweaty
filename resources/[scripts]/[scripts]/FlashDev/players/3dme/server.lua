local lang = ServerConfig3DME.Languages[ServerConfig3DME.language] -- Utilise ServerConfig3DME pour les paramètres

-- @desc Handle /me command
local function onMeCommand(source, args)
    -- Crée le texte formaté avec le préfixe et les arguments fournis
    local text = "" .. lang.prefix .. table.concat(args, " ") .. " *"

    -- Partage l'affichage avec tous les clients
    TriggerClientEvent('3dme:shareDisplay', -1, text, source)
end

-- Register the command
RegisterCommand(lang.commandName, onMeCommand)
