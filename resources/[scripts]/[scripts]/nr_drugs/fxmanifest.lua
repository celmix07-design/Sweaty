fx_version 'adamant'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
game ('gta5')
lua54 "yes"

author 'redexvl'
description 'Drugs System'

client_script 'client/client.lua'
server_script 'server/server.lua'
shared_script 'config.lua'

escrow_ignore {
    'config.lua',
}