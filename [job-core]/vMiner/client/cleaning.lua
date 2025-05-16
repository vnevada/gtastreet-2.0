local self = GetSelf()

local PlayerData = {}

function Item(item)
    local itemNames = {}
    for i, data in pairs(exports.ox_inventory:Items()) do
        itemNames[i] = data.label
    end
    return itemNames[item]
end

exports('Cleaning', function(data, slot)
    if not IsPlayerInCleaning() then return vlib:Notify(self.id, 6000, 'error', 'Bạn không ở khu vực làm sạch khoáng sản.') end

    local alert = lib.alertDialog({
        header = ('Tiến hành làm sạch %s'):format(data.label),
        content = ('Bạn có muốn tiến hành làm sạch %s không? Sẽ mất 20 giây để làm sạch quặng này.'):format(data.label),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Tiến hành',
            cancel  = 'Hủy bỏ'
        }
    })
    if alert == 'confirm' then
        CleaningItem = data.name
        PlayerData.Cleaning = true
        TriggerEvent('Miner:client:CheckCleaning')

        if lib.progressBar({
            duration = Config.CleaningDuration,
            label = ('Đang làm sạch %s'):format(data.label),
            useWhileDead = false,
            canCancel = true,
            disable = {
                car = true,
                combat = true,
                move = true,
            },
        }) then 
            exports.ox_inventory:useItem(data, function(data)
                if data then
                    CleaningRewards()
                end
            end)
        else end

        PlayerData.Cleaning = false
        ExecuteCommand('e c')
        if IsPedActiveInScenario(self.ped) ~= 1 then
            ExecuteCommand('e c')
        end
    end
end)

RegisterNetEvent('Miner:client:CheckCleaning', function()
    ExecuteCommand('e wash')
    while PlayerData.Cleaning do
        local Sleep = 1000
        if IsPedActiveInScenario(self.ped) ~= 1 then
            ExecuteCommand('e wash')
        end
        Citizen.Wait(Sleep)
    end
    ExecuteCommand('e c')
end)