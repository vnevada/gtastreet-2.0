local checkpoint = nil
local radarZone = nil
local isMonitoring = false
local seenVehicles = {} -- [plate] = thời điểm cuối cùng đi qua
local minSpeed, maxSpeed = 0, 0
local resetTime = 5 * 60 -- 5 phút tính bằng giây

RegisterNetEvent("radar:createCheckpoint")
AddEventHandler("radar:createCheckpoint", function(min, max)
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)

    if checkpoint then DeleteCheckpoint(checkpoint) end

    minSpeed, maxSpeed = min, max
    radarZone = coords
    isMonitoring = true
    seenVehicles = {}

    checkpoint = CreateCheckpoint(47, coords.x, coords.y, coords.z - 1.0, 0.0, 0.0, 0.0, 4.0, 255, 0, 0, 100, 0)

    TriggerEvent("chat:addMessage", {
        args = { "^2Radar:", string.format("Đã đặt radar (%.0f - %.0f mph).", min, max) }
    })

    Citizen.CreateThread(function()
        while isMonitoring do
            Citizen.Wait(200)

            local currentTime = GetGameTimer() / 1000 -- Giây
            local vehicles = GetGamePool("CVehicle")

            for _, veh in ipairs(vehicles) do
                local vehCoords = GetEntityCoords(veh)
                local plate = GetVehicleNumberPlateText(veh)

                if #(vehCoords - radarZone) < 2.5 then
                    local lastSeen = seenVehicles[plate]

                    if not lastSeen or (currentTime - lastSeen) >= resetTime then
                        seenVehicles[plate] = currentTime

                        local speed = GetEntitySpeed(veh) * 2.23694 -- m/s to mph
                        local color = (speed > maxSpeed) and "^1" or "^7"
                        TriggerEvent("chat:addMessage", {
                            args = { string.format("%sRadar: [%s] đang di chuyển với tốc độ %.1f mph", color, plate, speed) }
                        })
                    end
                end
            end
        end
    end)
end)

RegisterNetEvent("radar:clearCheckpoint")
AddEventHandler("radar:clearCheckpoint", function()
    if checkpoint then
        DeleteCheckpoint(checkpoint)
        checkpoint = nil
    end

    isMonitoring = false
    seenVehicles = {}
    TriggerEvent("chat:addMessage", {
        args = { "^3Radar:", "Đã xóa radar." }
    })
end)
