local vlib      = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

local garage = nil

ShowMechGarage = function(mechGarage)
    local PlayerData = GetPlayerData()
    
    if not PlayerData.tag or PlayerData.tag ~= mechGarage then return vlib:Notify(playerId, 6000, 'error', ('Bạn không có trong doanh nghiệp %s.'):format(Until.Function.FirstToUpper(mechGarage))) end

    garage = mechGarage
    local response = lib.callback.await('MechGarage:callback:GetAllVehicleFromMechGarage', source, mechGarage, true)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        reset = true,
        mechGarage = Until.Function.FirstToUpper(mechGarage),
    })

    if #response == 0 then
        SendNUIMessage({
            display = true,
            nomore = true,
            mechGarage = Until.Function.FirstToUpper(mechGarage),
        })
    else
        for i, v in ipairs(response) do
            local vHealth = json.decode(v.health)
            SendNUIMessage({
                results = true,
                display = true,
                mechGarage = Until.Function.FirstToUpper(mechGarage),
                owner = v.owner.name,
                ownerid = v.owner.id,
                id = v.id,
                model = v.name,
                plate = v.plate,
                health = math.floor(vHealth.engine),
            })
        end
    end
end

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)

RegisterNUICallback('TakeVehicle', function(data, cb)
    exports.vehicleCore:SpawnVehicle(data.plate, data.model, true, Config.Mechanic[garage].SpawnCoords)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    cb('ok')
end)

DespawnVehicle = function(mechGarage, plate)

    local response = lib.callback.await('MechGarage:callback:GetDataVehicle', source, plate)

    if response[1] then
        exports.vehicleCore:RemoveVehicle(response[1].plate, response[1].name, mechGarage)
    else
        vlib:Notify(playerId, 6000, 'error', 'Phương tiện này không có ai sở hữu.')
    end
end