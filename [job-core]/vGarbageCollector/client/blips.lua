local Blips = {
    Job      = nil,
    Classify = nil,
    Disposal = {
        ['Recycling'] = nil,
        ['Organic']   = nil,
        ['Inorganic'] = nil,
    },
}

Citizen.CreateThread(function()
    if Config.Blips.Enable then
        Blips.Job = AddBlipForCoord(Config.Blips.Coords)
        SetBlipSprite(Blips.Job, Config.Blips.Icon)
        SetBlipDisplay(Blips.Job, 4)
        SetBlipScale(Blips.Job, 0.8)
        SetBlipColour(Blips.Job, 5)
        SetBlipAsShortRange(Blips.Job, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(("%s%s"):format(Config.Blips.TextColor, Config.Blips.Text))
        EndTextCommandSetBlipName(Blips.Job)
    end
end)

local Classify = {}

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000

        local Data = LocalPlayer.state.GarbageCollector
        if Data then
            if Data.IsVehicle then
                local vData = Entity(Data.IsVehicle.ID).state.TrashData
                if vData then
                    if vData.Weight then
                        if vData.Weight > 0 and not vData.Classify then
                            local ClassifyData = {
                                ['Default'] = {
                                    Distance = #(GetEntityCoords(PlayerPedId()) - Config.Classify.Coords),
                                    Coords   = Config.Classify.Coords,
                                },
                                ['Inside'] = {
                                    Distance = #(GetEntityCoords(PlayerPedId()) - Config.Classify.CoordsInside),
                                    Coords   = Config.Classify.CoordsInside
                                }
                            }
                            if not Blips.Classify then
                                local Coords = ClassifyData['Inside'].Coords
                                if ClassifyData['Default'].Distance > 10 then
                                    Coords = ClassifyData['Default'].Coords
                                end
                                Blips.Classify = AddBlipForCoord(Coords)
                                SetBlipSprite(Blips.Classify, Config.Classify.Icon)
                                SetBlipDisplay(Blips.Classify, 4)
                                SetBlipScale(Blips.Classify, 0.8)
                                SetBlipColour(Blips.Classify, Config.Classify.Color)
                                SetBlipAsShortRange(Blips.Classify, true)
                                BeginTextCommandSetBlipName("STRING")
                                AddTextComponentString(("%s%s"):format(Config.Classify.TextColor, Config.Classify.Text))
                                EndTextCommandSetBlipName(Blips.Classify)
                            else
                                local Coords = ClassifyData['Inside'].Coords
                                if ClassifyData['Default'].Distance > 10 and ClassifyData['Inside'].Distance > 30 then
                                    Coords = ClassifyData['Default'].Coords
                                end
                                SetBlipCoords(Blips.Classify, Coords)
                            end
                        else
                            if vData.Classify then
                                if Blips.Classify then
                                    if GetBlipCoords(Blips.Classify) ~= Config.Classify.CoordsOutside then
                                        SetBlipCoords(Blips.Classify, Config.Classify.CoordsOutside)
                                    end
                                end
                                if not Blips.Classify then
                                    print('Ceate')
                                    Blips.Classify = AddBlipForCoord(Config.Classify.CoordsOutside)
                                    SetBlipSprite(Blips.Classify, Config.Classify.Icon)
                                    SetBlipDisplay(Blips.Classify, 4)
                                    SetBlipScale(Blips.Classify, 0.8)
                                    SetBlipColour(Blips.Classify, Config.Classify.Color)
                                    SetBlipAsShortRange(Blips.Classify, true)
                                    BeginTextCommandSetBlipName("STRING")
                                    AddTextComponentString(("%s%s"):format(Config.Classify.TextColor, Config.Classify.Text))
                                    EndTextCommandSetBlipName(Blips.Classify)
                                end
                            end
                            if vData.Disposal then
                                Classify.RemoveBlip(3)
                            end
                        end
                    end
                else
                    Classify.RemoveBlip(2)
                end
            end
        else
            Classify.RemoveBlip(1)
        end

        Wait(Sleep)
    end
end)

Classify.RemoveBlip = function(id)
    if Blips.Classify then
        -- xóa blip trước rồi mới nil để chắc chắn biến mất khỏi map
        RemoveBlip(Blips.Classify)
        Blips.Classify = nil
        -- dùng print theo kiểu tham số (không nối chuỗi) để tránh nil
        print('vGarbageCollector Debug: Removed Classify Blip', id or 'N/A')
    end
end


local Disposal = {}

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000

        local Data = LocalPlayer.state.GarbageCollector
        
        if Data then
            if Data.IsVehicle then
                local vData = Entity(Data.IsVehicle.ID).state.TrashData
                if vData then
                    if vData.Disposal == true then
                        for i, v in pairs(Config.Disposal.Data) do
                            if not Blips.Disposal[i] then
                                Blips.Disposal[i] = AddBlipForCoord(vec3(v.Coords.x, v.Coords.y, v.Coords.z))
                                SetBlipSprite(Blips.Disposal[i], Config.Disposal.Icon)
                                SetBlipDisplay(Blips.Disposal[i], 4)
                                SetBlipScale(Blips.Disposal[i], 0.8)
                                SetBlipColour(Blips.Disposal[i], Config.Disposal.Color)
                                SetBlipAsShortRange(Blips.Disposal[i], true)
                                BeginTextCommandSetBlipName("STRING")
                                AddTextComponentString(("%s%s"):format(Config.Disposal.TextColor, i .. ' Disposal'))
                                EndTextCommandSetBlipName(Blips.Disposal[i])
                            end
                        end
                    else
                        Disposal.RemoveBlip()
                    end
                end
            else
                Disposal.RemoveBlip()
            end
        else
            Disposal.RemoveBlip()
        end
        Wait(Sleep)
    end
end)

Disposal.RemoveBlip = function()
    for i, v in pairs(Blips.Disposal) do
        if v then
            RemoveBlip(v)
            Blips.Disposal[i] = nil
            print('vGarbageCollector Debug: Removed Disposal Blip -', i)
        end
    end
end

function RemoveBlips(type)
    print(type)
    Classify.RemoveBlip()
    Disposal.RemoveBlip()
end

RegisterNetEvent('GarbageCollector:client:BlipDebug', function()
    print('[BLIPS]')
    print(('> Blip Job? (Results: %s)'):format(Blips.Job))
    print(('> Blip Classify? (Results: %s)'):format(Blips.Job))
    print(('> Blip Disposal Recycling? (Results: %s)'):format(Blips.Disposal['Rác Tái Chế']))
    print(('> Blip Disposal Organic?   (Results: %s)'):format(Blips.Disposal['Hữu Cơ']))
    print(('> Blip Disposal Inorganic? (Results: %s)'):format(Blips.Disposal['Vô Cơ']))
end)