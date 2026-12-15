fx_version 'adamant'

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
games { 'gta5' }

data_file "SCALEFORM_DLC_FILE" "stream/cpminimap/int3232302352.gfx"

files {
	"stream/cpminimap/int3232302352.gfx",
}
author 'lowsime'
client_scripts {
	'uj_cayoLoader.lua',
}