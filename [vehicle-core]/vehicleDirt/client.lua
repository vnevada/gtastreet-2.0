
local lastCoords = nil
local accumulatedDirtDistance = 0.0
local lastSaveTime = 0


local Config = {
    Interval = 500.0,       -- Distance traveled before adding dirt
    Increment = 1.0,        -- Amount of dirt to add
    OffRoadMultiplier = 4.0,-- Faster dirt off-road
    SaveInterval = 60000    -- Auto-save every 60 seconds while driving
}


local function TrimPlate(plate)
    if not plate then return nil end
    return (string.gsub(plate, '^%s*(.-)%s*$', '%1'))
end


local function SaveVehicleDirt(vehicleEntity)
    if not DoesEntityExist(vehicleEntity) then return end
    
    local plate = TrimPlate(GetVehicleNumberPlateText(vehicleEntity))
    if not plate then return end

    local dirtLevel = GetVehicleDirtLevel(vehicleEntity)
    TriggerServerEvent('vehicleDirt:saveDirtLevel', plate, dirtLevel)
end


local function Export_SetDirtLevel(vehicle, level)
    if not DoesEntityExist(vehicle) then return false end
    
    local lvl = level + 0.0
    
    if lvl < 0.0 then lvl = 0.0 end
    if lvl > 15.0 then lvl = 15.0 end

    SetVehicleDirtLevel(vehicle, lvl)
    Entity(vehicle).state:set('dirtLevel', lvl, true)
    
    local plate = TrimPlate(GetVehicleNumberPlateText(vehicle))
    if plate then
        TriggerServerEvent('vehicleDirt:saveDirtLevel', plate, lvl)
    end
    
    return true
end

local function Export_GetDirtLevel(vehicle)
    if not DoesEntityExist(vehicle) then return 0.0 end
    return GetVehicleDirtLevel(vehicle)
end

exports('SetDirtLevel', Export_SetDirtLevel)
exports('GetDirtLevel', Export_GetDirtLevel)



RegisterCommand('setdirt', function(source, args)
    local vehicle = cache.vehicle
    if not vehicle then 
        return print('[DirtSystem] You must be in a vehicle to use this.') 
    end

    -- Default to 15.0 (max) if no argument provided
    local level = args[1] and tonumber(args[1]) or 15.0
    
    Export_SetDirtLevel(vehicle, level)
    print('[DirtSystem] Set dirt level to: ' .. level)
end)


CreateThread(function()
    while true do
        local sleep = 1000 
        local vehicle = cache.vehicle
        
        if vehicle and GetPedInVehicleSeat(vehicle, -1) == cache.ped then
            local currentCoords = GetEntityCoords(vehicle)

            if lastCoords then
                local dist = #(currentCoords - lastCoords)
                
                if dist > 0.5 then
                    local isOnRoad = IsPointOnRoad(currentCoords.x, currentCoords.y, currentCoords.z, 0)
                    local multiplier = isOnRoad and 1.0 or Config.OffRoadMultiplier
                    
                    accumulatedDirtDistance = accumulatedDirtDistance + (dist * multiplier)

                    if accumulatedDirtDistance >= Config.Interval then
                        local currentDirt = GetVehicleDirtLevel(vehicle)
                        if currentDirt < 15.0 then
                            local newDirt = math.min(15.0, currentDirt + Config.Increment)
                            
                            SetVehicleDirtLevel(vehicle, newDirt)
                            Entity(vehicle).state:set('dirtLevel', newDirt, true)
                        end
                        accumulatedDirtDistance = 0.0
                    end
                end
            end

            if GetGameTimer() - lastSaveTime > Config.SaveInterval then
                SaveVehicleDirt(vehicle)
                lastSaveTime = GetGameTimer()
            end

            lastCoords = currentCoords
        else
            lastCoords = nil
            accumulatedDirtDistance = 0.0
        end
        
        Wait(sleep)
    end
end)