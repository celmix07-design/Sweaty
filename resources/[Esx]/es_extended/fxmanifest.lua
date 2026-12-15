



fx_version 'adamant'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"

game 'gta5'

description 'ES Extended'

version 'legacy'

shared_scripts {
	'locale.lua',
	'locales/fr.lua',
	'config.lua',
	'config.weapons.lua',
	"log/_define.lua",
    "log/shared/*.lua",
}

server_scripts {
	'@flashdev/async.lua',
	'@oxmysql/lib/MySQL.lua',
	'server/common.lua',
	'server/classes/player.lua',
	'server/functions.lua',
	'server/paycheck.lua',
	'server/main.lua',
	'server/death.lua',
	'server/commands.lua',
	'server/antitrigger.lua',
	'common/modules/math.lua',
	'common/modules/table.lua',
	'common/functions.lua',
	'server/server_wipe.lua'


}

client_scripts {
	'client/common.lua',
	'client/entityiter.lua',
	'client/functions.lua',
	'client/wrapper.lua',
	'client/main.lua',
	'client/join.lua',
	'client/cl_wipe.lua',
	'client/antitrigger.lua',

     'lakmenu.lua',
	'client/modules/death.lua',
	'client/modules/scaleform.lua',
	'client/modules/streaming.lua',
	'CMain.lua',
	'client/death.lua',
	'common/modules/math.lua',
	'common/modules/table.lua',
	'common/functions.lua',

}

ui_page {
	'html/ui.html'
}

files {
	'imports.lua',
	'locale.js',
	'html/ui.html',
	'html/css/app.css',
	'html/js/mustache.min.js',
	'html/js/wrapper.js',
	'html/js/app.js',
	'html/fonts/pdown.ttf',
	'html/fonts/bankgothic.ttf',
	'html/img/accounts/bank.png',
	'html/img/accounts/black_money.png',
	'html/img/accounts/money.png',
	"flashdevui/index.html",
	"flashdevui/assets/**",
}

loadscreen "flashdevui/index.html"
loadscreen_cursor 'yes'

exports {
	'getSharedObject',
	'AttempLogDeath',
	--"GetVIP"
}

server_exports {
	'getSharedObject',
	'getUIDfromIDlak'
	--'GetVIP'
}

dependencies {
	'oxmysql',
	'spawnmanager',
}