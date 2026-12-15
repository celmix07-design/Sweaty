



fx_version 'bodacious'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
lua54 'yes' 
game 'gta5' 

author 'R1CKY®#2220'
description 'Vinewood Sign'
version '1.0'


client_scripts {
    'client.lua'
}

shared_scripts {
    'config.lua'
}

server_scripts {
    'server.lua'
}

ui_page 'web/index.html'

files {
    'web/*.html',
    'web/css/*.css',
    'web/js/*.js',
    'web/fonts/*.ttf',
    'web/img/*.png',
}


data_file 'DLC_ITYP_REQUEST' 'stream/**/*.ytyp'

files {
    'stream/**/*.ytyp'
}
