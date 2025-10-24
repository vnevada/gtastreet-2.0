Deliveries = {
    Data = {},

    Remove = {
        ['pickup'] = function(data)
            if not data then return end

            if not data.args.job then
                return
            end

            local cargo = Config.Jobs[data.args.job].cargo
            if not cargo then return end

            local groupId = data.args.groupId

            Utils.RemoveBlip('pickup')
            Interface.HideTextUi()

            if not Deliveries.Data['pickup'] then
                return
            end

            if not cargo.package.clothing then
                local ped = Deliveries.Data['pickup'].ped
                Utils.RemovePed(data.args.type, ped)
            else
                local pickup = Deliveries.Data['pickup']
                if pickup.poly then
                    lib.Poly.RemoveZone(pickup.poly)
                end

                Utils.RemoveMarker('pickup'..groupId)
                Interactions.Remove['pickup-box'](groupId, pickup.object)

                SetTimeout(Config.DeletionTimeout, function()
                    local object = pickup.object
                    if object and DoesEntityExist(object) then
                        DeleteEntity(object)
                    end
                end)
            end

            Deliveries.Data['pickup'] = nil
        end,

        ['deliver'] = function(data)
            if not data then return end

            if not data.args.job then
                return
            end

            local cargo = Config.Jobs[data.args.job].cargo
            if not cargo then return end

            local groupId = data.args.groupId

            Utils.RemoveBlip('deliver')
            Interface.HideTextUi()

            if not Deliveries.Data['deliver'] then
                return
            end

            if not cargo.package.clothing then
                local ped = Deliveries.Data['deliver'].ped
                Utils.RemovePed(data.args.type, ped)
            end

            Deliveries.Data['deliver'] = nil
        end,
    },

    Create = {
        ['pickup'] = function(data, isOwner)
            if not data then return end

            local cargo = Config.Jobs[data.args.job].cargo
            if not cargo then return end

            local groupId = data.args.groupId
            local pos = data.location.location.pos
            Deliveries.Data['pickup'] = {}
            Utils.CreateBlip('pickup', pos)
            Interface.HideTextUi()

            SetTimeout(2000, function()
                Interface.OpenTextUi(lib.Locale('task_pickup_mail'), {
                    min = 0,
                    max = data.location.amount
                })
            end)
            
            if cargo.package.clothing then
                local location = data.location.location
                local poly = lib.Poly.AddCircularZone(location.pos, Config.PedRenderDistance, function(entered)
                    if entered then
                        local model = `prop_postbox_01a`
                        Utils.LoadModel(model)
                        local object = CreateObject(model, location.pos.x, location.pos.y, location.pos.z, false, false, false)
                        SetEntityHeading(object, location.heading)
                        FreezeEntityPosition(object, true)
                        PlaceObjectOnGroundProperly(object)
                        SetModelAsNoLongerNeeded(model)
                        Deliveries.Data['pickup'].object = object
                        Interactions.Set['pickup-box'](groupId, object, data.location)

                        local marker = Config.Markers
                        if marker.enabled then
                            Utils.CreateMarker({
                                id = 'pickup'..groupId,
                                pos = vector3(pos.x, pos.y, pos.z + 1.0),
                                sprite = marker.sprite,
                                move = marker.move,
                                size = marker.size,
                                color = marker.color,
                            })
                        end

                        return
                    end

                    if not Deliveries.Data['pickup'].object then
                        return
                    end

                    Utils.RemoveMarker('pickup'..groupId)
                    DeleteEntity(Deliveries.Data['pickup'].object)
                    Deliveries.Data['pickup'].object = nil
                end)

                Deliveries.Data['pickup'].poly = poly
            else
                pos = vector4(pos.x, pos.y, pos.z, data.location.location.heading)
                Utils.SpawnPed(data.args.type, pos, function(ped)
                    Deliveries.Data['pickup'].ped = ped
                end, data)
            end
            
            if isOwner then
                Tasks.Set(groupId, 'pickup', { min = 0, max = data.location.amount, serverEvent = 'peuren_deliveries:server:NextStop', args = data })
            end
        end,

        ['deliver'] = function(data, isOwner)
            if not data then return end 

            local cargo = Config.Jobs[data.args.job].cargo
            if not cargo then return end

            local groupId = data.args.groupId
            local pos = data.location.location.pos
            Deliveries.Data['deliver'] = {}
            Utils.CreateBlip('deliver', pos)
            Interface.HideTextUi()

            SetTimeout(2000, function()
                Interface.OpenTextUi(lib.Locale('task_deliver_mail'), {
                    min = 0,
                    max = data.location.amount
                })
            end)

            if isOwner then
                Tasks.Set(groupId, 'deliver', { min = 0, max = data.location.amount, serverEvent = 'peuren_deliveries:server:NextStop', args = data })
            end

            if cargo.package.clothing then
                CreateThread(function()
                    local timer = 0
                    while Deliveries.Data['deliver'] do
                        local result = IsProjectileTypeWithinDistance(pos.x, pos.y, pos.z, `WEAPON_ACIDPACKAGE`, 10.0, true)
    
                        if not result then 
                            DrawMarker(1, pos.x, pos.y, pos.z - 0.9, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 10.0, 10.0, 5.0, 200, 20, 20, 50, false, true, 2, false, nil, nil, false)
                        else
                            DrawMarker(1, pos.x, pos.y, pos.z - 0.9, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 10.0, 10.0, 5.0, 60, 179, 113, 50, false, true, 2, false, nil, nil, false)
                        
                            timer += 1
                            if timer >= 50 then
                                timer = 0
                                ClearAreaOfProjectiles(pos.x, pos.y, pos.z, 10.0, false)
                                Tasks.AddProgress(groupId, 'deliver', 1, {})                     
                            end
                        end
                        Wait(1)
                    end
                end)
            else
                pos = vector4(pos.x, pos.y, pos.z, data.location.location.heading)
                Utils.SpawnPed(data.args.type, pos, function(ped)
                    Deliveries.Data['deliver'].ped = ped
                end, data)
            end
        end,
    },

    Finished = {
        ['pickup'] = function(data)
            if not data then return end

            local groupId = data.args.groupId
            Cache.Set(groupId, 'finished', { state = true })
            Tasks.Set(groupId, 'stock', { min = 0, max = data.args.packages, event = 'peuren_deliveries:client:VehicleOffLoaded', args = data })
        end,

        ['deliver'] = function(data)
            if not data then return end

            local groupId = data.args.groupId
            local cargo = Config.Jobs[data.args.job].cargo
            if not cargo then return end

            if cargo.package.clothing then
                Cache.Set(groupId, 'return-bag', { state = true })
                Tasks.Set(groupId, 'return-bag', { min = 0, max = 1, event = 'peuren_deliveries:client:BagReturned', args = data })
            else
                Cache.Set(groupId, 'return-vehicle', { state = true })
                Tasks.Set(groupId, 'return-vehicle', { min = 0, max = 1, event = 'peuren_deliveries:client:VehicleReturned', args = data })
            end
        end,
    }
}