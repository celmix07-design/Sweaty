SetRoutingBucketPopulationEnabled(0.0, false);

RegisterNetEvent('getUIDForClient', function(source)
    local _source = source
    local uid = exports.es_extended:getUIDfromIDlak(_source) -- Récupération de l'UID côté serveur
    TriggerClientEvent('receiveUIDFromServer', _source, uid) -- Envoie l'UID au client
end)
