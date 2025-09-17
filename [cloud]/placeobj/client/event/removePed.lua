local suppressRadius = 20.0
local activeBarriers = {}
local suppressionThread = nil


RegisterNetEvent("PlaceObj:client:removePed:onUpdate")
AddEventHandler("PlaceObj:client:removePed:onUpdate", function(barriers)
    activeBarriers = barriers or {}
    if next(activeBarriers) then
        StartSuppression()
    else
        StopSuppression()
    end
end)

-- Background suppression loop
function StartSuppression()
    print("called StartSuppression")
    if suppressionThread then return end
    suppressionThread = CreateThread(function()
        while true do
            if not next(activeBarriers) then break end

            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)

            for _, playerBarriers in pairs(activeBarriers) do
                for _, coords in pairs(playerBarriers) do
                    local dist = #(playerCoords - vector3(coords.x, coords.y, coords.z))
                    if dist < 300.0 then -- only clear if close enough
                        ClearAreaOfPeds(coords.x, coords.y, coords.z, suppressRadius, 1)
                        ClearAreaOfVehicles(coords.x, coords.y, coords.z, suppressRadius, false, false, false, false, false)
                    end
                end
            end

            Wait(1000)
        end
        suppressionThread = nil
    end)
end

function StopSuppression()
    suppressionThread = nil
end


RegisterPlaceObjCallback("PlaceObj:CB:client:Place:removePed", function(Object)
    TriggerServerEvent("PlaceObj:server:removePed:onPlace", Object)
end)

RegisterPlaceObjCallback("PlaceObj:CB:client:Remove:removePed", function(Object)
    TriggerServerEvent("PlaceObj:server:removePed:onRemove", Object)
end)


function Notify(msg)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(msg)
    DrawNotification(false, true)
end
