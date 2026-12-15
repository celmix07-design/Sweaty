fx_version 'cerulean'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
games { 'gta5' }

client_scripts {
    "config.lua",
    "utils/client.lua",
    "client/*.lua",
}

server_scripts {
    "@mysql-async/lib/MySQL.lua",

    "config.lua",
    "utils/server.lua",
    "server/*.lua",
}
ui_page "html/index.html"
files {
	"html/*.html",
	"html/scripts/*.js",
	"html/css/*.css",
	"html/css/img/*.png",
}