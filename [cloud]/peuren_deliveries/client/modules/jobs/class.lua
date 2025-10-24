Jobs = {
    Data = {},

    ---Loads client sided job data
    ---@param data table
    ---@return table
    Load = function(data)
        Jobs.Data = data
        Jobs.Data.args.client = {}
        return Jobs.Data
    end,

    Clear = function(isOwner)
        if not Jobs.Data.args then return end
        local id = Jobs.Data.args.groupId

        SendNUIMessage({ type = 'page', value = 'job' })
        SendNUIMessage({ type = 'current', value = {} })

        if isOwner and Jobs.Data.args.veh then
            local vehicle = NetworkGetEntityFromNetworkId(Jobs.Data.args.veh)
            local cargo = Entity(vehicle).state.cargo
            
            if cargo then
                Entity(vehicle).state:set('cargo', {}, true)
                TriggerServerEvent('peuren_deliveries:updateTrunkState', Jobs.Data.args.veh, {})
            end

            if DoesEntityExist(vehicle) then
                TriggerEvent('peuren_lib:RemoveVehKeys', vehicle, GetVehicleNumberPlateText(vehicle))
                Wait(250)
                TriggerServerEvent('peuren_deliveries:removeVehicle', Jobs.Data.args.veh)
            end
        end

        if isOwner and #Jobs.Data.args.props > 0 then
            for _, netId in pairs(Jobs.Data.args.props) do
                local entity = NetworkGetEntityFromNetworkId(netId)
                TriggerServerEvent('peuren_deliveries:removeObject', netId)

                local packages = Entity(entity).state['packages']
                if packages then
                    Entity(entity).state:set('packages', {}, true)
                    TriggerServerEvent('peuren_deliveries:updatePalletState', netId, {})
                end
            end
        end

        local carrying = Cache.Get(id, 'caryying')
        if carrying then
            if carrying.state then
                local cargo = Config.Jobs[Jobs.Data.args.job].cargo
                if cargo then
                    if cargo.package.clothing then
                        local ped = PlayerPedId()
                        local clohting = IsPedMale(ped) and cargo.package.clothing.male or cargo.package.clothing.female
                        SetPedComponentVariation(ped, clohting.id, -1, 0, 0)
                        Cache.Set(id, 'holding', { state = false })
                        Cache.Set(id, 'caryying', { state = false, type = nil, netId = nil })
                    end
                end
            end
        end

        if Config.ApplyOutfit and Jobs.Data.args.started then
            lib.Clothing.Reset()
        end

        Deliveries.Remove['pickup'](Jobs.Data)
        Deliveries.Remove['deliver'](Jobs.Data)
        Utils.RemoveMarker('finish'..id)
        Utils.RemoveMarker('pallet'..id)
        Utils.RemoveBlip('returnPoint')
        Utils.RemoveBlip('vehicle')
        Utils.RemoveBlip('bag')
        Utils.RemoveBlip('pallet')
        Cache.Data[id] = nil
        Deliveries.Data[id] = nil
        Interactions.Data[id] = nil
        Utils.Data = {
            Blips = {},
            RadiusBlips = {},
            Markers = {},
        }
        Jobs.Data = {}
        lib.TextUI.Stop()
        Interface.HideTextUi()
    end,

    Type = {
        ['deliver'] = function()
            local job = Jobs.Data.args
            if not job then return end

            local spawns = Config.Center.Spawns
            local data = Config.Jobs[job.job]

            Tasks.Set(job.groupId, 'load-veh', {
                min = 0,
                max = data.cargo.package.clothing and 1 or job.packages,
                event = 'peuren_deliveries:client:VehicleLoaded',
                args = {
                    stop = Jobs.Data.args.stops[#Jobs.Data.args.stops],
                    data =  Jobs.Data.args
                }
            })

            if job.job ~= 'mailboy' then
                Interface.OpenTextUi(lib.Locale('task_load_veh'), {
                    min = 0,
                    max = job.packages
                })
            end

            Props.CreateJobEntities(job.groupId, {
                spawns = spawns.package,
                cargo = data.cargo,
                packages = job.packages,
                pallets = math.ceil(Jobs.Data.pCount / 2)
            })

            Vehicle.SapwnVehicle(spawns.vehicle, data.vehicle)
        end,

        ['pickup'] = function()
            local job = Jobs.Data.args
            if not job then return end

            local id = job.groupId
            if not id then return end

            local spawns = Config.Center.Spawns
            local data = Config.Jobs[job.job]
            
            if data.cargo.package.clothing then
                Tasks.Set(id, 'load-veh', {
                    min = 0,
                    max = data.cargo.package.clothing and 1 or job.packages,
                    event = 'peuren_deliveries:client:VehicleLoaded',
                    args = {
                        stop = Jobs.Data.args.stops[#Jobs.Data.args.stops],
                        data =  Jobs.Data.args
                    }
                })

                Props.CreateJobEntities(id, {
                    spawns = spawns.package,
                    cargo = data.cargo,
                    packages = job.packages,
                    pallets = math.ceil(Jobs.Data.pCount / 2)
                })
            else
                TriggerServerEvent('peuren_deliveries:server:VehicleLoaded', {
                    stop = Jobs.Data.args.stops[#Jobs.Data.args.stops],
                    data =  Jobs.Data.args
                })
            end

            Vehicle.SapwnVehicle(spawns.vehicle, data.vehicle)
        end,
    },

    HandleJob = function()
        local job = Jobs.Data.args
        Jobs.Type[job.type]()
    end
}