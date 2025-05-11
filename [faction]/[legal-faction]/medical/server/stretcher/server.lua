local StretcherObject = {
    ['fernocot']        = { name = 'Stretcher #1', hash =  682964899,
                                position = { x = -0.05, y = 0.025, z = 2.14, rx = 0.0, ry = 0.0, rz = -93.0 },
                            lowered = { key = 'loweredfernocot', hash = 1453045878,
                                        position = { x = -0.05, y = 0.025, z = 1.48, rx = 0.0, ry = 0.0, rz = -93.0 }
                                      }
                        },
    ['strykergurney']   = { name = 'Stretcher #2', hash = -568829585, 
                            position = {  x = -0.05, y = 0.025, z = 2.1, rx = 0.0, ry = 0.0, rz = -93.0 },
                            lowered = { key = 'loweredstrykergurney', hash = -434862244,
                                        position = { x = -0.05, y = 0.025, z = 1.7, rx = 0.0, ry = 0.0, rz = -93.0  }
                                      }
                        },
}

RegisterServerEvent('Stretcher:server:CreateStretcher', function(model, coords)
    ESX.OneSync.SpawnObject(model, coords, 100, function(object)
        FreezeEntityPosition(object, true)
    end)
end)


RegisterServerEvent('Stretcher:server:RemoveStretcherFromCoords', function(coords, dist)
    local object = GetAllObjects()
    for i = 1, #object do
        for _, v in pairs(StretcherObject) do
            if GetEntityModel(object[i]) == v.hash then
                if #(GetEntityCoords(object[i]) - coords) < dist then
                    DeleteEntity(object[i])
                end
            end
        end
    end
end)