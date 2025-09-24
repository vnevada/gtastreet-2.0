RegisterNetEvent('av_dealership:notification', function(title, msg, type)
    lib.notify({
        title = title,
        description = msg,
        type = type
    })
end)