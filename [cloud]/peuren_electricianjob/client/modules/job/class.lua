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

        Utils.RemoveBlip("returnVehicle")
        Utils.RemoveMarker('ReturnVehicle')
        Utils.RemovePrompt('ReturnVehicle')
        Interface.HideTextUi()
        lib.TextUI.Stop()
        
        Cache.Data[id] = nil
        Utils.Data = {
            Blips = {},
            RadiusBlips = {},
            Markers = {},
            Prompts = {}
        }
        
        if isOwner and Jobs.Data?.args?.veh then
            local vehicle = NetworkGetEntityFromNetworkId(Jobs.Data?.args?.veh or 0)
            if DoesEntityExist(vehicle) then
                TriggerEvent('peuren_lib:RemoveVehKeys', vehicle, GetVehicleNumberPlateText(vehicle))
                Wait(250)
                Utils.RemoveVehicle(vehicle)
            end
        end
        
        Jobs.Data = {}
        Calls.Data = {}
        Electrician.Clear(true)
    end,
}