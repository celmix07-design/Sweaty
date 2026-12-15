fx_version 'adamant'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"

game 'gta5'

version '1.0.0'

client_script 'nuimanager/*.lua'

server_script 'server.lua'
server_script '@sCore/Modules/MySQL/lib/MySQL.lua'

files {
    'ui/**/*'
}

ui_page 'ui/index.html'