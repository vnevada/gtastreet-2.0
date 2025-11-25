local cfg = Config.Panic
if not cfg or not cfg.Enabled then return end

local ESX = exports['es_extended']:getSharedObject()

RegisterNetEvent('user:panic:server:SendSound', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)

    if xPlayer then
        TriggerClientEvent('user:panic:server:PlaySound', -1)
    end
end)