fx_version 'cerulean'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
game 'gta5'
version '1.0.0'
ui_page 'ui/index.html'

shared_scripts {'config.lua'}

client_scripts {'nuimanager/*.lua','gunfight.lua'}
server_scripts {'server/*.lua'}

files {'ui/index.html','ui/assets/*.js','ui/assets/*.css','ui/assets/*.png','ui/assets/*.jpg','ui/assets/*.ttf','ui/assets/*.woff','ui/assets/*.svg'}

