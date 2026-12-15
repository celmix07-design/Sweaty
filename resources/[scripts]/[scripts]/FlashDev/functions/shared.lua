FS = {}

Job = nil
Jobs = {}
Jobs.list = {}

local registredEvents = {}
local function isEventRegistred(eventName)
    for k,v in pairs(registredEvents) do
        if v == eventName then return true end
    end
    return false
end

FS.RegisterNetEvent = function(eventName, handler)
    local event = eventName
    if not isEventRegistred(event) then
        RegisterNetEvent(event)
        table.insert(registredEvents, event)
    end
    AddEventHandler(event, handler)
end

FS.second = function(from)
    return from*1000
end

FS.TriggerEvent = function(eventName, ...)
    TriggerEvent(eventName, ...)
end