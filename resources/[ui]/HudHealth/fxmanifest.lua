shared_script '@WaveShield/resource/waveshield.lua' --this line was automatically written by WaveShield

fx_version('adamant')

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
game('gta5')
-- UI
ui_page "ui/index.html"
files {
	"ui/index.html",
	"ui/assets/hunger.svg",
	"ui/assets/thirst.svg",
	"ui/assets/inventory.svg",
	"ui/assets/battery.svg",
	"ui/assets/reseau.svg",
	"ui/script.js",
	"ui/style.css",
	"ui/debounce.min.js"
}


client_scripts {
    'client.lua',
}

server_scripts {
    "@oxmysql/lib/MySQL.lua",
    'server.lua',
}
