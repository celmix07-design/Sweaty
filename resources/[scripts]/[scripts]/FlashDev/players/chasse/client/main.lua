local lepeddumec = PlayerPedId()

ESX = nil

Citizen.CreateThread(function() while ESX == nil do TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end) Wait(10) LoadRemove(); end end);

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	PlayerData = xPlayer
end)

local function ChargerModel(model)
    while not HasModelLoaded(model) do
          RequestModel(model)
          Citizen.Wait(10)
    end
end

local function DrawText(msg, time)
	ClearPrints()
	SetTextEntry_2("STRING")
	AddTextComponentString(msg)
	DrawSubtitleTimed(time and math.ceil(time) or 0, true)
end

RegisterNetEvent("chasse:message")
AddEventHandler("chasse:message", function(msg, time)
    DrawText(msg, time)
end)

local function LoadAnimDict(dict)
    while (not HasAnimDictLoaded(dict)) do
        RequestAnimDict(dict)
        Citizen.Wait(10)
    end    
end

local function DecouperAnml(AnimalId)
	TaskPlayAnim(lepeddumec, "amb@medic@standing@kneel@base" ,"base" ,8.0, -8.0, -1, 1, 0, false, false, false )
	TaskPlayAnim(lepeddumec, "anim@gangops@facility@servers@bodysearch@" ,"player_search" ,8.0, -8.0, -1, 48, 0, false, false, false )
	Citizen.Wait(8000)
	ClearPedTasksImmediately(lepeddumec)
    print("dépecage réussi")
	TriggerServerEvent('talec:additem')
	DeleteEntity(AnimalId)
end

local SpawnAnimauxPos = {
    vector3(-1529.30, 4412.98, 12.00),
    vector3(-1550.45, 4453.41, 14.89),
    vector3(-1550.45, 4453.41, 14.89),
    vector3(-1500.5, 4424.5, 17.11),
    vector3(-1516.88, 4391.01, 17.39),
    vector3(-1639.324, 4427.554, 3.03144),
    vector3(-1639.324, 4427.554, 3.03144),
}

local AnimauxSpawn = {}
local function SpawnAniml()
	for index, value in pairs(SpawnAnimauxPos) do
		Animal = CreatePed(5, GetHashKey('a_c_deer'), value.x, value.y, value.z, 0.0, true, false)
		TaskWanderStandard(Animal, true, true)
        SetEntityAsMissionEntity(Animal, true, true)

		table.insert(AnimauxSpawn, {id = Animal, x = value.x, y = value.y, z = value.z})

--		ChargerModel('blazer')
		ChargerModel('a_c_deer')
		LoadAnimDict('amb@medic@standing@kneel@base')
		LoadAnimDict('anim@gangops@facility@servers@bodysearch@')
	end
end

--local function camerachasse()
    --Wait(1)
    --local coords = GetEntityCoords(lepeddumec)
    --cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", 1)
    --SetCamCoord(cam, coords.x-4.0, coords.y+8.0, coords.z+1.0)
    --SetCamFov(cam, 60.0)
    --PointCamAtCoord(cam, coords.x, coords.y, coords.z+0.5)
    --RenderScriptCams(1, 1, 2200, 1, 1)
--end

local function BlipsCreate()
    zonechasse = AddBlipForRadius(-1521.071, 4647.65, 29.01259, 350.0) -- coord et largeur du blip
    SetBlipAlpha(zonechasse, 100)
    SetBlipColour(zonechasse, 1)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString('Zone de Chasse')
    EndTextCommandSetBlipName(zonechasse)
end

local function commencerachasser()
    ESX.ShowNotification("~b~Chasse\n~s~Aller sur l'endroit indiquer sur le ~b~GPS ~s~pour commencer")
    SpawnAniml()
    BlipsCreate()
end

local commencerchasse
local chasseopenmenu = false
RMenu.Add('chassemenu', 'main', RageUIv1.CreateMenu("Intéragir avec le nordiste", "Intéragir avec le nordiste", 10, 80))
RMenu:Get('chassemenu', 'main').Closed = function() 
    chasseopenmenu = false 
    RenderScriptCams(0, 1, 1500, 0, 0) 
    FreezeEntityPosition(lepeddumec, false) 
end

