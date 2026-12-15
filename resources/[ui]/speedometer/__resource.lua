
shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
client_scripts { '@Putin/check.lua', '@Putin/check.js' }
server_scripts { '@Putin/server_export_check.lua' }

resource_manifest_version '77731fab-63ca-442c-a67b-abc70f28dfa5'

ui_page "ui/index.html"
files {
	"ui/index.html",
	"ui/assets/*",
	"ui/fonts/fonts/DS-DIGIT.TTF",
	"ui/script.js",
	"ui/style.css",
	"ui/gauge.min.js"
}



client_scripts {
	"client.lua",
	"skinchanger.lua"
}
