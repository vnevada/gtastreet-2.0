local vCore = exports['vCore']:getCore()
local vlib      = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())
local ESX = exports['es_extended']:getSharedObject()
local job = ESX.GetPlayerData().job



local garage = nil

ShowMechGarage = function(mechGarage)
    local PlayerData = GetPlayerData()
    vCore.Util.dumpTable(PlayerData)
    local response
    
    if PlayerData.inputType == 'Business' then 
        response = lib.callback.await('MechGarage:callback:GetAllVehicleFromMechGarage', source, mechGarage, true)
    elseif PlayerData.inputType == 'Job' then
        response = lib.callback.await('MechGarage:callback:GetAllVehicleFromMechGarage', source, job.name, true)
    else
        return vlib:Notify(playerId, 6000, 'error', ('Bạn không có trong doanh nghiệp %s.'):format(Until.Function.FirstToUpper(mechGarage)))
    end

    -- if not PlayerData.tag or PlayerData.tag ~= mechGarage then return vlib:Notify(playerId, 6000, 'error', ('Bạn không có trong doanh nghiệp %s.'):format(Until.Function.FirstToUpper(mechGarage))) end

    garage = mechGarage
    print(garage)
    -- local response = lib.callback.await('MechGarage:callback:GetAllVehicleFromMechGarage', source, mechGarage, true)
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
                owner = ('%s %s'):format(v.firstname, v.lastname),
                ownerid = v.identifier,
                id = v.id,
                model = v.name,
                plate = v.plate,
                health = math.floor(vHealth.engine),
            })
        end
    end
end

DespawnVehicle = function(mechGarage, plate)

    local response = lib.callback.await('MechGarage:callback:GetDataVehicle', source, plate)

    if response[1] then
        exports.vehicleCore:RemoveVehicle(response[1].plate, response[1].name, mechGarage)
        print('Despawned vehicle with plate: ' .. response[1].plate.. ' from mech garage: ' .. mechGarage)
    else
        vlib:Notify(playerId, 6000, 'error', 'Phương tiện này không có ai sở hữu.')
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

