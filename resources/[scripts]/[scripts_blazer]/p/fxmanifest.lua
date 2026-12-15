fx_version 'cerulean'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
game 'gta5'

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

ui_page 'index.html'

files {
    'index.html',
}
