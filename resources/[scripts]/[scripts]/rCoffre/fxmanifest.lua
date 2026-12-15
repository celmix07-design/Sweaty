



fx_version "adamant"

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
game "gta5"
client_scripts {
    "RageUI/RMenu.lua",
    "RageUI/menu/RageUI.lua",
    "RageUI/menu/Menu.lua",
    "RageUI/menu/MenuController.lua",
    "RageUI/components/*.lua",
    "RageUI/menu/**/*.lua",
    "shared/config.lua",
    "client/*.lua"
}

server_scripts {
    '@mysql-async/lib/MySQL.lua',

    "server/*.lua"
}


shared_script {
    "shared/*.lua"
}