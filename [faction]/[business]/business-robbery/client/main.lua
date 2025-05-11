Citizen.CreateThread(function()
    while true do
        
        if data[1].SafePoint then
            local pC, pR = data[1].SafePoint.position, data[1].SafePoint.rotation
            local Position = vec3(pC.x, pC.y, pC.z)
            local Rotation = vec3(pR.x, pR.y, pR.z)
            local distance = #(coords - Position)
        
            if distance < 100 then
                local model = `prop_ld_int_safe_01`
                ESX.Streaming.RequestModel(model)
                local object = lib.getClosestObject(Position, 1)
        
                if not object then
                    local safe = CreateObject(model, Position.x, Position.y, Position.z, false, false, false)
                    FreezeEntityPosition(safe, true)
                    SetEntityCoords(safe, Position.x, Position.y, Position.z)
                    SetEntityRotation(safe, Rotation.x, Rotation.y, Rotation.z)
                    SetEntityCollision(safe, true, true)
                else
                    if GetEntityModel(object) == model then
                        if distance < 4 then
                            if exports.ox_inventory:GetItemCount('lockpick') > 0 then 
                                Draw3DText(Position-vec3(0.0,0.0,0.5), ('Két sắt~n~Sử dụng Lockpick để phá két'):format(BusinessData[i].name))
                            end
                        end
                        FreezeEntityPosition(object, true)
                        SetEntityCoords(object, Position.x, Position.y, Position.z)
                        SetEntityRotation(object, Rotation.x, Rotation.y, Rotation.z)
                        SetEntityCollision(object, true, true)
                    end
                end
            end
        end
    end
end)