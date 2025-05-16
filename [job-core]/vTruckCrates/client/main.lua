local IsMenu = false

function IsPlayerCrateMenu()
    return IsMenu
end

function ShowMenu(data)
    SendNUIMessage({
        display = true,
        type = 'crates',
        model = data.model,
        plate = data.plate,
        data = data.crates,
        crateCount = data.crateCount,
        place = data.place,
        canplace = data.canplace,
        entity = data.entity,
    })
    IsMenu = true
    SetNuiFocus(true, true)
end

function CloseMenu()
    SendNUIMessage({
        display = false,
        reset = true,
    })
    SetNuiFocus(false, false)
    IsMenu = false
end


RegisterNUICallback('take-crate', function(data, cb)
    TriggerEvent('vTruckCrates:client:TakeCrate', data)
    SendNUIMessage({
        display = false,
        reset = true,
    })
    SetNuiFocus(false, false)
    IsMenu = false
    Wait(500)
    cb('ok')
end)

RegisterNetEvent('vTruckCrates:client:TakeCrate')
AddEventHandler('vTruckCrates:client:TakeCrate', function(data)
end)

RegisterNUICallback('place-crate', function(data, cb)
    TriggerEvent('vTruckCrates:client:PlaceCrate', data)

    SendNUIMessage({
        display = false,
        reset = true,
    })
    SetNuiFocus(false, false)
    IsMenu = false
    Wait(500)
    cb('ok')
end)

RegisterNetEvent('vTruckCrates:client:PlaceCrate')
AddEventHandler('vTruckCrates:client:PlaceCrate', function(data)
end)

RegisterNUICallback('close-menu', function(data, cb)
    SendNUIMessage({
        display = false,
        reset = true,
    })
    SetNuiFocus(false, false)
    Wait(500)
    IsMenu = false
    cb('ok')
end)