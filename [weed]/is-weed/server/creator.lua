RegisterNetEvent("Weed:Create_Laboratory", function(price, coords, id)
    local random_name = generateRandomString(5)
    local foundName, tooClose = false, false

    for k, v in pairs(Lab) do
        local existingCoords = v.coords['Main']
        local newCoords = coords['Main']

        local distance = #(vector3(existingCoords.x, existingCoords.y, existingCoords.z) - vector3(newCoords.x, newCoords.y, newCoords.z))

        if distance < 30 then
            tooClose = true
            break
        end

        if k == random_name then
            foundName = true
            break
        end
    end

    if tooClose then serverNotify(source, translate("server", "notify_creator_error_1"), 5000, "error") return end

    if foundName then TriggerEvent("Weed:Create_Laboratory", price, coords, source) return end

    Lab[random_name] = {
        coords = coords,
        price = price,
        lab_keys = {},
        data = {
            cleaning = {"buckets", "carton1", "carton2", "carton3", "broken-bottles", "chips"},
            ventilation = {},
            heater = {},
            watering_can = {},
            water_tank = {capacity = 0.0},
            pots = {["pot1"] = {}, ["pot2"] = {}, ["pot3"] = {}, ["pot4"] = {}, ["pot5"] = {}, ["pot6"] = {}, ["pot7"] = {}, ["pot8"] = {}, ["pot9"] = {}, ["pot10"] = {}, ["pot11"] = {}}
        },
        bill = {usedWatts = 0},
        darkweb_rep = 0
    }

    while not Lab[random_name] do
        Wait(5)
    end

    exports.oxmysql:execute('INSERT INTO weed_laboratories (name, coords, price, lab_keys, data, darkweb_rep, bill) VALUES (@name, @coords, @price, @lab_keys, @data, @darkweb_rep, @bill)',
    {
        ['@name'] = random_name,
        ['@coords'] = json.encode(Lab[random_name].coords),
        ['@price'] = Lab[random_name].price,
        ['@lab_keys'] = json.encode(Lab[random_name].lab_keys),
        ['@data'] = json.encode(Lab[random_name].data),
        ['@darkweb_rep'] = Lab[random_name].darkweb_rep,
        ['@bill'] = json.encode(Lab[random_name].bill)
    })

    local creatingPlayer = source or id

    serverNotify(creatingPlayer, translate("server", "notify_creator_error_2", random_name), 5000, "success")
end)