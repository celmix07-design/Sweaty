

RequestIpl("vw_casino_main") -- 1100.000, 220.000, -50.000
RequestIpl("vw_casino_garage") -- 1295.000, 230.000, -50.000
RequestIpl("vw_casino_carpark") -- 1380.000, 200.000, -50.000
RequestIpl("hei_dlc_casino_aircon")
RequestIpl("hei_dlc_casino_aircon_lod")
RequestIpl("hei_dlc_casino_door")
RequestIpl("hei_dlc_casino_door_lod")
RequestIpl("hei_dlc_vw_roofdoors_locked")
RequestIpl("hei_dlc_windows_casino")
RequestIpl("hei_dlc_windows_casino_lod")
RequestIpl("vw_ch3_additions")
RequestIpl("vw_ch3_additions_long_0")
RequestIpl("vw_ch3_additions_strm_0")
RequestIpl("vw_dlc_casino_door")
RequestIpl("vw_dlc_casino_door_lod")
RequestIpl("vw_casino_billboard")
RequestIpl("vw_casino_billboard_lod(1)")
RequestIpl("vw_casino_billboard_lod")
------------
RequestIpl("vw_int_placement_vw")
--PinInteriorInMemory(274689)
RequestIpl("vw_casino_penthouse") -- 976.636, 70.295, 115.164
RequestIpl("vw_dlc_casino_apart") -- 976.636, 70.295, 115.164
ActivateInteriorEntitySet(274689, "casino_manager_default")
--ActivateInteriorEntitySet(274689, "casino_manager_workout")
ActivateInteriorEntitySet(274689, "Set_Pent_Tint_Shell")
SetInteriorEntitySetColor(274689, "Set_Pent_Tint_Shell", 1)
ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_01")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_02")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_03")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_04")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_05")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_06")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_07")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_08")
--ActivateInteriorEntitySet(274689, "Set_Pent_Pattern_09")
ActivateInteriorEntitySet(274689, "Set_Pent_Spa_Bar_Open")
--ActivateInteriorEntitySet(274689, "Set_Pent_Spa_Bar_Closed", 1)
ActivateInteriorEntitySet(274689, "Set_Pent_Media_Bar_Open")
--ActivateInteriorEntitySet(274689, "Set_Pent_Media_Bar_Closed", 1)
ActivateInteriorEntitySet(274689, "Set_Pent_Dealer")
--ActivateInteriorEntitySet(274689, "Set_Pent_NoDealer")
ActivateInteriorEntitySet(274689, "Set_Pent_Arcade_Modern")
--ActivateInteriorEntitySet(274689, "Set_Pent_Arcade_Retro")
ActivateInteriorEntitySet(274689, "Set_Pent_Bar_Clutter")
ActivateInteriorEntitySet(274689, "Set_Pent_Clutter_01")
--ActivateInteriorEntitySet(274689, "Set_Pent_Clutter_02")
--ActivateInteriorEntitySet(274689, "Set_Pent_Clutter_03")
ActivateInteriorEntitySet(274689, "set_pent_bar_light_0")
--ActivateInteriorEntitySet(274689, "set_pent_bar_light_01")
--ActivateInteriorEntitySet(274689, "set_pent_bar_light_01")
ActivateInteriorEntitySet(274689, "set_pent_bar_party_0")
--ActivateInteriorEntitySet(274689, "set_pent_bar_party_1")
--ActivateInteriorEntitySet(274689, "set_pent_bar_party_2")
ActivateInteriorEntitySet(274689, "set_pent_bar_party_after")
--ActivateInteriorEntitySet(274689, "Set_Pent_GUEST_BLOCKER")
--ActivateInteriorEntitySet(274689, "Set_Pent_OFFICE_BLOCKER")
--ActivateInteriorEntitySet(274689, "Set_Pent_CINE_BLOCKER")
--ActivateInteriorEntitySet(274689, "Set_Pent_SPA_BLOCKER")
--ActivateInteriorEntitySet(274689, "Set_Pent_BAR_BLOCKER")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_spax_shell")             
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_spa_shell")              
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_sbt_shell")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_mbt_shell")
ActivateInteriorEntitySet(274689, "v_ilev_garageliftdoor")
-- Windows
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_hal_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_mb_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_lou_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_sb_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_din_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_bar_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_off_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_lv_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_ex_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_spax_window")
ActivateInteriorEntitySet(274689, "vw_vwint02_pent_spa_window")

Citizen.CreateThread(function()
	-- Slaughterer
	RemoveIpl("CS1_02_cf_offmission")
	RequestIpl("CS1_02_cf_onmission1")
	RequestIpl("CS1_02_cf_onmission2")
	RequestIpl("CS1_02_cf_onmission3")
	RequestIpl("CS1_02_cf_onmission4")

	-- Tailor
	RequestIpl("id2_14_during_door")
	RequestIpl("id2_14_during1")
end)

Citizen.CreateThread(function()
    while true do
        local pCoords = GetEntityCoords(GetPlayerPed(-1))        
         local distance = GetDistanceBetweenCoords(pCoords.x, pCoords.y, pCoords.z, 4840.571, -5174.425, 2.0, false)
         if distance < 2000.0 then
         Citizen.InvokeNative("0x9A9D1BA639675CF1", "HeistIsland", true)  -- load the map and removes the city
         Citizen.InvokeNative("0x5E1460624D194A38", true) -- load the minimap/pause map and removes the city minimap/pause map
         Citizen.InvokeNative(0xF74B1FFA4A15FBEA, true) -- radar gps
         else
         Citizen.InvokeNative("0x9A9D1BA639675CF1", "HeistIsland", false)
         Citizen.InvokeNative("0x5E1460624D194A38", false)
         Citizen.InvokeNative(0xF74B1FFA4A15FBEA, false) -- radar gps
         end
        Citizen.Wait(5000)
    end
end)

-- misc natives
Citizen.InvokeNative(0x53797676AD34A9AA, false)    
SetScenarioGroupEnabled('Heist_Island_Peds', true)

-- audio stuff
-- SetAudioFlag('PlayerOnDLCHeist4Island', true)
SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Zones', true, true)
SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Disabled_Zones', false, true)