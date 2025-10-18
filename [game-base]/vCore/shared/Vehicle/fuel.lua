

local Vehicle = {}


function Vehicle.GetFuel(vehicleId)
    local fuel

    if GetResourceState('frkn-fuelstationv4') == 'started' then
        local success, result = pcall(function()
            return exports["frkn-fuelstationv4"]:GetFuel(vehicleId)
        end)

        if success and result ~= nil then
            fuel = result
        end
    end

    if fuel == nil then
        local ent = Entity(vehicleId)
        fuel = (ent and ent.state and ent.state.fuel) or 0.0
    end

    return fuel
end


CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        Wait(1000)
        print('Waiting for vCore to load before registering Vehicle module...')
    end

    vCore.RegisterModule('Vehicle', Vehicle)
end)