
local ESX = exports['es_extended']:getSharedObject()

RegisterCommand('user:bossmenu', function()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        ESX.ShowNotification('You cannot open the boss menu in a vehicle.')
        return
    end

    local playerJob = ESX.GetPlayerData().job
    if playerJob.grade_name == 'boss' then
        TriggerEvent('esx_society:openBossMenu', playerJob.name, function(data, menu)
            menu.close()
        end, {wash = false})
    else
        ESX.ShowNotification('You are not the boss of this society.')
    end
end)


