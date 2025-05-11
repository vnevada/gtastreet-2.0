function CheckGarage(garage)
    local results = false
    for i, v in pairs(Config.Mechanic) do
        if garage == i then
            results = true
            break
        end
    end
    return results
end

exports('CheckGarage', CheckGarage)