function openChasse()
	if not chasseopenmenu then
        chasseopenmenu = true
        --camerachasse()
        FreezeEntityPosition(lepeddumec, true)
		RageUIv1.Visible(RMenu:Get('chassemenu', 'main'), true)
	Citizen.CreateThread(function()
		while chasseopenmenu do
			Citizen.Wait(1)
            RageUIv1.IsVisible(RMenu:Get('chassemenu', 'main'), true, true, true, function()
                    
                if not commencerchasse then
                RageUIv1.ButtonWithStyle("Commencer la chasse", nil, {RightLabel = '→→'}, true, function(h, a, s)
                    if s then 
                        commencerachasser()
                        RageUIv1.CloseAll()
                        --RenderScriptCams(0, 1, 1500, 0, 0)
                        FreezeEntityPosition(lepeddumec, false)
                        chasseopenmenu = false
                        commencerchasse = true
                        TriggerServerEvent("chasse:equipement", "WEAPON_DAGGER")
                        TriggerServerEvent("chasse:equipement", "WEAPON_DBSHOTGUN")
                    end
                end)
            else
                RageUIv1.ButtonWithStyle("Arreter de chasser", nil, {RightLabel = '←←'}, true, function(h, a, s)
                    if s then
                        RemoveBlip(zonechasse)
                        RageUIv1.CloseAll()
                        --RenderScriptCams(0, 1, 1500, 0, 0)
                        FreezeEntityPosition(lepeddumec, false)
                        chasseopenmenu = false
                        commencerchasse = false
                        TriggerServerEvent("chasse:déposer", "WEAPON_DAGGER")
                        TriggerServerEvent("chasse:déposer", "WEAPON_DBSHOTGUN")
                    end
                end)
            end

                end, function() 
                end)
			end
		end)
	end
end

local removechasse = false
function LoadRemove()
if not removechasse then
    removechasse = true
Citizen.CreateThread(function()
	while removechasse do
		Wait(5)
		for index, value in pairs(AnimauxSpawn) do
			if DoesEntityExist(value.id) then
				local AnimalCoords = GetEntityCoords(value.id)
				local PlyCoords = GetEntityCoords(lepeddumec)
				local AnimalHealth = GetEntityHealth(value.id)
                local PlyToAnimal = GetDistanceBetweenCoords(PlyCoords, AnimalCoords, true)
                local armeobliga = GetHashKey('WEAPON_DAGGER')

                if AnimalHealth <= 0 then
					if PlyToAnimal < 2.0 then
                        RageUIv1.Text{message = "Appuyez sur ~b~E~s~ pour dépecer le gibier", time_display = 1}
						if IsControlJustReleased(0, 38) then
							if GetSelectedPedWeapon(lepeddumec) == armeobliga  then
								if DoesEntityExist(value.id) then
									table.remove(AnimauxSpawn, index)
									DecouperAnml(value.id)
								end
							else
								ESX.ShowNotification('~b~Chasse\n~b~veuillez utiliser votre dague~s~')
                            end
                        end
                    end
				end
			end
		end
	end
end)
end
end

------------------------- PARTIE VENTE DE VIANDES ECT -----------------------------

local ventemen = {
    {name = "Vendre de la Viande", event = 'talec:viande', price = '35'},
    {name = "Vendre de la Chair", event = 'talec:cuir', price = '15'},
}

local chassevente = false
RMenu.Add('chassevente', 'main', RageUIv1.CreateMenu("Achats Boucherie", "Achats Boucherie", 10, 80))
RMenu:Get('chassevente', 'main').Closed = function() 
    chassevente = false 
    FreezeEntityPosition(lepeddumec, false) 
end

function openVenteChasee()
	if not chassevente then
        chassevente = true
        FreezeEntityPosition(lepeddumec, true) 
		RageUIv1.Visible(RMenu:Get('chassevente', 'main'), true)
	Citizen.CreateThread(function()
		while chassevente do
			Wait(3)
            RageUIv1.IsVisible(RMenu:Get('chassevente', 'main'), true, true, true, function()
                    
            for _, v in pairs (ventemen) do
                RageUIv1.ButtonWithStyle(v.name, nil, {RightLabel = '~g~$' ..v.price},true, function(h, a, s)
                    if s then 
                        TriggerServerEvent(v.event)
                    end
                end)
                    end
                end, function() 
                end)
			end
		end)
	end
end

-- Supprime les armes au restart de la resource
AddEventHandler("onResourceStart", function()
        if GetCurrentResourceName() then
        RemoveWeaponFromPed(lepeddumec, GetHashKey("WEAPON_DAGGER"))
        RemoveWeaponFromPed(lepeddumec, GetHashKey("WEAPON_DBSHOTGUN"))
    end
end)