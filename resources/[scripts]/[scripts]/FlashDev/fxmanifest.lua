fx_version "adamant"

lua54 'on'

game "gta5"
shared_script {
    'async.lua',
	'gameconfig.lua',
	'@es_extended/imports.lua',
    'players/admin/config/permissions.lua',
    'players/admin/config/config.lua',
    'players/admin/config/logs.lua',
    'players/admin/config/shared_functions.lua',
    'players/admin/code/helper.lua',
}

files {
    'players/boutique/stream/boutique.ytd'
}

client_scripts {
    -- RAGEUI
'vendors/RageUI/RMenu.lua',
'vendors/RageUI/menu/RageUI.lua',
'vendors/RageUI/menu/Menu.lua',
'vendors/RageUI/menu/MenuController.lua',
'vendors/RageUI/components/*.lua',
'vendors/RageUI/menu/elements/*.lua',
'vendors/RageUI/menu/items/*.lua',
'vendors/RageUI/menu/panels/*.lua',
'vendors/RageUI/menu/windows/*.lua', 
---------------------- 
--0 'vendors/RageUIv2/RMenu.lua',
--0 'vendors/RageUIv2/menu/RageUI.lua',
--0 'vendors/RageUIv2/menu/Menu.lua',
--0 'vendors/RageUIv2/menu/MenuController.lua',
--0 'vendors/RageUIv2/components/*.lua',
--0 'vendors/RageUIv2/menu/elements/*.lua',
--0 'vendors/RageUIv2/menu/items/*.lua',
--0 'vendors/RageUIv2/menu/panels/*.lua',
--0 'vendors/RageUIv2/menu/windows/*.lua',

'rageui.lua',
---------------------- 
"vendors/RageUIEMS/RMenu.lua",
"vendors/RageUIEMS/menu/RageUI.lua",
"vendors/RageUIEMS/menu/Menu.lua",
"vendors/RageUIEMS/menu/MenuController.lua",
"vendors/RageUIEMS/components/*.lua",
"vendors/RageUIEMS/menu/elements/*.lua",
"vendors/RageUIEMS/menu/items/*.lua",
"vendors/RageUIEMS/menu/panels/*.lua",
"vendors/RageUIEMS/menu/panels/*.lua",
"vendors/RageUIEMS/menu/windows/*.lua",
---------------------- 
    '@es_extended/locale.lua',
    "bob74_ipl/lib/common.lua", "bob74_ipl/lib/observers/interiorIdObserver.lua", "bob74_ipl/lib/observers/officeSafeDoorHandler.lua", "bob74_ipl/lib/observers/officeCullHandler.lua", "bob74_ipl/client.lua", "bob74_ipl/gtav/base.lua", "bob74_ipl/gtav/ammunations.lua", "bob74_ipl/gtav/bahama.lua", "bob74_ipl/gtav/cargoship.lua", "bob74_ipl/gtav/floyd.lua", "bob74_ipl/gtav/franklin.lua", "bob74_ipl/gtav/franklin_aunt.lua", "bob74_ipl/gtav/graffitis.lua", "bob74_ipl/gtav/pillbox_hospital.lua", "bob74_ipl/gtav/lester_factory.lua", "bob74_ipl/gtav/michael.lua", "bob74_ipl/gtav/north_yankton.lua", "bob74_ipl/gtav/red_carpet.lua", "bob74_ipl/gtav/simeon.lua", "bob74_ipl/gtav/stripclub.lua", "bob74_ipl/gtav/trevors_trailer.lua", "bob74_ipl/gtav/ufo.lua", "bob74_ipl/gtav/zancudo_gates.lua", "bob74_ipl/gta_online/apartment_hi_1.lua", "bob74_ipl/gta_online/apartment_hi_2.lua", "bob74_ipl/gta_online/house_hi_1.lua", "bob74_ipl/gta_online/house_hi_2.lua", "bob74_ipl/gta_online/house_hi_3.lua", "bob74_ipl/gta_online/house_hi_4.lua", "bob74_ipl/gta_online/house_hi_5.lua", "bob74_ipl/gta_online/house_hi_6.lua", "bob74_ipl/gta_online/house_hi_7.lua", "bob74_ipl/gta_online/house_hi_8.lua", "bob74_ipl/gta_online/house_mid_1.lua", "bob74_ipl/gta_online/house_low_1.lua", "bob74_ipl/dlc_high_life/apartment1.lua", "bob74_ipl/dlc_high_life/apartment2.lua", "bob74_ipl/dlc_high_life/apartment3.lua", "bob74_ipl/dlc_high_life/apartment4.lua", "bob74_ipl/dlc_high_life/apartment5.lua", "bob74_ipl/dlc_high_life/apartment6.lua", "bob74_ipl/dlc_heists/carrier.lua", "bob74_ipl/dlc_heists/yacht.lua", "bob74_ipl/dlc_executive/apartment1.lua", "bob74_ipl/dlc_executive/apartment2.lua", "bob74_ipl/dlc_executive/apartment3.lua", "bob74_ipl/dlc_finance/office1.lua", "bob74_ipl/dlc_finance/office2.lua", "bob74_ipl/dlc_finance/office3.lua", "bob74_ipl/dlc_finance/office4.lua", "bob74_ipl/dlc_finance/organization.lua", "bob74_ipl/dlc_bikers/cocaine.lua", "bob74_ipl/dlc_bikers/counterfeit_cash.lua", "bob74_ipl/dlc_bikers/document_forgery.lua", "bob74_ipl/dlc_bikers/meth.lua", "bob74_ipl/dlc_bikers/weed.lua", "bob74_ipl/dlc_bikers/clubhouse1.lua", "bob74_ipl/dlc_bikers/clubhouse2.lua", "bob74_ipl/dlc_bikers/gang.lua", "bob74_ipl/dlc_import/garage1.lua", "bob74_ipl/dlc_import/garage2.lua", "bob74_ipl/dlc_import/garage3.lua", "bob74_ipl/dlc_import/garage4.lua", "bob74_ipl/dlc_import/vehicle_warehouse.lua", "bob74_ipl/dlc_gunrunning/bunkers.lua", "bob74_ipl/dlc_gunrunning/yacht.lua", "bob74_ipl/dlc_smuggler/hangar.lua", "bob74_ipl/dlc_doomsday/facility.lua", "bob74_ipl/dlc_afterhours/nightclubs.lua", "bob74_ipl/dlc_casino/casino.lua", "bob74_ipl/dlc_casino/penthouse.lua", "bob74_ipl/dlc_cayoperico/base.lua", "bob74_ipl/dlc_cayoperico/nightclub.lua", "bob74_ipl/dlc_cayoperico/submarine.lua", "bob74_ipl/dlc_tuner/garage.lua", "bob74_ipl/dlc_tuner/meetup.lua", "bob74_ipl/dlc_tuner/methlab.lua", "bob74_ipl/dlc_security/studio.lua", "bob74_ipl/dlc_security/billboards.lua", "bob74_ipl/dlc_security/musicrooftop.lua", "bob74_ipl/dlc_security/garage.lua", "bob74_ipl/dlc_security/office1.lua", "bob74_ipl/dlc_security/office2.lua", "bob74_ipl/dlc_security/office3.lua", "bob74_ipl/dlc_security/office4.lua", "bob74_ipl/gta_mpsum2/simeonfix.lua", "bob74_ipl/gta_mpsum2/vehicle_warehouse.lua", "bob74_ipl/gta_mpsum2/warehouse.lua", "bob74_ipl/dlc_drugwars/base.lua", "bob74_ipl/dlc_drugwars/freakshop.lua", "bob74_ipl/dlc_drugwars/garage.lua", "bob74_ipl/dlc_drugwars/lab.lua", "bob74_ipl/dlc_drugwars/traincrash.lua", "bob74_ipl/dlc_mercenaries/club.lua", "bob74_ipl/dlc_mercenaries/lab.lua", "bob74_ipl/dlc_mercenaries/fixes.lua", "bob74_ipl/dlc_chopshop/base.lua", "bob74_ipl/dlc_chopshop/cargoship.lua", "bob74_ipl/dlc_chopshop/cartel_garage.lua", "bob74_ipl/dlc_chopshop/lifeguard.lua", "bob74_ipl/dlc_chopshop/salvage.lua", "bob74_ipl/dlc_summer/base.lua", "bob74_ipl/dlc_summer/carrier.lua", "bob74_ipl/dlc_summer/office.lua",
   
   
  ---------ESX -----------------


    'esx/config.lua',
    "esx/client/*.lua",
    "esx/client/classes/*.lua",

    --------------------------------
  --  'skin/client/module.lua',
	--'skin/client/main.lua',

    "functions/shared.lua",
    'gameconfig.lua',
    "fr.lua",
    "esx_client.lua",
    "blips.lua",
---------------------- 
    "functions/client.lua",
    "markers.lua",
    "utils/3dme.lua",
    "players/drogue/client/drugs.lua",
    "utils/cayo.lua",
    "laktrigger_cl.lua",
---------------------- 
    "players/shops/cl_superettes.lua",
    "join.lua",
    "players/shops/cl_spray.lua",
    "players/carwash/client.lua",
    "players/locations/client.lua",
    "players/sit/cl_main.lua",
    'players/3dme/client.lua',
    "players/vip/client/*.lua",
    "players/vêtements/client/*.lua",
    "players/karting/CMain.lua",
    "players/ammu/client.lua",
    "players/garage/client/*.lua",
    "players/ltd/client/*.lua",
    "players/radio/client/*.lua",
    "players/**/shared/*.lua",
    "players/boutique/client/*.lua",
   "players/coffre/client/*.lua",
   "players/farming/client.lua",
   "players/banque/client/*.lua",
   "players/barber/client/*.lua",
    "players/drift/drift.lua",
    "players/animations/client/*.lua",
    "players/personalmenu/client/*.lua",
    "players/sit/cl_main.lua",
    "players/essence/cfg_essence.lua",
    "players/essence/fuel_client.lua",
    "players/karting/CMain.lua",
    "players/peche/cl_peche.lua",
    "players/tattoo/client/*.lua",
    "players/cagoule/client/*.lua",
    "players/ciseaux/client/*.lua",
    "players/ragdoll/client/*.lua",
    "players/jsfour-idcard/client.lua",
    "players/sport/cl_sport.lua",
    "utils/main.lua",
    "utils/safe.lua",
    "utils/vsync/client/main.lua",
    "players/chasse/client/main.lua", --chasse
    "utils/sirene.lua",
    "utils/tppoint.lua",
    "utils/cl_disconnect.lua",
    "utils/cl_no-colides-fuel-station.lua",
    "players/eden_accesories/client/*.lua",
    "players/illegal/client/*.lua",
    "players/clip/client/*.lua",
    "players/goFast/client/*.lua",
    "jobs/police/shared/*.lua",

    ----------------- ADMIN -----------------------

    'players/admin/code/cl_callback.lua',
    'players/admin/code/client.lua',
    'players/admin/code/actions.lua',
    'players/admin/code/spectate.lua',
    'players/admin/code/uniqueId/client.lua',
    'players/admin/code/noclip.lua',
    'players/admin/code/open_functions.lua',
    'players/admin/code/functions.lua', 
    'players/admin/code/menus/*.lua',
    'players/admin/code/scaleforms.lua',
    'players/admin/code/jail/client.lua',
    'players/admin/config/custom_menu.lua',
    'players/admin/code/skin.lua',
    'players/admin/code/staffgun/cl_staffgun.lua',

    -------------------------------------------------------
    "jobs/police/client/*.lua",
    "jobs/sheriff/shared/*.lua",
    "jobs/sheriff/client/*.lua",
    "jobs/gouv/shared/*.lua",
    "jobs/gouv/client/*.lua",
    "jobs/vigne/client/client/*.lua",
    "jobs/vigne/client/farms/*.lua",
    "jobs/mecano/config.lua",
    "jobs/mecano/client/*.lua",
    "jobs/taxi/client/*.lua",
    "jobs/bahamas/config.lua",
    "jobs/bahamas/client.lua",
    "jobs/unicorn/config.lua",
    "jobs/unicorn/client.lua",
    "jobs/concess/config.lua",
    "jobs/concess/genererplaque.lua",
    "jobs/concess/client.lua",
    "jobs/custom/cfg_custom.lua",
    "jobs/custom/functions.lua",
    "jobs/custom/client/main.lua",
    "jobs/lscustom/config.lua",
    "jobs/lscustom/client/*.lua",
    "jobs/ems/client/*.lua",
}

