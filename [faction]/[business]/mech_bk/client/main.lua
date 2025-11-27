-- local ESX = exports['es_extended']:getSharedObject()


-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 10000
--         if LocalPlayer.state.Business or job.name ~= 'unemployed' then
--             Sleep = 5000
--             for i, v in pairs(Config.Mechanic) do

--                 print(Config.AllowedJob[i], job.name)

--                 if LocalPlayer.state.Business.tag == i or Config.AllowedJob[i] == job.name then
--                     local pCoords = GetEntityCoords(PlayerPedId())
--                     local GarageCoords = vec3(v.GarageCoords.x, v.GarageCoords.y, v.GarageCoords.z)
--                     local SpawnCoords = vec3(v.SpawnCoords.x, v.SpawnCoords.y, v.SpawnCoords.z)
                    
--                     if GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
--                         local gDist = #(GarageCoords - pCoords)
--                         if gDist < 20 then
--                             Sleep = 1000

--                             if gDist >= 4 then
--                                 Sleep = 2
--                                 DrawMarker(0, GarageCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.8, 0.8, 0.8, 66, 100, 122, 150, false, false, 2, true, false, false, false)
--                             else
--                                 Sleep = 2
--                                 Client.Function.Draw3DText(('~c~%s~n~Bam ~b~[E]~c~ de tuong tac'):format(v.Name), GarageCoords)
--                                 if IsControlPressed(0, 38) then
--                                     ShowMechGarage(i)
--                                     Sleep = 5000
--                                 end
--                             end
--                         end
--                     else
--                         local gDist = #(SpawnCoords - pCoords)
--                         if gDist < 20 then
--                             Sleep = 1000
--                             if gDist >= 4 then
--                                 Sleep = 2
--                                 DrawMarker(0, SpawnCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.8, 0.8, 0.8, 66, 100, 122, 150, false, false, 2, true, false, false, false)
--                             else
--                                 Sleep = 2
--                                 Client.Function.Draw3DText(('~c~%s~n~Bam ~b~[E]~c~ de tuong tac'):format(v.Name), SpawnCoords)
--                                 if IsControlPressed(0, 38) then
--                                     DespawnVehicle(i, GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId(), false)))
--                                     Sleep = 5000
--                                 end
--                             end
--                         end
--                     end
--                 end
                
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)



local ESX = exports['es_extended']:getSharedObject()
local PlayerData = ESX.GetPlayerData() -- Get data immediately


RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
end)


RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    PlayerData.job = job
end)

Citizen.CreateThread(function()
    while true do
        
        local Sleep = 5000 
        local pCoords = GetEntityCoords(PlayerPedId())
        local playerJobName = PlayerData.job and PlayerData.job.name or 'unemployed'

        
        for k, v in pairs(Config.Mechanic) do
            
            local hasAccess = false

            
            if LocalPlayer.state.Business and LocalPlayer.state.Business.tag == k then
                hasAccess = true
            end
            
            if Config.AllowedJob[k] and Config.AllowedJob[k][playerJobName] then
                hasAccess = true
            end

            print(hasAccess)
            if hasAccess then
                
                local GarageCoords = vec3(v.GarageCoords.x, v.GarageCoords.y, v.GarageCoords.z)
                local SpawnCoords = vec3(v.SpawnCoords.x, v.SpawnCoords.y, v.SpawnCoords.z)
                local distToGarage = #(GarageCoords - pCoords)
                local distToSpawn = #(SpawnCoords - pCoords)

                
                if distToGarage < 20 or distToSpawn < 20 then
                    Sleep = 5 
                    
                    local ped = PlayerPedId()
                    local isInVehicle = IsPedInAnyVehicle(ped, false)

                    
                    if not isInVehicle then
                        if distToGarage < 20 then
                            DrawMarker(2, GarageCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.3, 0.3, 0.3, 66, 100, 122, 150, false, false, 2, true, false, false, false)
                            
                            if distToGarage < 2 then
                                Client.Function.Draw3DText(('~c~%s~n~Bam ~b~[E]~c~ de tuong tac'):format(v.Name), GarageCoords)
                                if IsControlJustPressed(0, 38) then 
                                    ShowMechGarage(k)
                                end
                            end
                        end

                    
                    else
                        if distToSpawn < 20 then
                            DrawMarker(2, SpawnCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.5, 200, 50, 50, 150, false, false, 2, true, false, false, false)
                            
                            if distToSpawn < 3 then
                                Client.Function.Draw3DText(('~c~%s~n~Bam ~b~[E]~c~ de cat xe'):format(v.Name), SpawnCoords)
                                if IsControlJustPressed(0, 38) then
                                    DespawnVehicle(k, GetVehicleNumberPlateText(GetVehiclePedIsIn(ped, false)))
                                end
                            end
                        end
                    end
                end
            end
        end
        
        Citizen.Wait(Sleep)
    end
end)