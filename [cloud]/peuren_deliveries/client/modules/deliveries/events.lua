---Event that is triggered when a task has been finished
---@param data table
RegisterNetEvent('peuren_deliveries:client:VehicleLoaded', function(data, isOwner)
    if not data then return end

    local pallet = Cache.Get(data.data.groupId, 'return-pallet')
    local cargo = Config.Jobs[data.data.job].cargo

    if not cargo.package.clothing and not pallet and data.data.type == 'deliver' then
        lib.Notify(lib.Locale('return_pallet_to_npc'), nil, "success")
        Cache.Set(data.data.groupId, 'return-pallet', { state = true })
        Tasks.Set(data.data.groupId, 'return-pallet', { min = 0, max = 1, event = 'peuren_deliveries:client:VehicleLoaded', args = data })
        Interface.OpenTextUi(lib.Locale('task_return_pallet'))

        local pos = Config.Center.Npc.warehouse_manager.pos
        local marker = Config.Markers
        if marker.enabled then
            Utils.CreateMarker({
                id = 'pallet'..data.data.job,
                pos = vector3(pos.x, pos.y, pos.z + 1.5),
                sprite = marker.sprite,
                move = marker.move,
                size = marker.size,
                color = marker.color,
            })
        end

        return
    end

    lib.Notify(lib.Locale('deliver_packages'), nil, "success")
    Utils.RemoveBlip('vehicle')
    Utils.RemoveBlip('bag')
    Utils.RemoveBlip('pallet')
    Utils.RemoveMarker('pallet'..data.data.job)
    Deliveries.Create[data.data.type]({ args = data.data, location = data.stop }, isOwner)
end)

RegisterNetEvent('peuren_deliveries:client:NextStop', function(data, isOwner)
    if not data then return end

    lib.Notify(lib.Locale('finished_next_location'), nil, "success")
    Deliveries.Remove[data.args.type](data)
    Wait(1000)
    Deliveries.Create[data.args.type](data, isOwner)
end)

RegisterNetEvent('peuren_deliveries:client:FinishedStops', function(data)
    if not data then return end

    lib.Notify(lib.Locale('job_finished_go_back'), nil, "success")
    Utils.CreateBlip('returnPoint', Config.Center.Npc.warehouse_manager.pos)
    Deliveries.Remove[data.args.type](data)
    Deliveries.Finished[data.args.type](data)
    Interface.OpenTextUi(lib.Locale('task_return_to_hq'))

    local pos = Config.Center.Npc.warehouse_manager.pos
    local marker = Config.Markers
    if marker.enabled then
        Utils.CreateMarker({
            id = 'finish'..data.args.groupId,
            pos = vector3(pos.x, pos.y, pos.z + 1.5),
            sprite = marker.sprite,
            move = marker.move,
            size = marker.size,
            color = marker.color,
        })
    end
end)

RegisterNetEvent('peuren_deliveries:client:VehicleOffLoaded', function(data)
    lib.Notify(lib.Locale('offloaded_all_packages'), nil, "success")

    local groupId = data.args.groupId
    local cargo = Config.Jobs[data.args.job].cargo
    if not cargo then return end
    
    Cache.Set(groupId, 'return-vehicle', { state = true })
    Tasks.Set(groupId, 'return-vehicle', { min = 0, max = 1, event = 'peuren_deliveries:client:VehicleReturned', args = data })
end)

RegisterNetEvent('peuren_deliveries:client:BagReturned', function(data)
    if not data then return end

    local groupId = data.args.groupId
    Cache.Set(groupId, 'return-vehicle', { state = true })
    Tasks.Set(groupId, 'return-vehicle', { min = 0, max = 1, event = 'peuren_deliveries:client:VehicleReturned', args = data })
end)