server_scripts {
    '@es_extended/locale.lua',
    "@oxmysql/lib/MySQL.lua",
    "functions/shared.lua",

    ------------ ESX--------------------
  
  
    "esx/server/*.lua",
    "esx/server/classes/*.lua",

  --  	'skin/server/main.lua',


--------------------------------------------------------
    'gameconfig.lua',
    'players/3dme/server.lua',
    "utils/vsync/server/main.lua",
    "players/boutique/server/*.lua",
    "players/drogue/server/drugs.lua",
    "laktrigger_sv.lua",
    "jobs/police/shared/*.lua",
    "players/boutique/shared/*.lua",
    "jobs/police/server/*.lua",
    "utils/nopnj.lua",
    "fr.lua",
    "maintenance.lua",
    "functions/server.lua",
    "players/illegal/server/*.lua",
    "players/vip/server/newVip.lua",
    "players/shops/sv_shops.lua",
    "players/carwash/server.lua",
    "players/garage/server/*.lua",
    "players/banque/server/*.lua",
    'Players/goFast/server.lua',
    "players/eden_accesories/server/*.lua",
    "players/clip/server/*.lua",
    "players/ltd/server/server.lua",
    "players/radio/server/*.lua",
    -- "players/barber/server/*.lua", -- désactivé : code brouillé de 800 Ko, possible porte dérobée
    "players/**/shared/*.lua",
    "players/illegal/shared/config.lua",
    "players/farming/server.lua",
    "players/coffre/server/*.lua",
    
    "players/essence/cfg_essence.lua",
    "players/essence/fuel_server.lua",
    "players/tattoo/server/*.lua",
    "players/cagoule/server/*.lua",
    "players/ciseaux/server/*.lua",
    "players/vêtements/server/*.lua",
    "players/jsfour-idcard/server.lua",
    "players/peche/sv_peche.lua",

    ------------------- ADMIN -------------------------------------------------------
    'players/admin/code/sv_callback.lua',
    'players/admin/code/server.lua',
    'players/admin/code/uniqueId/server.lua',
    'players/admin/crypted/rankSync.lua',
    'players/admin/crypted/ranks.lua',
    'players/admin/code/sanctions.lua',
    'players/admin/code/sv_reports.lua',
    'players/admin/code/jail/server.lua',
    'players/admin/code/sv_bans.lua',
    'players/admin/code/staffgun/sv_staffgun.lua',
    'players/admin/autoRank.lua',
    'players/admin/ownerSetup.lua',
    -----------------------------------

    "players/ammu/server.lua",
    "players/chasse/server/main.lua", --chasse
    "utils/sv_disconnect.lua",
    "utils/sv_main.lua",
    "utils/sv_3dme.lua",
    "players/personalmenu/server/*.lua",
    "jobs/sheriff/shared/*.lua",
    "jobs/sheriff/server/*.lua",
    "jobs/gouv/shared/*.lua",
    "jobs/gouv/server/*.lua",
    "jobs/vigne/server/*.lua",
    "jobs/mecano/config.lua",
    "players/goFast/shared/*.lua",
    "jobs/mecano/server/*.lua",
    "jobs/taxi/server/*.lua",
    "jobs/bahamas/config.lua",
    "jobs/bahamas/server.lua",
    "jobs/unicorn/config.lua",
    "jobs/unicorn/server.lua",
    "jobs/concess/server.lua",
    "jobs/custom/server/main.lua",
    "jobs/lscustom/config.lua",
    "jobs/lscustom/server/*.lua",
    "jobs/ems/server/*.lua",
}

dependency('es_extended')





escrow_ignore {
	'gameconfig.lua',
}



exports {
    'GeneratePlate',
    'GetVIP',
    'getServerName',
    'checkAcces',
    'checkPerms',
    'getStaffMode',

}

client_exports {
    'GeneratePlate',
    'GetVIP',
    'checkPerms',
    'getStaffMode'

}

server_exports {
    'checkAcces',
    'checkPerms',
    'getStaffMode',
    'getUIDfromID',
    'getIDfromUID',
    'getIdentifierfromUID',
    'getUIDfromIdentifier',
}