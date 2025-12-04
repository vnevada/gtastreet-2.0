local display = false
local isPaused = false
local frontLocked = false
local frontPlate = nil
local frontData = {}

local function ToggleUI()
    display = not display
    SendNUIMessage({
        type = "ui",
        display = display
    })
    if not display then
        frontLocked = false
        SendNUIMessage({type = "unlock"})
    end
end

RegisterCommand(Config.Command, function()
    if LocalPlayer.state.factionCategory ~= 'police' then return TriggerEvent('chat:addMessage', { args = { '^1ALPR ', 'Bạn không phải cảnh sát' } }) end
    local ped = PlayerPedId()
    if not IsPedInAnyVehicle(ped, false) then return end
    ToggleUI()
end)

RegisterCommand('alpr_lock_front', function()
    if not display then return end
    frontLocked = not frontLocked
    
    if frontLocked then
        SendNUIMessage({
            type = "lock",
            data = frontData 
        })
        if frontData.plate then
            TriggerServerEvent('av_alpr:saveLog', frontData)
        end
    else
        SendNUIMessage({type = "unlock"})
    end
end)
RegisterKeyMapping('alpr_lock_front', 'Lock Front ALPR', 'keyboard', Config.Keys.LockFront)

RegisterCommand('alpr_ui', function()
    local ped = PlayerPedId()
    if not IsPedInAnyVehicle(ped, false) then return end
    if display then
        SetNuiFocus(true, true)
        SendNUIMessage({type = "enterEditMode"})
    else
        TriggerEvent('chat:addMessage', { args = { '^1ALPR ', 'Bạn phải bật ALPR trước' } })
    end
end)

RegisterNUICallback('closeEditMode', function(data, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterCommand(Config.ClearLogCommand, function()
    SendNUIMessage({type = "clearLog"})
end)

local function GetVehicleInDirection(entFrom, coordFrom, coordTo)
	local rayHandle = StartShapeTestCapsule(coordFrom.x, coordFrom.y, coordFrom.z, coordTo.x, coordTo.y, coordTo.z, 5.0, 10, entFrom, 7)
	local _, _, _, _, vehicle = GetShapeTestResult(rayHandle)
	return vehicle
end

local function GetEntityRelativeDirection(myAng, tarAng)
	local angleDiff = math.abs((myAng - tarAng + 180) % 360 - 180)
	if (angleDiff < 45) then return 1 elseif (angleDiff > 135) then return 2 end
	return 0
end

CreateThread(function()
    while true do
        local sleep = 1000
        if display then
            local ped = PlayerPedId()
            local vehicle = GetVehiclePedIsIn(ped, false)
            
            if vehicle ~= 0 then
                if isPaused then
                    isPaused = false
                    SendNUIMessage({ type = "ui", display = true })
                end

                if GetPedInVehicleSeat(vehicle, -1) == ped then
                    sleep = Config.ScanInterval
                    
                    local coords = GetEntityCoords(vehicle)
                    local forward = GetEntityForwardVector(vehicle)
                    
                    if not frontLocked then
                        local frontVeh = GetVehicleInDirection(vehicle, coords, coords + forward * Config.ScanDistance)
                        if DoesEntityExist(frontVeh) and IsEntityAVehicle(frontVeh) then
                             local myH = GetEntityHeading(vehicle)
                             local tarH = GetEntityHeading(frontVeh)
                             local dir = GetEntityRelativeDirection(myH, tarH)
                             if dir > 0 then
                                local plate = GetVehicleNumberPlateText(frontVeh)
                                if plate ~= frontPlate then
                                    frontPlate = plate
                                    local modelLabel = GetDisplayNameFromVehicleModel(GetEntityModel(frontVeh))
                                    local model = GetLabelText(modelLabel)
                                    if model == "NULL" then model = modelLabel end
                                    local color, _ = GetVehicleColours(frontVeh)
                                    local colorName = GetColorName(color)
                                    local plateIndex = GetVehicleNumberPlateTextIndex(frontVeh)
                                    
                                    frontData = {
                                        plate = plate,
                                        model = model,
                                        color = colorName,
                                        plateIndex = plateIndex,
                                        owner = "Scanning..."
                                    }
                                    
                                    TriggerServerEvent('av_alpr:checkOwner', plate, 'front')
                                    
                                    SendNUIMessage({
                                        type = "update",
                                        data = frontData
                                    })
                                end
                            end
                        end
                    end
                end
            else
                if not isPaused then
                    isPaused = true
                    SendNUIMessage({ type = "ui", display = false })
                end
            end
        end
        Wait(sleep)
    end
end)

RegisterNetEvent('av_alpr:setOwner', function(cam, owner)
    if cam == 'front' then
        frontData.owner = owner
        SendNUIMessage({
            type = "updateOwner",
            owner = owner,
            plate = frontData.plate
        })
    end
end)