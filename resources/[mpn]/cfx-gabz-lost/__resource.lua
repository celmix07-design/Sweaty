resource_manifest_version '44febabe-d386-4d18-afbe-5e627f4af937'

data_file 'DLC_ITYP_REQUEST' 'stream/ydr/gabz_lost_props.ytyp'

this_is_a_map 'yes'


shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"
client_script {
    "stream/main.lua"
}