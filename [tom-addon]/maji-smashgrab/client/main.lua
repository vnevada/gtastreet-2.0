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
    
    Wait(2000)
    SpawnVehicleItems()
    VehicleCleanupSystem()
end)

local function dot(a, b) return a.x*b.x + a.y*b.y + a.z*b.z end

local function worldToLocalOffset(e, worldVec)
    local rx, fy, uz = GetEntityMatrix(e)   -- right, forward, up
    return vector3(dot(worldVec, rx), dot(worldVec, fy), dot(worldVec, uz))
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
            table.insert(spawnedModels[vehicleId], { type = "prop", entity = prop })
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
            
            table.insert(spawnedModels[vehicleId], { type = "prop", entity = prop })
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

    -- 1) Thêm option E vào chính prop (itemEnt)
    local option = {
        name       = ('smashgrab:%s:prop'):format(vehicleId),
        icon       = 'fa-solid fa-hammer',          -- icon tuỳ ý
        label      = label or "Smash & Grab",
        distance   = 2.0,                           -- tầm tương tác
        canInteract = function()
            return vehiclesWithItems[vehicleId]
                and DoesEntityExist(vehicle)
                and DoesEntityExist(itemEnt)
        end,
        onSelect = function()
            if type(onPress) == 'function' then
                onPress()
            else
                SmashAndGrab(vehicle, vehicleId)
            end
        end
    }

    exports.ox_target:addLocalEntity(itemEnt, { option })

    -- 2) GẮN DOT cho prop để dễ thấy (nếu export có)
    if exports.ox_target and exports.ox_target.AddIndicatorDot then
        local id  = ('ent:%d'):format(itemEnt)
        local pos = GetEntityCoords(itemEnt)
        -- distance: bán kính hiện label dot, zOffset: nâng dot ngang ngực
        exports.ox_target:AddIndicatorDot(id, pos, { distance = 4.0, zOffset = 0.55 })
    end

    -- 3) Lưu để cleanup về sau (đổi 'id' -> 'entity' vì ox_target remove theo entity)
    spawnedModels[vehicleId] = spawnedModels[vehicleId] or {}
    table.insert(spawnedModels[vehicleId], { type = "anchor", entity = itemEnt })

    -- Với ox_target không trả về id; trả về entity để bạn tiện xử lý nếu cần
    return itemEnt
end


-- =========================
-- AddVehicleTarget (dùng ox_target + gắn dot)
-- =========================
function AddVehicleTarget(vehicle, vehicleId)
    local st = Entity(vehicle).state
    if st and st.noSmashGrab == true then return end
    local vd = vehiclesWithItems[vehicleId]
    if not vd or not DoesEntityExist(vehicle) then return end

    local seat = vd.seat
    local targetOptions = GetTargetOptionsForSeat(seat, vehicle, vehicleId)
    local label = targetOptions.label or "Smash & Grab"

    spawnedModels[vehicleId] = spawnedModels[vehicleId] or {}

    -- =========================================
    -- 1) ƯU TIÊN: bám thẳng vào props (itemEntity)
    -- =========================================
    if vd.itemEntity and DoesEntityExist(vd.itemEntity) then
        exports.ox_target:addLocalEntity(vd.itemEntity, {{
            name       = ('smashgrab:%s:prop'):format(vehicleId),
            icon       = 'fa-solid fa-hammer',
            label      = label,
            distance   = 2.0,
            canInteract = function()
                return vehiclesWithItems[vehicleId]
                    and DoesEntityExist(vehicle)
                    and DoesEntityExist(vd.itemEntity)
            end,
            onSelect = function()
                SmashAndGrab(vehicle, vehicleId)
            end
        }})

        -- DOT cho prop
        if exports.ox_target and exports.ox_target.AddIndicatorDot then
            local id  = ('ent:%d'):format(vd.itemEntity)
            local pos = GetEntityCoords(vd.itemEntity)
            exports.ox_target:AddIndicatorDot(id, pos, { distance = 4.0, zOffset = 0.55 })
        end

        -- lưu để cleanup (theo entity)
        table.insert(spawnedModels[vehicleId], { type = "anchor", entity = vd.itemEntity })
        return
    end

    -- =========================================
    -- 2) FALLBACK: bám vào vehicle (cửa/kính)
    -- =========================================
    exports.ox_target:addLocalEntity(vehicle, {{
        name       = ('smashgrab:%s:door'):format(vehicleId),
        icon       = 'fa-solid fa-hammer',
        label      = label,
        distance   = 2.0,
        canInteract = function()
            return vehiclesWithItems[vehicleId]
                and vehiclesWithItems[vehicleId] ~= false
                and DoesEntityExist(vehicle)
        end,
        onSelect = function()
            SmashAndGrab(vehicle, vehicleId)
        end
    }})

    -- DOT cho vehicle (đặt cao hơn chút để không chìm)
    if exports.ox_target and exports.ox_target.AddIndicatorDot then
        local id  = ('ent:%d'):format(vehicle)
        local pos = GetEntityCoords(vehicle)
        exports.ox_target:AddIndicatorDot(id, pos + vector3(0.0, 0.0, 0.45), { distance = 4.0, zOffset = 0.15 })
    end

    -- lưu để cleanup (theo entity)
    table.insert(spawnedModels[vehicleId], { type = "anchor", entity = vehicle })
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
    local seatName = Config.VehicleSeats[seat] or "Ghế không xác định"
    local label = "Đập kính " .. seatName
    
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

