fx_version "cerulean"

shared_script "@SecureServe/src/module/module.lua"
shared_script "@SecureServe/src/module/module.js"
file "@SecureServe/secureserve.key"

game "gta5"

lua54 "yes"

this_is_a_map "yes"

data_file "TIMECYCLEMOD_FILE" "gabz_timecycle_mods1.xml"

files {"gabz_timecycle_mods1.xml"}

client_script {"gabz_entityset_mods1.lua"}