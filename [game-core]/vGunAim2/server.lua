local vGunAimState = {}

RegisterNetEvent('vGunAim:toggleAnim', function()
    local src = source
    if vGunAimState[src] then
        vGunAimState[src] = not vGunAimState[src]
    else
        vGunAimState[src] = true
    end
    
    TriggerClientEvent('vGunAim:updatePlayerAnim', -1, src, vGunAimState[src])
end)

AddEventHandler('playerDropped', function()
    vGunAimState[source] = nil
end)

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        vGunAimState = {}
    end
end)
