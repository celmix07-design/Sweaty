shared_script '@ac/ai_module_fg-obfuscated.lua'
fx_version 'bodacious'
game 'gta5'

files{
	'data/**/weaponcomponents.meta',
	'data/**/weaponarchetypes.meta',
	'data/**/weaponanimations.meta',
	'data/**/pedpersonality.meta',
	'data/**/weapons.meta',
}
data_file 'WEAPONCOMPONENTSINFO_FILE' 'data/**/weaponcomponents.meta'
data_file 'WEAPON_METADATA_FILE' 'data/**/weaponarchetypes.meta'
data_file 'WEAPON_ANIMATIONS_FILE' 'data/**/weaponanimations.meta'
data_file 'PED_PERSONALITY_FILE' 'data/**/pedpersonality.meta'
data_file 'WEAPONINFO_FILE' 'data/**/weapons.meta'

client_scripts {
	'client/cl_weaponNames.lua'
}
