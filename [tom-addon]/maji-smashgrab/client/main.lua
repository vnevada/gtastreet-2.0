local vehiclesWithItems = {}
local searchedVehicles = {}
local spawnedModels = {}
local processedVehicles = {}
local protectedVehicles = {}

CreateThread(function()
    Wait(5000)
    
    if GetResourceState('ox_lib') == 'started' then
        exports.ox_lib:notify({
            title = 'Smash & Grab',
            description = 'Script loaded successfully!',
            type = 'success',
            duration = 3000
        })
    end
    
    CleanupLeftoverZones()
    Wait(2000)
    SpawnVehicleItems()
    VehicleCleanupSystem()
end)

local function dot(a, b) return a.x*b.x + a.y*b.y + a.z*b.z end

local function worldToLocalOffset(e, worldVec)
    local rx, fy, uz = GetEntityMatrix(e)   -- right, forward, up
    return vector3(dot(worldVec, rx), dot(worldVec, fy), dot(worldVec, uz))
end


function CleanupLeftoverZones()
    if GetResourceState('ox_target') == 'started' then
        for i = 1, 500 do
            for j = 1, 4 do
                local patterns = {
                    'smash_grab_' .. i .. '_driver_door',
                    'smash_grab_' .. i .. '_passenger_door', 
                    'smash_grab_' .. i .. '_rear_left_door',
                    'smash_grab_' .. i .. '_rear_right_door'
                }
                
                for _, pattern in pairs(patterns) do
                    pcall(function()
                        exports.ox_target:removeZone(pattern)
                    end)
                end
            end
        end
    end
end

function GetAvailableSeats(vehicle)
    local seats = {}
    local maxSeats = GetVehicleMaxNumberOfPassengers(vehicle)
    
    table.insert(seats, -1)
    
    if maxSeats >= 1 then
        table.insert(seats, 0)
    end
    
    if maxSeats >= 3 then
        table.insert(seats, 1)
        if maxSeats >= 4 then
            table.insert(seats, 2)
        end
    end
    
    return seats
end

-- function IsPlayerOwnedVehicle(vehicle)
--     if not Config.VehicleItems.OnlyPedVehicles then
--         return false
--     end
    
--     local driver = GetPedInVehicleSeat(vehicle, -1)
--     if driver and driver ~= 0 then
--         if IsPedAPlayer(driver) then
--             return true
--         end
--         if DoesEntityExist(driver) and not IsPedDeadOrDying(driver, true) then
--             return true
--         end
--     end
    
--     local maxSeats = GetVehicleMaxNumberOfPassengers(vehicle)
--     for seat = 0, maxSeats do
--         local passenger = GetPedInVehicleSeat(vehicle, seat)
--         if passenger and passenger ~= 0 then
--             if IsPedAPlayer(passenger) then
--                 return true
--             end
--             if DoesEntityExist(passenger) and not IsPedDeadOrDying(passenger, true) then
--                 return true
--             end
--         end
--     end
    
--     local vehicleCoords = GetEntityCoords(vehicle)
--     local players = GetActivePlayers()
    
--     for _, player in pairs(players) do
--         local playerPed = GetPlayerPed(player)
--         if playerPed and playerPed ~= PlayerPedId() then
--             local playerCoords = GetEntityCoords(playerPed)
--             if #(vehicleCoords - playerCoords) < 5.0 then
--                 local playerVehicle = GetVehiclePedIsIn(playerPed, true)
--                 if playerVehicle == vehicle then
--                     return true
--                 end
--             end
--         end
--     end
    
--     local lockStatus = GetVehicleDoorLockStatus(vehicle)
--     if lockStatus == 4 then
--         return true
--     end
    
--     return false
-- end

function GetCurrentZone(coords)
    return GetNameOfZone(coords.x, coords.y, coords.z)
end

function CalculateSpawnChance(vehicle, coords)
    local baseChance = Config.VehicleItems.BaseSpawnChance
    local vehicleModel = GetEntityModel(vehicle)
    local modelName = GetDisplayNameFromVehicleModel(vehicleModel):lower()
    
    local vehicleMultiplier = Config.VehicleSpawnChances[modelName] or 0.0
    local finalChance = baseChance * vehicleMultiplier
    
    return math.min(finalChance, 100)
end

