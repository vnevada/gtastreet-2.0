RegisterNetEvent('electrician_job:reward', function()
    local src = source
    local amount = math.random(Config.MinReward, Config.MaxReward)

    TriggerClientEvent('ox_lib:notify', src, {
        title = 'Job Điện',
        description = ('Bạn nhận được $%d cho việc sửa điện!'):format(amount),
        type = 'success'
    })
end)
