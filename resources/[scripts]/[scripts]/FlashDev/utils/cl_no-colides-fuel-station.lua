local ScriptClient = {}
ScriptClient.Functions = {}
ScriptClient.FuelStationModels = {
    "prop_gas_pump_old2",
    "prop_gas_pump_1a",
    "prop_gas_pump_old3",
    "prop_gas_pump_1c",
    "prop_gas_pump_1b",
    "prop_gas_pump_1d"
}

function ScriptClient.Functions:GetClosestEntity(type_, coords)
	local closestEntity = -1
	local closestDistance = -1
	if type_ then
		local entities = {}
		if type_ == "ped" or type_ == 1 then
			entities = GetGamePool("CPed")
		elseif type_ == "vehicle" or type_ == 2 then
			entities = GetGamePool("CVehicle")
		elseif type_ == "object" or type_ == 3 then
			entities = GetGamePool("CObject")
		end
		if coords then
			coords = type(coords) ~= "vector3" and vector3(coords.x, coords.y, coords.z) or coords
		else
			coords = GetEntityCoords(PlayerPedId())
		end
		for _, entity in ipairs(entities) do
			local distance = #(coords - GetEntityCoords(entity))
			if distance < closestDistance or closestDistance == -1 then
				closestEntity = entity
				closestDistance = distance
			end
		end
	end
	return closestEntity, closestDistance
end

CreateThread(function()
    while true do
        local playerPed = PlayerPedId()
        if IsPedInAnyVehicle(playerPed, false) then
            local playerCoords = GetEntityCoords(playerPed)
            local playerVehicle = GetVehiclePedIsIn(playerPed, false)
            local closestObject, closestDistance = ScriptClient.Functions:GetClosestEntity("object", playerCoords)
            
            if closestObject ~= -1 then
                for _, model in pairs(ScriptClient.FuelStationModels) do
                    if GetEntityModel(closestObject) == GetHashKey(model) then
                        SetEntityNoCollisionEntity(playerVehicle, closestObject, false)
                        SetEntityNoCollisionEntity(closestObject, playerVehicle, false)
                    end
                end
            end
        end

        Wait(1000)
    end
end)