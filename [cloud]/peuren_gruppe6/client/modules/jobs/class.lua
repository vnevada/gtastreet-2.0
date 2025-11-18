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
    ---Clears job data
    ---@param isOwner boolean
    Clear = function(isOwner)
        if not next(Jobs.Data) then return end
        local id = Jobs.Data.args.groupId

        if isOwner and Jobs.Data.args.veh then
            local vehicle = NetworkGetEntityFromNetworkId(Jobs.Data.args.veh)
            local cargo = Entity(vehicle).state.cargo

            if cargo then
                Entity(vehicle).state:set('cargo', {}, true)
                TriggerServerEvent('peuren_gruppe6:updateTrunkState', Jobs.Data.args.veh, {})
            end
            
            if DoesEntityExist(vehicle) then
                TriggerEvent('peuren_lib:RemoveVehKeys', vehicle, GetVehicleNumberPlateText(vehicle))
                Wait(250)
                Utils.RemoveVehicle(vehicle)
            end

            Contracts.Remove(isOwner)
        end

        Utils.RemoveMarker('vehicle-return')
        Utils.RemoveBlip('returnVehicle')
        Interface.HideTextUi()
        Vehicle.Marker = nil
        Cache.Data[id] = nil
        Interactions.Data[id] = nil
        Utils.Data = {}
        Jobs.Data = {}
        TriggerServerEvent('peuren_gruppe6:setBagCarryingState', false)
    end,
}