-- Thay toàn bộ hàm RemoveVehicleTarget bằng bản ox_target
function RemoveVehicleTarget(vehicle, vehicleId)
    local list = spawnedModels[vehicleId]
    if not list then return end

    for i = #list, 1, -1 do
        local entry = list[i]
        local t = type(entry)

        if t == "table" then
            -- 1) Anchor của ox_target (lưu theo entity)
            if entry.type == "anchor" then
                if entry.entity and DoesEntityExist(entry.entity) then
                    exports.ox_target:removeLocalEntity(entry.entity)
                    if exports.ox_target and exports.ox_target.RemoveIndicatorDot then
                        exports.ox_target:RemoveIndicatorDot(('ent:%d'):format(entry.entity))
                    end
                elseif entry.id and type(entry.id) == "number" and DoesEntityExist(entry.id) then
                    -- fallback dữ liệu cũ: id là handle entity
                    exports.ox_target:removeLocalEntity(entry.id)
                    if exports.ox_target and exports.ox_target.RemoveIndicatorDot then
                        exports.ox_target:RemoveIndicatorDot(('ent:%d'):format(entry.id))
                    end
                end
            end

            -- 2) Zone (nếu có)
            if entry.type == "zone" then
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

            -- 3) Prop / entity sinh ra
            if entry.type == "prop" and entry.entity and DoesEntityExist(entry.entity) then
                if IsEntityAnObject(entry.entity) then
                    DeleteEntity(entry.entity)
                else
                    -- Dự phòng: dùng DeleteObject cho object; tuyệt đối không xoá vehicle/ped
                    DeleteObject(entry.entity)
                end
            end


        elseif t == "number" then
            -- entity handle hoặc zoneId
            if DoesEntityExist(entry) then
                -- Chỉ xoá nếu là object (prop). BỎ QUA nếu là vehicle/ped
                if IsEntityAnObject(entry) then
                    DeleteEntity(entry)
                else
                    -- không xoá vehicle/ped
                end
                -- thử gỡ dot gắn với entity handle (nếu bạn có tạo theo dạng 'ent:<handle>')
                if exports.ox_target and exports.ox_target.RemoveIndicatorDot then
                    pcall(function() exports.ox_target:RemoveIndicatorDot(('ent:%d'):format(entry)) end)
                end
            else
                -- Có thể đây là zoneId (số) -> removeZone
                pcall(function()
                    if GetResourceState('ox_target') == 'started' then
                        exports.ox_target:removeZone(entry)
                    end
                end)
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


function RemoveSpawnedModels(vehicleId)
    local list = spawnedModels[vehicleId]
    if not list then return end

    for i = #list, 1, -1 do
        local entry = list[i]
        local t = type(entry)

        if t == "table" then
            -- 1) Anchor dùng ox_target: mình lưu theo entity
            if entry.type == "anchor" then
                -- gỡ target theo entity (ưu tiên)
                if entry.entity and DoesEntityExist(entry.entity) then
                    exports.ox_target:removeLocalEntity(entry.entity)
                    -- gỡ DOT nếu có
                    if exports.ox_target and exports.ox_target.RemoveIndicatorDot then
                        local ent = entry.entity
                        -- entry.entity có thể là handle number
                        if type(ent) == "number" then
                            exports.ox_target:RemoveIndicatorDot(('ent:%d'):format(ent))
                        end
                    end
                -- fallback: nếu trước kia còn lưu 'id' theo kiểu khác
                elseif entry.id and type(entry.id) == "number" and DoesEntityExist(entry.id) then
                    exports.ox_target:removeLocalEntity(entry.id)
                    if exports.ox_target and exports.ox_target.RemoveIndicatorDot then
                        exports.ox_target:RemoveIndicatorDot(('ent:%d'):format(entry.id))
                    end
                end
            end

            -- 2) Zone (ox_target)
            if entry.type == "zone" then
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

            -- 3) Entity props sinh ra (vật thể gắn trong xe)
            if entry.entity and DoesEntityExist(entry.entity) then
                -- chỉ xoá object/prop; nếu có thể là vehicle/ped thì cân nhắc giữ lại
                if IsEntityAnObject(entry.entity) then
                    DeleteEntity(entry.entity)
                else
                    -- nếu chắc chắn entity này là prop bạn tạo thì vẫn xoá:
                    DeleteEntity(entry.entity)
                end
            end

        elseif t == "number" then
            -- Có thể là entity handle HOẶC zoneId
            if DoesEntityExist(entry) then
                -- entity prop
                DeleteEntity(entry)
                -- gỡ dot nếu trước đó có attach theo ent
                if exports.ox_target and exports.ox_target.RemoveIndicatorDot then
                    exports.ox_target:RemoveIndicatorDot(('ent:%d'):format(entry))
                end
            else
                -- có thể là zoneId
                if GetResourceState('ox_target') == 'started' then
                    pcall(function() exports.ox_target:removeZone(entry) end)
                end
            end

        elseif t == "string" then
            -- Có thể là zone name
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

