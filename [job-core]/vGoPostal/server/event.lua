local allEvents = {
    ["GoPostal:server:RemoveVehicle"]   = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterNetEvent('GoPostal:server:RemoveVehicle', function(plate)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    for i, v in pairs(GetAllVehicles()) do
        local VehicleData = Entity(v).state.GoPostal
        if VehicleData then
            print(Trim(GetVehicleNumberPlateText(v)) == plate, Trim(GetVehicleNumberPlateText(v)), plate)
            if Trim(GetVehicleNumberPlateText(v)) == plate or VehicleData.Starter == Player(source).state.playerName then
                DeleteEntity(v)
            end
        end
    end
end)