lib = exports.peuren_lib:Core()
lib.LoadLocales()

local loaded = false

local function Initialize()
    if loaded then return end
    loaded = true
    Center.SpawnNpc()
    Cache.Init()
end

AddEventHandler('onResourceStart', function(resource)
    if resource == GetCurrentResourceName() then
        Initialize()
    end
end)

RegisterNetEvent('peuren_lib:PlayerLoaded', function()
    Initialize()
end)