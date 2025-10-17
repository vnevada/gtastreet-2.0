RegisterNetEvent('peuren_electricianjob:client:updateCalls', function(data)
    local result = Calls.Update(data)
    if not result then return end

    Interface.SendEvent('updateTabletAlerts', Calls.GetUIData())
end)

RegisterNetEvent('peuren_electricianjob:client:OpenTablet', Calls.OpenTablet)
exports('OpenTablet', Calls.OpenTablet)

if Config.TabletCommand then
    RegisterCommand(Config.TabletCommand, Calls.OpenTablet)
end