



fx_version 'bodacious'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
game 'common'

client_script 'dist/client.js'
server_script 'dist/server.js'

-- dist/ est déjà compilé : pas de rebuild webpack (il plante avec les @types/ws récents).

files {
    'dist/ui.html'
}

ui_page 'dist/ui.html'