RegisterNetEvent("Weed:CreatorNUI", function(price)
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "showModalCreateLab"
    })
end)

RegisterNUICallback('getLocation', function(data, cb)
    local type = data.type
    local ped = PlayerPedId()

    if type == "entrance" or type == "ventilation" then
        local pedCoords = GetEntityCoords(ped)
        local pedHeading = GetEntityHeading(ped)

        local coords = {
            x = tonumber(string.format("%.2f", pedCoords.x)),
            y = tonumber(string.format("%.2f", pedCoords.y)),
            z = tonumber(string.format("%.2f", pedCoords.z)),
            heading = tonumber(string.format("%.2f", pedHeading))
        }

        cb(coords)
    end
end)

RegisterNUICallback('createLab', function(data, cb)
    SetNuiFocus(false, false)

    local Main = vector3(tonumber(data.entrance.x), tonumber(data.entrance.y), tonumber(data.entrance.z))
    local Ventilation = vector3(tonumber(data.ventilation.x), tonumber(data.ventilation.y), tonumber(data.ventilation.z))

    local distance = #(Main - Ventilation)
    if distance > 30.0 then
        clientNotify(translate("client", "notify_creator_1"), 3500, "error")
        return 
    end

    TriggerServerEvent("Weed:Create_Laboratory", tonumber(data.price), { 
        Main = vector4(tonumber(data.entrance.x), tonumber(data.entrance.y), tonumber(data.entrance.z), tonumber(data.entrance.heading)),
        Ventilation = {
            coords = vector3(tonumber(data.ventilation.x), tonumber(data.ventilation.y), tonumber(data.ventilation.z)),
            rotation = {p = tonumber(data.ventilation.rp), r = tonumber(data.ventilation.rr), y = tonumber(data.ventilation.ry)}
        }
    })

    cb('ok')
end)