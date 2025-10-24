lib = exports.peuren_lib:Core()
lib.LoadLocales()

local loaded = false

AddEventHandler('onResourceStart', function(resource)
    if resource == GetCurrentResourceName() and not loaded then
        loaded = true
        JobCenter.LoadNpcs()
    end
end)

RegisterNetEvent('peuren_lib:PlayerLoaded', function()
    if loaded then return end
    loaded = true
    JobCenter.LoadNpcs()
end)