_G.windowStates = {}

RegisterNetEvent("windowSync:toggleWindow")
AddEventHandler("windowSync:toggleWindow", function(vehNet, windowIndex, isUp)
    if not _G.windowStates[vehNet] then
        _G.windowStates[vehNet] = { [0]=false, [1]=false, [2]=false, [3]=false }
    end

    _G.windowStates[vehNet][windowIndex] = isUp

    TriggerClientEvent("vehicleVoiceSync:updateWindows", -1, vehNet, _G.windowStates[vehNet])
end)

RegisterNetEvent("vehicleVoiceSync:requestState")
AddEventHandler("vehicleVoiceSync:requestState", function(vehNet)
    local src = source
    if _G.windowStates[vehNet] then
        TriggerClientEvent("vehicleVoiceSync:updateWindows", src, vehNet, _G.windowStates[vehNet])
    else
        _G.windowStates[vehNet] = { [0]=false, [1]=false, [2]=false, [3]=false }
        TriggerClientEvent("vehicleVoiceSync:updateWindows", src, vehNet, _G.windowStates[vehNet])
    end
end)