function SelectItemModel()
    local availableModels = {}
    
    for modelType, modelData in pairs(Config.ItemModels) do
        local weight = modelData.spawnChance
        
        for i = 1, math.floor(weight) do
            table.insert(availableModels, modelType)
        end
    end
    
    if #availableModels > 0 then
        return availableModels[math.random(#availableModels)]
    end
    
    for modelType, _ in pairs(Config.ItemModels) do
        return modelType
    end
    
    return nil
end

-- ==== Helper: phát hiện người CHƠI trong xe ====
local function IsPlayerPed(ped)
    if not ped or ped == 0 then return false end
    local idx = NetworkGetPlayerIndexFromPed(ped)
    return idx ~= -1 and NetworkIsPlayerActive(idx)
end

function HasAnyPlayerInside(vehicle)
    if not vehicle or vehicle == 0 or not DoesEntityExist(vehicle) then return false end
    local driver = GetPedInVehicleSeat(vehicle, -1)
    if driver and driver ~= 0 and IsPlayerPed(driver) then return true end
    local lastSeatIndex = GetVehicleMaxNumberOfPassengers(vehicle)
    if not lastSeatIndex or lastSeatIndex < 0 then lastSeatIndex = 14 end
    for seat = 0, lastSeatIndex do
        local ped = GetPedInVehicleSeat(vehicle, seat)
        if ped and ped ~= 0 and IsPlayerPed(ped) then return true end
    end
    return false
end

-- ==== Dọn props/anchor nếu lỡ gắn lên xe ====
local function CleanupVehicleArtifacts(vehicle)
    local vid = vehicle
    if removeAnchorsForVehicle then
        pcall(removeAnchorsForVehicle, vehicle)
    end
    if spawnedModels and spawnedModels[vid] then
        for _, obj in ipairs(spawnedModels[vid]) do
            if DoesEntityExist(obj) then DeleteObject(obj) end
        end
        spawnedModels[vid] = nil
    end
    vehiclesWithItems[vid] = nil
    searchedVehicles[vid] = nil
    processedVehicles[vid] = true
end

-- ==== Khi state bag noSmashGrab tới -> dọn ngay (phòng race) ====
AddStateBagChangeHandler('noSmashGrab', nil, function(bagName, key, value)
    if value ~= true then return end
    local netId = tonumber(bagName:match('entity:(%d+)'))
    if not netId then return end
    local veh = NetworkGetEntityFromNetworkId(netId)
    if veh ~= 0 and DoesEntityExist(veh) then
        CleanupVehicleArtifacts(veh)
    end
end)

-- Server báo về để cleanup ngay sau khi spawn (double-safety)
RegisterNetEvent('smashgrab:client:skipAndCleanup', function(netId)
    local veh = NetworkGetEntityFromNetworkId(netId or -1)
    if veh ~= 0 and DoesEntityExist(veh) then
        CleanupVehicleArtifacts(veh)
    end
end)



function SpawnVehicleItems()
    CreateThread(function()
        while true do
            local playerCoords = GetEntityCoords(PlayerPedId())
            local vehicles = GetGamePool('CVehicle')

            for _, vehicle in pairs(vehicles) do
                ::continue_vehicle::
                local vehicleCoords = GetEntityCoords(vehicle)
                local distance = #(playerCoords - vehicleCoords)
                if distance > Config.VehicleItems.CheckDistance then goto next_vehicle end

                local vehicleId = vehicle
                if processedVehicles[vehicleId] or searchedVehicles[vehicleId] then goto next_vehicle end

                -- [A2-1] Bỏ xe bạn đang ngồi -> nếu lỡ gắn props trước đó thì dọn luôn
                if IsPedInVehicle(PlayerPedId(), vehicle, false) then
                    CleanupVehicleArtifacts(vehicle)      -- <— thêm dọn
                    goto next_vehicle
                end

                -- [A2-2] Bỏ xe có cờ noSmashGrab / mới spawn (race-window)
                local st = Entity(vehicle).state
                if st and st.noSmashGrab == true then
                    CleanupVehicleArtifacts(vehicle)      -- <— thêm dọn
                    goto next_vehicle
                end
                if st and st.spawnedAt and (GetGameTimer() - st.spawnedAt < 10000) then
                    processedVehicles[vehicleId] = true   -- cooldown 10s sau spawn
                    goto next_vehicle
                end

                -- [A2-3] Check owned bằng plate -> bỏ + dọn
                local plate = (GetVehicleNumberPlateText(vehicle) or ''):gsub('%s+', '')
                if plate ~= '' then
                    local isPlayerOwned = exports['vehicleCore']:IsPlayerOwnedVehicle(plate)
                    if isPlayerOwned then
                        CleanupVehicleArtifacts(vehicle)  -- <— thêm dọn
                        goto next_vehicle
                    end
                end

                -- [A2-4] Bỏ xe có người chơi ngồi -> bỏ + dọn
                if HasAnyPlayerInside(vehicle) then
                    CleanupVehicleArtifacts(vehicle)      -- <— thêm dọn
                    goto next_vehicle
                end

                -- [A2-5] Các điều kiện còn lại như trước
                local vehicleSpeed = GetEntitySpeed(vehicle)
                local engineRunning = GetIsVehicleEngineRunning(vehicle)
                if vehicleSpeed >= 2.0 or engineRunning then
                    processedVehicles[vehicleId] = true
                    goto next_vehicle
                end

                local spawnChance = CalculateSpawnChance(vehicle, vehicleCoords)
                if math.random(1, 100) > spawnChance then
                    processedVehicles[vehicleId] = true
                    goto next_vehicle
                end

                local selectedModel = SelectItemModel()
                if not selectedModel then
                    processedVehicles[vehicleId] = true
                    goto next_vehicle
                end

                local seats = GetAvailableSeats(vehicle)
                if #seats == 0 then
                    processedVehicles[vehicleId] = true
                    goto next_vehicle
                end

                -- [A2-6] Chốt chặn lần nữa ngay trước khi spawn (phòng race tới sát mép)
                st = Entity(vehicle).state
                if (st and st.noSmashGrab == true) or IsPedInVehicle(PlayerPedId(), vehicle, false) or HasAnyPlayerInside(vehicle) then
                    CleanupVehicleArtifacts(vehicle)
                    goto next_vehicle
                end

                local randomSeat = seats[math.random(#seats)]
                vehiclesWithItems[vehicleId] = {
                    entity = vehicle,
                    seat = randomSeat,
                    coords = vehicleCoords,
                    modelType = selectedModel,
                    modelData = Config.ItemModels[selectedModel]
                }
                processedVehicles[vehicleId] = true

                spawnedModels[vehicleId] = spawnedModels[vehicleId] or {}

                -- [A3] Hai hàm này sẽ tự “gate” thêm 1 lần nữa ở đầu hàm (xem bên dưới)
                SpawnItemModel(vehicle, selectedModel, randomSeat)
                AddVehicleTarget(vehicle, vehicleId)

                ::next_vehicle::
            end

            Wait(5000)
        end
    end)
end




function SpawnItemModel(vehicle, modelType, seat)
    local st = Entity(vehicle).state
    if st and st.noSmashGrab == true then return end
    if not DoesEntityExist(vehicle) then 
        return 
    end
    
    local vehicleId = vehicle
    local modelData = Config.ItemModels[modelType]
    if not modelData then 
        return 
    end
    
    if not spawnedModels[vehicleId] then
        spawnedModels[vehicleId] = {}
    end
    
    local boneIndex = GetSeatBoneIndex(seat)
    local bone = GetEntityBoneIndexByName(vehicle, boneIndex)
    
    if bone == -1 then
        local alternativeBones = {
            "seat_dside_f", "seat_pside_f", "seat_dside_r", "seat_pside_r",
            "chassis", "chassis_dummy", "engine", "boot"
        }
        
        for _, altBone in pairs(alternativeBones) do
            bone = GetEntityBoneIndexByName(vehicle, altBone)
            if bone ~= -1 then
                break
            end
        end
        
        if bone == -1 then
            bone = 0
        end
    end
    
    local modelHash = GetHashKey(modelData.model)
    RequestModel(modelHash)
    
    CreateThread(function()
        local timeout = 0
        while not HasModelLoaded(modelHash) and timeout < 30 do
            Wait(100)
            timeout = timeout + 1
        end

        if not HasModelLoaded(modelHash) then
            table.insert(spawnedModels[vehicleId], "placeholder_" .. modelType)
            SetModelAsNoLongerNeeded(modelHash)
            return
        end

        if not DoesEntityExist(vehicle) then
            SetModelAsNoLongerNeeded(modelHash)
            return
        end

        local spawnCoords
        if bone ~= 0 then
            spawnCoords = GetWorldPositionOfEntityBone(vehicle, bone)
        else
            spawnCoords = GetEntityCoords(vehicle)
            spawnCoords = vector3(spawnCoords.x, spawnCoords.y, spawnCoords.z + 0.3)
        end

        local prop = CreateObject(modelHash, spawnCoords.x, spawnCoords.y, spawnCoords.z, false, false, false)

        if DoesEntityExist(prop) then
            SetEntityAsMissionEntity(prop, true, true)
            SetEntityCollision(prop, false, false)
            FreezeEntityPosition(prop, true)
            SetEntityInvincible(prop, true)
            SetEntityCanBeDamaged(prop, false)

            if bone ~= 0 then
                -- Gắn theo bone cửa
                AttachEntityToEntity(prop, vehicle, bone, 0.0, 0.0, 0.1, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
            else
                -- Gắn theo offset cố định (không có bone)
                local seatOffsets = {
                    [-1] = {x = -0.4, y =  0.2, z = 0.3},
                    [0]  = {x =  0.4, y =  0.2, z = 0.3},
                    [1]  = {x = -0.4, y = -0.7, z = 0.3},
                    [2]  = {x =  0.4, y = -0.7, z = 0.3}
                }
                local offset = seatOffsets[seat] or seatOffsets[-1]
                AttachEntityToEntity(prop, vehicle, 0, offset.x, offset.y, offset.z, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
            end

            -- Cho engine update transform của entity ngay frame sau
            Wait(0)

            -- === LƯU HANDLE PROP + WORLD-POS THỰC TẾ ===
            vehiclesWithItems[vehicleId] = vehiclesWithItems[vehicleId] or {}
            vehiclesWithItems[vehicleId].itemEntity = prop

            local pw = GetEntityCoords(prop)
            vehiclesWithItems[vehicleId].itemWorld = vector3(pw.x, pw.y, pw.z)

            -- Lưu để cleanup về sau
            table.insert(spawnedModels[vehicleId], prop)
        else
            table.insert(spawnedModels[vehicleId], "placeholder_" .. modelType)
        end

        SetModelAsNoLongerNeeded(modelHash)
    end)
end

function GetSeatOffsetsForVehicleClass(vehicleClass, seat)
    local classOffsets = {
        [6] = {
            [-1] = {x = -0.45, y = 0.15, z = 0.25},
        [0] = {x = 0.45, y = 0.15, z = 0.25},
        [1] = {x = -0.45, y = -0.6, z = 0.25},
        [2] = {x = 0.45, y = -0.6, z = 0.25}
        },
        [2] = {
            [-1] = {x = -0.5, y = 0.3, z = 0.4},
            [0] = {x = 0.5, y = 0.3, z = 0.4},
        [1] = {x = -0.5, y = -0.9, z = 0.4},
        [2] = {x = 0.5, y = -0.9, z = 0.4}
        },
        -- Sedans (class 1)
        [1] = {
            [-1] = {x = -0.45, y = 0.2, z = 0.3},  -- Driver
            [0] = {x = 0.45, y = 0.2, z = 0.3},    -- Passenger
            [1] = {x = -0.45, y = -0.8, z = 0.3},  -- Rear left
            [2] = {x = 0.45, y = -0.8, z = 0.3}    -- Rear right
        },
        -- Vans (class 12)
        [12] = {
            [-1] = {x = -0.5, y = 0.8, z = 0.4},   -- Driver (cab forward)
            [0] = {x = 0.5, y = 0.8, z = 0.4},     -- Passenger
            [1] = {x = -0.5, y = -0.5, z = 0.4},   -- Rear left
            [2] = {x = 0.5, y = -0.5, z = 0.4}     -- Rear right
        }
    }
    
    -- Default offsets for unknown vehicle classes
    local defaultOffsets = {
        [-1] = {x = -0.45, y = 0.2, z = 0.3},  -- Driver
        [0] = {x = 0.45, y = 0.2, z = 0.3},    -- Passenger
        [1] = {x = -0.45, y = -0.7, z = 0.3},  -- Rear left
        [2] = {x = 0.45, y = -0.7, z = 0.3}    -- Rear right
    }
    
    local offsets = classOffsets[vehicleClass] or defaultOffsets
    return offsets[seat] or offsets[-1] -- Default to driver if seat not found
end

function CreateStaticProp(modelName, x, y, z, heading, vehicleId, modelType)
    local modelHash = GetHashKey(modelName)
    RequestModel(modelHash)
    
    CreateThread(function()
        local timeout = 0
        while not HasModelLoaded(modelHash) and timeout < 30 do
            Wait(100)
            timeout = timeout + 1
        end
        
        if not HasModelLoaded(modelHash) then
            print("^1[SmashGrab Error]^0 Failed to load model: " .. modelName)
            table.insert(spawnedModels[vehicleId], "placeholder_" .. modelType)
            SetModelAsNoLongerNeeded(modelHash)
            return
        end
        
        local prop = CreateObject(modelHash, x, y, z, false, false, false)
        
        if DoesEntityExist(prop) then
            
            SetEntityAsMissionEntity(prop, true, true)
            SetEntityCollision(prop, false, false)
            FreezeEntityPosition(prop, true)
            SetEntityInvincible(prop, true)
            SetEntityCanBeDamaged(prop, false)
            SetEntityHeading(prop, heading + math.random(-15, 15))
            
            table.insert(spawnedModels[vehicleId], prop)
        else
            print("^1[SmashGrab Error]^0 Failed to create prop object")
            table.insert(spawnedModels[vehicleId], "placeholder_" .. modelType)
        end
        
        SetModelAsNoLongerNeeded(modelHash)
    end)
end

function GetSeatBoneIndex(seat)
    if seat == -1 then -- Driver seat
        return "seat_dside_f"
    elseif seat == 0 then -- Passenger seat
        return "seat_pside_f"
    elseif seat == 1 then -- Rear left
        return "seat_dside_r"
    elseif seat == 2 then -- Rear right
        return "seat_pside_r"
    else
        return "seat_dside_f" -- Default to driver
    end
end

local function AddAnchorAtProp(vehicle, vehicleId, itemEnt, seat, label, onPress)
    if not itemEnt or not DoesEntityExist(itemEnt) then return nil end

    -- props nằm bên nào của xe?
    local pLocal = GetOffsetFromEntityGivenWorldCoords(vehicle, GetEntityCoords(itemEnt))
    local sideSign = (pLocal.x >= 0.0) and 1.0 or -1.0

    -- đẩy E ra ngoài cửa + nhích lên vùng kính (theo trục của **xe**)
    local rightV   = GetEntityRightVector(vehicle)
    local upV      = GetEntityUpVector(vehicle)
    local marginOut= 0.22      -- 22cm ra ngoài
    local lift     = 0.18      -- 18cm lên trên
    local offsetWorld = rightV * (sideSign * marginOut) + upV * lift

    -- đổi offset sang local của **props** để E bám chặt theo props
    local offsetLocalOnProp = worldToLocalOffset(itemEnt, offsetWorld)

    local anchorId = exports.tom_interaction:AddEAnchor({
        entity = itemEnt,                       -- bám vào props!
        offset = offsetLocalOnProp,
        label  = label or "Smash & Grab",
        prompt = "[E] " .. (label or "Smash & Grab"),
        radius = 1.2,
        maxVisibleDist = 4.0,
        requireLos = false,
        ignoreEnt = vehicle,                    -- LOS bỏ qua chính chiếc xe
        callback = onPress
    })
    return anchorId
end


-- Đặt E bám đúng mặt cửa ứng với seat có item (ưu tiên bone cánh cửa)
-- E sẽ dính props nếu có; nếu không thì bám cửa, luôn thấy từ ngoài xe
function AddVehicleTarget(vehicle, vehicleId)
    local st = Entity(vehicle).state
    if st and st.noSmashGrab == true then return end
    local vd = vehiclesWithItems[vehicleId]
    if not vd or not DoesEntityExist(vehicle) then return end

    local seat = vd.seat
    local targetOptions = GetTargetOptionsForSeat(seat, vehicle, vehicleId)
    local label = targetOptions.label or "Smash & Grab"

    -- =========================================
    -- 1) ƯU TIÊN: bám thẳng vào props (itemEntity)
    -- =========================================
    if vd.itemEntity and DoesEntityExist(vd.itemEntity) then
        -- props nằm bên nào của xe?
        local pPos = GetEntityCoords(vd.itemEntity)
        local pLocal = GetOffsetFromEntityGivenWorldCoords(vehicle, pPos.x, pPos.y, pPos.z)
        local sideSign = (pLocal.x >= 0.0) and 1.0 or -1.0 -- +1 phải, -1 trái

        -- đẩy E ra ngoài cửa + nhích lên dải kính (tính theo TRỤC CỦA XE)
        local rightV = GetEntityRightVector(vehicle)    -- hướng ra hông
        local upV    = GetEntityUpVector(vehicle)       -- hướng lên
        local marginOut = 0.22                          -- ~22cm ra ngoài thân
        local lift      = 0.18                          -- ~18cm lên trên

        local offX = rightV.x * (sideSign * marginOut) + upV.x * lift
        local offY = rightV.y * (sideSign * marginOut) + upV.y * lift
        local offZ = rightV.z * (sideSign * marginOut) + upV.z * lift

        -- vị trí thế giới mong muốn của E
        local anchorWorld = vector3(pPos.x + offX, pPos.y + offY, pPos.z + offZ)
        -- đổi sang offset LOCAL của props để anchor bám chặt props
        local offsetLocalOnProp = GetOffsetFromEntityGivenWorldCoords(vd.itemEntity, anchorWorld.x, anchorWorld.y, anchorWorld.z)

        local anchorId = exports.tom_interaction:AddEAnchor({
            entity = vd.itemEntity,                 -- bám vào props!
            offset = offsetLocalOnProp,             -- offset theo local của props
            label  = label,
            prompt = "[E] " .. label,
            radius = 1.2,
            maxVisibleDist = 2.0,
            requireLos = false,
            ignoreEnt = vehicle,                    -- LOS bỏ qua chính chiếc xe
            canInteract = function()
                return vehiclesWithItems[vehicleId]
                    and DoesEntityExist(vehicle)
                    and DoesEntityExist(vd.itemEntity)
            end,
            callback = function()
                SmashAndGrab(vehicle, vehicleId)
            end
        })

        if anchorId then
            spawnedModels[vehicleId] = spawnedModels[vehicleId] or {}
            table.insert(spawnedModels[vehicleId], { type = "anchor", id = anchorId })
            return
        end
        -- nếu tạo anchor thất bại thì rơi xuống fallback bám cửa
    end

    -- =========================================
    -- 2) FALLBACK: bám mặt phẳng cửa của xe
    -- =========================================

    -- 2.1 Lấy world-pos gốc: entity -> itemWorld -> bone ghế -> tâm xe
    local baseWorld
    if vd.itemWorld then
        baseWorld = vd.itemWorld
    else
        local seatBone = (seat == -1 and "seat_dside_f")
                      or (seat ==  0 and "seat_pside_f")
                      or (seat ==  1 and "seat_dside_r")
                      or "seat_pside_r"
        local bi = GetEntityBoneIndexByName(vehicle, seatBone)
        if bi ~= -1 then
            baseWorld = GetWorldPositionOfEntityBone(vehicle, bi)
        else
            baseWorld = GetEntityCoords(vehicle)
        end
    end

    -- 2.2 Quy đổi về local-space để biết bên trái/phải
    local localOffset = GetOffsetFromEntityGivenWorldCoords(vehicle, baseWorld.x, baseWorld.y, baseWorld.z)

    -- 2.3 Xác định mặt phẳng hông và đẩy ra ngoài một ít (gần kính)
    local minDim, maxDim = GetModelDimensions(GetEntityModel(vehicle))
    local halfWidth  = (maxDim.x - minDim.x) * 0.5
    local sideSign   = (localOffset.x >= 0.0) and 1.0 or -1.0
    local marginOut  = 0.085                          -- ~8.5cm, sát mặt kính hơn
    local xPlane     = sideSign * (halfWidth + marginOut)

    -- 2.4 Lấy Y/Z theo bone KÍNH thay vì bone cửa
    local function windowBoneForSeat(seat)
        if seat == -1 then return "window_lf" end     -- lái
        if seat ==  0 then return "window_rf" end     -- phụ
        if seat ==  1 then return "window_lr" end     -- sau trái
        return "window_rr"                            -- sau phải
    end

    local yDoor, zDoor
    do
        local wbName = windowBoneForSeat(seat)
        local wi = GetEntityBoneIndexByName(vehicle, wbName)
        if wi ~= -1 then
            local wb = GetWorldPositionOfEntityBone(vehicle, wi)
            local wl = GetOffsetFromEntityGivenWorldCoords(vehicle, wb.x, wb.y, wb.z)
            yDoor = wl.y
            zDoor = wl.z - 0.02                        -- hạ 2cm để đúng giữa kính
        else
            -- Fallback cũ khi xe không có window_* bone
            local doorBone = (seat == -1 and "door_dside_f")
                        or (seat ==  0 and "door_pside_f")
                        or (seat ==  1 and "door_dside_r")
                        or "door_pside_r"
            local di = GetEntityBoneIndexByName(vehicle, doorBone)
            if di ~= -1 then
                local wb = GetWorldPositionOfEntityBone(vehicle, di)
                local dl = GetOffsetFromEntityGivenWorldCoords(vehicle, wb.x, wb.y, wb.z)
                yDoor = dl.y
                zDoor = dl.z + 0.10                     -- thấp hơn kính một chút
            else
                local cls = GetVehicleClass(vehicle)
                local sOff = GetSeatOffsetsForVehicleClass(cls, seat) or { y = localOffset.y, z = localOffset.z }
                yDoor = sOff.y
                zDoor = sOff.z + 0.10
            end
        end
    end

    -- 2.5 Anchor bám entity = vehicle + offset local
    local anchorId = exports.tom_interaction:AddEAnchor({
        entity = vehicle,
        offset = vector3(xPlane, yDoor, zDoor),
        label  = label,
        prompt = "[E] " .. label,
        radius = 1.2,
        maxVisibleDist = 2.0,          -- dễ thấy hơn
        requireLos = false,
        ignoreEnt = vehicle,
        canInteract = function()
            return vehiclesWithItems[vehicleId]
                and vehiclesWithItems[vehicleId] ~= false
                and DoesEntityExist(vehicle)
        end,
        callback = function()
            SmashAndGrab(vehicle, vehicleId)
        end
    })

    if anchorId then
        spawnedModels[vehicleId] = spawnedModels[vehicleId] or {}
        table.insert(spawnedModels[vehicleId], { type = "anchor", id = anchorId })
    end
end



function GetDoorTargetPositions(vehicle, seat)
    local positions = {}
    local vehicleCoords = GetEntityCoords(vehicle)
    local vehicleHeading = GetEntityHeading(vehicle)
    
    local rad = math.rad(vehicleHeading)
    local cos = math.cos(rad)
    local sin = math.sin(rad)
    
    if seat == -1 then -- Driver seat
        local offsetX = -1.2 * cos - 0.5 * sin
        local offsetY = -1.2 * sin + 0.5 * cos
        table.insert(positions, {
            coords = vector3(vehicleCoords.x + offsetX, vehicleCoords.y + offsetY, vehicleCoords.z),
            name = "driver_door"
        })
    elseif seat == 0 then -- Passenger seat
        local offsetX = 1.2 * cos - 0.5 * sin
        local offsetY = 1.2 * sin + 0.5 * cos
        table.insert(positions, {
            coords = vector3(vehicleCoords.x + offsetX, vehicleCoords.y + offsetY, vehicleCoords.z),
            name = "passenger_door"
        })
    elseif seat == 1 then -- Rear left
        local offsetX = -1.2 * cos + 1.0 * sin
        local offsetY = -1.2 * sin - 1.0 * cos
        table.insert(positions, {
            coords = vector3(vehicleCoords.x + offsetX, vehicleCoords.y + offsetY, vehicleCoords.z),
            name = "rear_left_door"
        })
    elseif seat == 2 then -- Rear right
        local offsetX = 1.2 * cos + 1.0 * sin
        local offsetY = 1.2 * sin - 1.0 * cos
        table.insert(positions, {
            coords = vector3(vehicleCoords.x + offsetX, vehicleCoords.y + offsetY, vehicleCoords.z),
            name = "rear_right_door"
        })
    end
    
    return positions
end

function GetTargetOptionsForSeat(seat, vehicle, vehicleId)
    local seatName = Config.VehicleSeats[seat] or "Unknown Seat"
    local label = "Smash " .. seatName .. " Window"
    
    return {
        label = label,
        seat = seat
    }
end

function FallbackNotify(message, type)
    local notified = false
    
    if GetResourceState('ox_lib') == 'started' then
        exports.ox_lib:notify({
            title = 'Smash & Grab',
            description = message,
            type = type or 'info',
            duration = 5000
        })
        notified = true
    end
    
    if not notified and Bridge and Bridge.Client and Bridge.Client.Notify then
        Bridge.Client.Notify(message, type)
        notified = true
    end
    
    if not notified then
        print("^3[SmashGrab]^0 " .. message)
    end
end

local function getStreetLabelAt(vec3)
    local s1, s2 = GetStreetNameAtCoord(vec3.x + 0.0, vec3.y + 0.0, vec3.z + 0.0)
    local main   = (s1 and s1 ~= 0) and GetStreetNameFromHashKey(s1) or nil
    local cross  = (s2 and s2 ~= 0) and GetStreetNameFromHashKey(s2) or nil
    if main and main ~= "" then
        if cross and cross ~= "" then
            return (main .. " & " .. cross)
        end
        return main
    end
    local zoneHash = GetNameOfZone(vec3.x + 0.0, vec3.y + 0.0, vec3.z + 0.0)
    local zone = GetLabelText(zoneHash)
    if zone and zone ~= "" and zone ~= "NULL" then
        return zone
    end
    return nil
end


-- Tạo blip vùng tròn đỏ tạm thời
RegisterNetEvent('smashgrab:client:tempZoneBlip', function(coords, radius, duration)
    if not coords or not coords.x then return end
    radius   = tonumber(radius)   or 60.0
    duration = tonumber(duration) or 10000

    print(("[DBG][Client] zone blip creating at (%.2f, %.2f, %.2f) r=%.1f t=%d")
        :format(coords.x, coords.y, coords.z, radius, duration))

    local center = vector3(coords.x + 0.0, coords.y + 0.0, coords.z + 0.0)

    -- Vùng tròn (circle)
    local zoneBlip = AddBlipForRadius(center.x, center.y, center.z, radius)
    SetBlipColour(zoneBlip, 1)      -- đỏ
    SetBlipAlpha(zoneBlip, 160)     -- 0..255
    SetBlipAsShortRange(zoneBlip, true)

    -- Chấm giữa (icon cảnh báo) cho dễ thấy
    local pointBlip = AddBlipForCoord(center.x, center.y, center.z)
    SetBlipSprite(pointBlip, 161)
    SetBlipScale(pointBlip, 1.0)
    SetBlipColour(pointBlip, 1)
    SetBlipAsShortRange(pointBlip, true)
    PulseBlip(pointBlip)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("<font face='Roboto'>Khu vực nghi vấn</font>")
    EndTextCommandSetBlipName(pointBlip)

    print("[DBG][Client] zone blip created")

    CreateThread(function()
        Wait(duration)
        if DoesBlipExist(zoneBlip)  then RemoveBlip(zoneBlip)  end
        if DoesBlipExist(pointBlip) then RemoveBlip(pointBlip) end
        print("[DBG][Client] zone blip removed")
    end)
end)



function SmashAndGrab(vehicle, vehicleId)
    local playerPed   = PlayerPedId()
    local vehicleData = vehiclesWithItems[vehicleId]

    if not vehicleData or vehicleData == false then
        FallbackNotify(Config.Notifications.Nothing, 'error')
        return
    end
    if searchedVehicles[vehicleId] then
        FallbackNotify(Config.Notifications.AlreadySearched, 'error')
        return
    end

    local playerCoords  = GetEntityCoords(playerPed)
    local vehicleCoords = GetEntityCoords(vehicle)
    if #(playerCoords - vehicleCoords) > Config.Target.Distance then
        FallbackNotify(Config.Notifications.TooFar, 'error')
        return
    end

    -- Xác định kính đập
    local seat = vehicleData.seat
    local windowIndex = (seat == -1 and 0) or (seat == 0 and 1) or (seat == 1 and 2) or 3
    SmashVehicleWindow(vehicle, windowIndex)

    -- Cấu hình progress
    local progressData = {
        duration    = Config.ProgressBar.Duration,
        label       = Config.ProgressBar.Label,
        useWhileDead= Config.ProgressBar.useWhileDead,
        canCancel   = Config.ProgressBar.canCancel,
        disable     = Config.ProgressBar.disable,
        anim        = Config.ProgressBar.anim
    }

    -- Anim
    if progressData.anim and progressData.anim.dict and progressData.anim.clip then
        RequestAnimDict(progressData.anim.dict)
        while not HasAnimDictLoaded(progressData.anim.dict) do Wait(10) end
        TaskPlayAnim(playerPed, progressData.anim.dict, progressData.anim.clip,
            8.0, -8.0, -1, 1, 0, false, false, false)
    end

    -- Hàm kết thúc + gửi server
    local function finalizeAndSend()
        ClearPedTasks(playerPed)

        local newPlayerCoords  = GetEntityCoords(playerPed)
        local newVehicleCoords = GetEntityCoords(vehicle)
        if #(newPlayerCoords - newVehicleCoords) > Config.Target.Distance then
            FallbackNotify(Config.Notifications.TooFar, 'error')
            return
        end

        searchedVehicles[vehicleId]  = true
        vehiclesWithItems[vehicleId] = false
        RemoveVehicleTarget(vehicle, vehicleId)
        RemoveSpawnedModels(vehicleId)
        if CleanupVehicleProtection then
            CleanupVehicleProtection(vehicleId)
        end

        local vc     = GetEntityCoords(vehicle)
        local street = getStreetLabelAt(vc)
        print(("[DBG][Client] street=%s @ (%.2f, %.2f, %.2f)")
            :format(street or "nil", vc.x, vc.y, vc.z))

        TriggerServerEvent('smashgrab:server:reward',
            vehicleId,
            { x = vc.x, y = vc.y, z = vc.z },   -- gửi table
            vehicleData.modelType,
            street                               -- tham số 4: streetName
        )
    end

    -- 3 nhánh xử lý progress
    if GetResourceState('ox_lib') == 'started' then
        local ok = exports.vProgressbar:progressBar({
            duration     = progressData.duration,
            label        = progressData.label,
            useWhileDead = progressData.useWhileDead or false,
            canCancel    = progressData.canCancel or true,
            disable      = progressData.disable or {},
            anim         = progressData.anim,
        })
        if ok then finalizeAndSend()
        else
            ClearPedTasks(playerPed)
            FallbackNotify(Config.Notifications.Cancelled, 'error')
        end

    elseif Bridge and Bridge.Client and Bridge.Client.ProgressBar then
        Bridge.Client.ProgressBar(progressData, function(success)
            if success then finalizeAndSend()
            else
                ClearPedTasks(playerPed)
                FallbackNotify(Config.Notifications.Cancelled, 'error')
            end
        end)

    else
        Wait(progressData.duration)
        finalizeAndSend()
    end
end

function RemoveSpawnedModels(vehicleId)
    local list = spawnedModels[vehicleId]
    if not list then return end

    for i = #list, 1, -1 do
        local entry = list[i]
        local t = type(entry)

        if t == "table" then
            if entry.type == "anchor" and entry.id then
                if RemoveEAnchor then
                    RemoveEAnchor(entry.id)
                elseif exports.tom_interaction and exports.tom_interaction.RemoveEAnchor then
                    exports.tom_interaction:RemoveEAnchor(entry.id)
                end
            elseif entry.type == "zone" then
                if GetResourceState('ox_target') == 'started' then
                    pcall(function()
                        if entry.id then
                            exports.ox_target:removeZone(entry.id)
                        elseif entry.name then
                            exports.ox_target:removeZone(entry.name)
                        end
                    end)
                end
            end
            if entry.entity and DoesEntityExist(entry.entity) then
                DeleteEntity(entry.entity)
            end

        elseif t == "number" then
            if DoesEntityExist(entry) then
                DeleteEntity(entry)
            else
                if GetResourceState('ox_target') == 'started' then
                    pcall(function() exports.ox_target:removeZone(entry) end)
                end
            end
        elseif t == "string" then
            if GetResourceState('ox_target') == 'started' then
                pcall(function() exports.ox_target:removeZone(entry) end)
            end
        end

        table.remove(list, i)
    end

    spawnedModels[vehicleId] = nil
end


-- Thay toàn bộ hàm RemoveVehicleTarget bằng bản robust này
function RemoveVehicleTarget(vehicle, vehicleId)
    local list = spawnedModels[vehicleId]
    if not list then return end

    for i = #list, 1, -1 do
        local entry = list[i]
        local t = type(entry)

        if t == "table" then
            -- 1) Anchor của tom_interaction
            if entry.type == "anchor" and entry.id then
                if RemoveEAnchor then
                    RemoveEAnchor(entry.id)
                elseif exports.tom_interaction and exports.tom_interaction.RemoveEAnchor then
                    exports.tom_interaction:RemoveEAnchor(entry.id)
                end
            end

            -- 2) Zone (nếu còn sót từ ox_target)
            if entry.type == "zone" then
                if GetResourceState('ox_target') == 'started' then
                    local ok, err = pcall(function()
                        if entry.id then
                            exports.ox_target:removeZone(entry.id)
                        elseif entry.name then
                            exports.ox_target:removeZone(entry.name)
                        end
                    end)
                    -- (bỏ qua err nếu có, tránh spam warning)
                end
            end

            -- 3) Entity lưu dạng table
            if entry.entity and DoesEntityExist(entry.entity) then
                DeleteEntity(entry.entity)
            end

        elseif t == "number" then
            -- Có thể là entity handle HOẶC zoneId (ox_target)
            if DoesEntityExist(entry) then
                DeleteEntity(entry)                          -- entity handle
            else
                if GetResourceState('ox_target') == 'started' then
                    pcall(function() exports.ox_target:removeZone(entry) end) -- zoneId
                end
            end

        elseif t == "string" then
            -- Có thể là zone name (ox_target)
            if GetResourceState('ox_target') == 'started' then
                pcall(function() exports.ox_target:removeZone(entry) end)
            end
        end

        table.remove(list, i)
    end

    spawnedModels[vehicleId] = nil
end



RegisterNetEvent('smashgrab:client:notify', function(message, type)
    FallbackNotify(message, type)
end)

RegisterNetEvent('smashgrab:client:policeAlert', function(coords, message)
    FallbackNotify('🚨 ' .. (message or 'Vehicle break-in reported'), 'error')
    
    if coords then
        local blip = AddBlipForCoord(coords.x, coords.y, coords.z)
        SetBlipSprite(blip, 161)
        SetBlipScale(blip, 1.0)
        SetBlipColour(blip, 1)
        SetBlipAsShortRange(blip, false)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentString('Vehicle Break-in')
        EndTextCommandSetBlipName(blip)
        
        SetTimeout(300000, function()
            RemoveBlip(blip)
        end)
    end
end)

function CleanupVehicleProtection(vehicleId)
    if protectedVehicles[vehicleId] then
        local vehicles = GetGamePool('CVehicle')
        for _, vehicle in pairs(vehicles) do
            if vehicle == vehicleId and DoesEntityExist(vehicle) then
                SetEntityAsMissionEntity(vehicle, false, true)
                SetEntityAsNoLongerNeeded(vehicle)
                break
            end
        end
        protectedVehicles[vehicleId] = nil
    end
end

function VehicleCleanupSystem()
    CreateThread(function()
        while true do
            Wait(30000)
            
            local playerCoords = GetEntityCoords(PlayerPedId())
            local vehiclesToCleanup = {}
            
            for vehicleId, _ in pairs(protectedVehicles) do
                local vehicle = vehicleId
                if DoesEntityExist(vehicle) then
                    local vehicleCoords = GetEntityCoords(vehicle)
                    local distance = #(playerCoords - vehicleCoords)
                    
                    local playersNearby = false
                    local players = GetActivePlayers()
                    
                    for _, player in pairs(players) do
                        local playerPed = GetPlayerPed(player)
                        if playerPed and DoesEntityExist(playerPed) then
                            local otherPlayerCoords = GetEntityCoords(playerPed)
                            if #(vehicleCoords - otherPlayerCoords) <= Config.VehicleItems.CleanupDistance then
                                playersNearby = true
                                break
                            end
                        end
                    end
                    
                    if not playersNearby then
                        table.insert(vehiclesToCleanup, vehicleId)
                    end
                else
                    table.insert(vehiclesToCleanup, vehicleId)
                end
            end
            
            for _, vehicleId in pairs(vehiclesToCleanup) do
                if DoesEntityExist(vehicleId) then
                    SetEntityAsNoLongerNeeded(vehicleId)
                end
                CleanupVehicleProtection(vehicleId)
            end
        end
    end)
end

RegisterCommand('testzone', function()
    local p = GetEntityCoords(PlayerPedId())
    TriggerEvent('smashgrab:client:tempZoneBlip', {x=p.x,y=p.y,z=p.z}, 60.0, 10000)
end, false)


AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        for vehicleId, _ in pairs(spawnedModels) do
            RemoveSpawnedModels(vehicleId)
        end
        
        for vehicleId, _ in pairs(protectedVehicles) do
            if DoesEntityExist(vehicleId) then
                SetEntityAsNoLongerNeeded(vehicleId)
            end
            CleanupVehicleProtection(vehicleId)
        end
        
        local vehicles = GetGamePool('CVehicle')
        for _, vehicle in pairs(vehicles) do
            SetEntityAsNoLongerNeeded(vehicle)
            RemoveVehicleTarget(vehicle, vehicle)
        end
    end
end)

