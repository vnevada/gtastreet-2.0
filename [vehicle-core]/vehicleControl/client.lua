local ox = exports.ox_inventory
local v = exports.core_function
local Client = {}
local Keys = {
	["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
	["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
	["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
	["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
	["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
	["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
	["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
	["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}
local LastLocalEngineState = {}
local LastEngineState = {}

RegisterCommand('givekeys', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end

    if GetVehiclePedIsIn(PlayerPedId(), false) ~= 0 then
        -- print(GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId(), false)))
        TriggerServerEvent('VehicleControl:server:SetPlayerKeys', playerId, GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId(), false)))
    else
        local targetId = tonumber(args[1])
    local plate = tostring(args[2])
    TriggerServerEvent('VehicleControl:server:SetPlayerKeys', targetId, plate)
    end
end)

RegisterNetEvent('VehicleControl:client:AddKey', function(keyplate)
    TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), keyplate)
end)


local function ClientAddKey(keyplate)
    TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), keyplate)
end
exports('ClientAddKey', ClientAddKey)


RegisterNetEvent('VehicleControl:client:RemoveKey', function(keyplate)
    local playerId = GetPlayerServerId(PlayerId())
    local inv = exports.ox_inventory:GetPlayerItems()
    for i, v in pairs(inv) do
        if v.metadata.plate == keyplate then
            TriggerServerEvent('VehicleControl:server:RemovePlayerKeys', playerId, v.slot)
        end
    end
end)

function CheckPlayerHasKeys(vehicleId)
    local results = false
    local plate = GetVehicleNumberPlateText(vehicleId)
    if Entity(vehicleId).state.RealPlate then
        plate = Entity(vehicleId).state.RealPlate
    end
    local inventory = exports.ox_inventory:GetPlayerItems()
    for i, data in pairs(inventory) do
        if data.metadata.plate ~= nil then
            if plate then
                -- print('Biển số xe:', plate, ' - Chìa khóa hiện có mang biển số:', tostring(data.metadata.plate))
                if string.match(plate, tostring(data.metadata.plate)) then
                    results = true
                end
            end
        end
    end
    return results
end

function GetVehicleName(entity)
    vehicleName = GetDisplayNameFromVehicleModel(GetEntityModel(entity)):lower()
    return vehicleName:lower():gsub("^%l", string.upper)
end

function GetClosestVehicleToPlayer()
	local playerPed = PlayerPedId()
	local playerPos = GetEntityCoords(playerPed, false)
	local plyOffset = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 2.0, 0.0)
	local radius = 3.0
	local rayHandle = StartShapeTestCapsule(playerPos.x, playerPos.y, playerPos.z, plyOffset.x, plyOffset.y, plyOffset.z, radius, 10, playerPed, 7)
	local _, _, _, _, vehicle = GetShapeTestResult(rayHandle)
	return vehicle
end


Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            Sleep = 5
            SetPedConfigFlag(PlayerPedId(), 429, true) -- Disable Autostartup
            if IsPedInAnyVehicle(PlayerPedId(), true) then -- Disable Radio Vehicle
                HideHudComponentThisFrame(16)
                SetUserRadioControlEnabled(false)
                SetVehRadioStation(GetVehiclePedIsIn(PlayerPedId(),true), "OFF")
            end
        end
        Citizen.Wait(Sleep)
    end
end)

-------------------------------------- ENGINE --------------------------------------
function IsCar(vehicle)
    local vc = GetVehicleClass(vehicle)
    return (vc >= 0 and vc <= 7) or (vc >= 9 and vc <= 12) or (vc >= 17 and vc <= 20)
end	

RegisterNetEvent('VehicleControl:client:Engine', function()
    local ped = PlayerPedId()
    local vehicleId = GetVehiclePedIsIn(ped, false)
    if vehicleId == 0 then return end

       -- Chỉ ghế lái mới được phép+   
    if GetPedInVehicleSeat(vehicleId, -1) ~= ped then
       return v:Notify(GetPlayerServerId(PlayerId()), 6000, 'error',
        'Bạn phải là người lái để bật/tắt động cơ.')
    end

    local playerId = GetPlayerServerId(PlayerId())
    local plate = GetVehicleNumberPlateText(vehicleId)

    if not CheckPlayerHasKeys(vehicleId) then 
        return v:SendErrorMessage(playerId, 'Bạn ~r~không có chìa khóa~w~ của phương tiện này.') 
    end

    if GetVehicleClass(vehicleId) == 13 then 
        return v:SendErrorMessage(playerId, 'Phương tiện này ~r~không có động cơ~w~.') 
    end

    -- ✅ Lấy trạng thái nhớ cục bộ, ưu tiên không chờ state
    local currentState = LastLocalEngineState[plate]
    if currentState == nil then
        currentState = GetIsVehicleEngineRunning(vehicleId) -- fallback an toàn hơn state
    end

    -- print("[DEBUG] /engine pressed. Remembered engine state:", currentState)

    if currentState then
        ExecuteCommand(('ame đã tắt động cơ phương tiện xe %s.'):format(GetVehicleName(vehicleId)))
        SetVehicleEngine(vehicleId, false)
    else
        ExecuteCommand(('ame đã khởi động phương tiện xe %s.'):format(GetVehicleName(vehicleId)))
        SetVehicleEngine(vehicleId, true)
    end
end)

RegisterKeyMapping('engine', 'Khởi động/tắt động cơ', 'keyboard', 'up')
RegisterCommand('engine', function()
    TriggerEvent('VehicleControl:client:Engine')
end, false)

-- RegisterCommand('engine', function(source)
--     local playerId = GetPlayerServerId(PlayerId())
--     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
--     if vehicleId == 0 then return end

--     if GetVehicleClass(vehicleId) == 13 then return v:SendErrorMessage(playerId, 'Phương tiện này ~r~không có động cơ~w~.') end

--     local Key = false
--     if LocalPlayer.state.GarbageVehicle == vehicleId and not Key then Key = true end
--     if LocalPlayer.state.GoPostalVehicle == vehicleId and not Key then Key = true end
--     if CheckPlayerHasKeys(vehicleId) and not Key then Key = true end

--     if Key then
--         if GetPedInVehicleSeat(GetVehiclePedIsIn(PlayerPedId()), -1) == PlayerPedId() then
--             Entity(vehicleId).state:set('AlarmOn', false, true)

--             if GetIsVehicleEngineRunning(vehicleId) then
--                 SetVehicleEngine(vehicleId, false)
--                 ExecuteCommand(('ame da tat dong co phuong tien %s.'):format(GetVehicleName(vehicleId)))
--             else
--                 SetVehicleEngine(vehicleId, true)
--                 ExecuteCommand(('ame da khoi dong phuong tien %s.'):format(GetVehicleName(vehicleId)))
--             end
--         else
--             return v:Notify(playerId, 6000, 'error', 'Không thể khởi động phương tiện', 'Bạn không thể khởi động phương tiện khi đang ngồi ghế phụ.')
--         end
--     else
--         return v:SendErrorMessage(playerId, 'Bạn ~r~không có chìa khóa~w~ của phương tiện này.') 
--     end
-- end)

function SetVehicleEngine(vehicleId, boolen)
    local plate = GetVehicleNumberPlateText(vehicleId)

    -- print("[DEBUG] SetVehicleEngine", vehicleId, "TargetState:", boolen)

    -- Bật/tắt động cơ (tham số 3 = instantly, tham số 4 = disableAutoStart)
    -- disableAutoStart = true: ngăn GTA tự khởi động lại engine khi vào xe
    SetVehicleEngineOn(vehicleId, boolen, true, true)

    -- KHÔNG khóa vật lý/đóng băng để xe có quán tính khi tắt máy
    -- SetVehicleUndriveable(vehicleId, not boolen)
    -- SetVehicleBrakeLights(vehicleId, not boolen)
    -- FreezeEntityPosition(vehicleId, not boolen)

    -- Giữ máy nổ khi rời xe (rất quan trọng)
    SetVehicleKeepEngineOnWhenAbandoned(vehicleId, boolen)

    -- Đồng bộ state cho client khác
    Entity(vehicleId).state:set('Engine', boolen, true)

    -- Cache
    LastEngineState = LastEngineState or {}
    LastLocalEngineState = LastLocalEngineState or {}
    LastEngineState[plate] = boolen
    LastLocalEngineState[plate] = boolen

    -- print("[DEBUG] Final States -> EngineRunning:", GetIsVehicleEngineRunning(vehicleId),
    --       "Frozen:", IsEntityPositionFrozen(vehicleId))
end




Citizen.CreateThread(function()
	while true do
		local Sleep = 5000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            local ped = PlayerPedId()
            if IsPedInAnyVehicle(ped, false) then
                local vehicle = GetVehiclePedIsIn(ped, false)
                local plate = GetVehicleNumberPlateText(vehicle)

                if DoesEntityExist(vehicle) then
                    local engineState = Entity(vehicle).state.Engine
                    if engineState ~= nil then
                        if LastEngineState[plate] ~= engineState then
                            LastEngineState[plate] = engineState

                            -- BÊN TRONG THREAD ĐỒNG BỘ ENGINE STATE
                            if engineState then
                                -- print("[DEBUG] Force ON engine:", plate)
                                SetVehicleEngineOn(vehicle, true, true, true)
                                SetVehicleKeepEngineOnWhenAbandoned(vehicle, true)
                                -- KHÔNG đụng vào Freeze/Undriveable ở đây
                            else
                                -- print("[DEBUG] Force OFF engine:", plate)
                                SetVehicleEngineOn(vehicle, false, true, true)
                                SetVehicleKeepEngineOnWhenAbandoned(vehicle, false)
                                -- KHÔNG đụng vào Freeze/Undriveable ở đây
                            end
                        end
                    end
                end
            end
            Sleep = 1000
        end
        Citizen.Wait(Sleep)
	end
end)



-------------------------------------- LOCKED --------------------------------------
function Draw2DText(string, alpha)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.4, 0.4)
	SetTextColour(136, 175, 128, alpha)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(0.5, 0.5)
end

RegisterKeyMapping('lock', 'Lock - Khoa/Mo khoa xe', 'keyboard', 'm')

RegisterCommand('lock', function(source)
    Client.SetVehicleLocked()
end)

RegisterNetEvent('VehicleControl:client:Locked', function()
    Client.SetVehicleLocked()
end)

function GetVehicleInDirection()
    local coords = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 10.0, 0.0)
    local playerCoords = GetEntityCoords(PlayerPedId())
	local rayHandle = CastRayPointToPoint(playerCoords.x, playerCoords.y, playerCoords.z, coords.x, coords.y, coords.z, 10, PlayerPedId(), 0)
	local a, b, c, d, vehicle = GetRaycastResult(rayHandle)
	return vehicle
end

RegisterNetEvent('VehicleControl:client:LockVehicle', function(boolen, plate)
    for i, v in pairs(ESX.Game.GetVehicles()) do
        if GetVehicleNumberPlateText(v) == plate then
            Entity(v).state:set('Locked', boolen, true)
            if boolen then
                SetVehicleDoorsLocked(v, 2)
            else
                SetVehicleDoorsLocked(v, 1)
            end
        end
    end
end)

local Lock = {
    Status  = nil,
    Time    = 0,
    Alpha   = 255
}

RegisterCommand('fixnear', function()
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    for i, data in pairs(ESX.Game.GetVehicles()) do
        local vehicleCoords = GetEntityCoords(data)
        local playerCoords = GetEntityCoords(PlayerPedId())
        if #(vehicleCoords - playerCoords) < 100 then                
            local dist = 5
            if #(vehicleCoords - playerCoords) < dist then
                SetVehicleUndriveable(data, false)
                SetVehicleEngineHealth(data, 1000.0)
                SetVehiclePetrolTankHealth(data, 1000.0)
                SetVehicleFixed(data)
                SetVehicleDirtLevel(data, 0)
                break
            end
        end
    end
end)

function Client.GetPlayerClosetVehicle(entity)
    local VehicleList = {
        {Name = 'TUG', Dist = 50}
    }

    local vCoords = GetEntityCoords(entity)
    local pCoords = GetEntityCoords(PlayerPedId())
    local distance = 5
    
    for i, data in pairs(VehicleList) do
        local vName = GetDisplayNameFromVehicleModel(GetEntityModel(entity))
        if vName == data.Name then
            distance = data.Dist
        end
    end

    return #(vCoords - pCoords) < distance
end

function Client.SetVehicleLocked()
    local playerId = GetPlayerServerId(PlayerId())
    local vehicle = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 30)
    if GetVehiclePedIsIn(PlayerPedId(), false) > 0 then
        vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
    end

    if vehicle then
        local bldoor = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "window_lr"))
        local brdoor = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "window_rr"))
        local frdoor = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "window_rf"))
        local fldoor = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "window_lf"))
        local pCoords = GetEntityCoords(PlayerPedId())

        local FrontLeftDist     = #(pCoords - fldoor)
        local FrontRightDist    = #(pCoords - frdoor)
        local BackLeftDist      = #(pCoords - bldoor)
        local BackRightDist     = #(pCoords - brdoor)

        local VehicleDist = Client.GetPlayerClosetVehicle(vehicle)
        if FrontLeftDist < 2 or FrontRightDist < 2 or BackLeftDist < 2 or BackRightDist < 2 or VehicleDist or GetVehiclePedIsIn(PlayerPedId(), false) == vehicle then
            local Key = false
            if LocalPlayer.state.GarbageVehicle ~= nil and LocalPlayer.state.GarbageVehicle == vehicle and not Key then Key = true end
            if LocalPlayer.state.GoPostalVehicle ~= nil and LocalPlayer.state.GoPostalVehicle == vehicle and not Key then Key = true end
            if CheckPlayerHasKeys(vehicle) and not Key then Key = true end

            if Key then
                local dict = "anim@mp_player_intmenu@key_fob@"
                RequestAnimDict(dict)
                while not HasAnimDictLoaded(dict) do
                    Citizen.Wait(0)
                end
                local LockStatus = GetVehicleDoorLockStatus(vehicle)
                if LockStatus == 1 then -- unlocked
                    Lock.Status = 'lock'
                    Lock.Time   = 2
                    Lock.Alpha  = 255

                    SetVehicleDoorsLocked(vehicle, 2)
                    SetVehicleDoorsLockedForAllPlayers(vehicle, true)
                    Entity(vehicle).state:set('Locked', true, true)

                    if GetConvar('fiveguard_enable', 'true') == 'true' then
                        exports["fiveguard"]:ExecuteServerEvent("VehicleControl:server:SetVehicleLocked", GetVehicleNumberPlateText(vehicle), true)
                    else TriggerServerEvent("VehicleControl:server:SetVehicleLocked", GetVehicleNumberPlateText(vehicle), true)
                    end
                    
                    for i = 0, 3 do
                        SetVehicleDoorShut(vehicle, i, false, true)
                    end

                    SetVehicleLights(vehicle, 2)
                    Citizen.Wait(250)
                    SetVehicleLights(vehicle, 0)
                    Citizen.Wait(250)
                    StartVehicleHorn (vehicle, 500, "NORMAL", -1)

                    PlayVehicleDoorCloseSound(vehicle, 1)
                    if not IsPedInAnyVehicle(PlayerPedId(), true) then
                        TaskPlayAnim(PlayerPedId(), dict, "fob_click_fp", 8.0, 8.0, -1, 48, 1, false, false, false)
                    end

                elseif LockStatus == 2 then -- locked
                    Lock.Status = 'unlock'
                    Lock.Time   = 2
                    Lock.Alpha  = 255
                    
                    SetVehicleDoorsLocked(vehicle, 1)
                    SetVehicleDoorsLockedForAllPlayers(vehicle, false)
                    Entity(vehicle).state:set('Locked', false, true)

                    if GetConvar('fiveguard_enable', 'true') == 'true' then
                        exports["fiveguard"]:ExecuteServerEvent("VehicleControl:server:SetVehicleLocked", GetVehicleNumberPlateText(vehicle), false)
                    else TriggerServerEvent("VehicleControl:server:SetVehicleLocked", GetVehicleNumberPlateText(vehicle), false)
                    end

                    if not IsPedInAnyVehicle(PlayerPedId(), true) then
                        TaskPlayAnim(PlayerPedId(), dict, "fob_click_fp", 8.0, 8.0, -1, 48, 1, false, false, false)
                    end

                    if vehicle == GetVehiclePedIsTryingToEnter(PlayerPedId()) then
                        local pCoords = GetEntityCoords(PlayerPedId())
                        SetEntityCoords(PlayerPedId(), pCoords.x, pCoords.y, pCoords.z-1)
                    end

                    SetVehicleLights(vehicle, 2)
                    Citizen.Wait(250)
                    SetVehicleLights(vehicle, 0)
                    Citizen.Wait(250)
                    StartVehicleHorn (vehicle, 500, "NORMAL", -1)
                    PlayVehicleDoorOpenSound(vehicle, 0)
                    PlayVehicleDoorCloseSound(vehicle, 1)
                    
                    if vehicle == GetVehiclePedIsTryingToEnter(PlayerPedId()) then
                        local pCoords = GetEntityCoords(PlayerPedId())
                        SetEntityCoords(PlayerPedId(), pCoords.x, pCoords.y, pCoords.z-1)
                    end
                end
            else
                return v:SendErrorMessage(playerId, 'Bạn ~r~không có chìa khóa~w~ của phương tiện này')
            end
        else
            return v:Notify(playerId, 6000, 'error', 'Không thể ở gần cửa xe', 'Bạn cần phải ở gần cửa xe để tiến hành mở phương tiện.')
        end
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000 
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            Sleep = 500
            if Lock.Status == 'lock' or Lock.Status == 'unlock' then
                if Lock.Time > 0 then Lock.Time = Lock.Time - 1
                else Lock.Status = nil end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000 
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if Lock.Status == 'lock' then
                Lock.Alpha = Lock.Alpha - 3
                if Lock.Alpha > 0 then Draw2DText('<font face="Roboto">~w~Phương tiện đã ~r~được khóa</font>', Lock.Alpha) end
            elseif Lock.Status == 'unlock' then
                Lock.Alpha = Lock.Alpha - 3
                if Lock.Alpha > 0 then Draw2DText('<font face="Roboto">~w~Phương tiện đã ~g~được mở khóa</font>', Lock.Alpha) end
            end
            Sleep = 5
        end
        Citizen.Wait(Sleep)
    end
end)

RegisterCommand('window', function(source, args)
    local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
    local windowIndex = tonumber(args[1])
    
    if IsVehicleWindowIntact(vehicleId, windowIndex) == false then
        RollUpWindow(vehicleId, windowIndex)
    else
        RollDownWindow(vehicleId, windowIndex)
    end
end)

function GetPlayerInDirection(playerPed, dist)
    local playerCoords = GetEntityCoords(playerPed)
    local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, dist, 0.0)
    local rayHandle = CastRayPointToPoint(playerCoords, inDirection, 10, playerPed, 0)
	local a, b, c, d, results = GetRaycastResult(rayHandle)
    return results
end

RegisterCommand('checktrunk', function()
    local playerId = GetPlayerServerId(PlayerId())

    -- if LocalPlayer.state.factionCategory ~= 'police' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức ~r~Police~w~.') end

    local entity = GetPlayerInDirection(PlayerPedId(), 3.0)

    if GetEntityType(entity) == 2 then 
        if not entity then return v:SendErrorMessage(playerId, 'Không ~r~xác định được phương tiện~w~ trước mặt bạn.') end
        
        if Entity(entity).state.TruckTrunkData ~= nil and Entity(entity).state.CratesInVehicle > 0 then
            v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Trunk Crate]~s~ Tìm thấy ~r~%s thùng hàng %s~s~ nằm bên trong xe %s.'):format(Entity(entity).state.CratesInVehicle, Entity(entity).state.TruckTrunkData, GetVehicleNumberPlateText(entity)))
        else
            v:SendErrorMessage(playerId, ('~r~Không tìm thấy gì~w~ trong xe này cả.'):format(Entity(entity).state.CratesInVehicle, Entity(entity).state.TruckTrunkData))
        end
    end
end)

RegisterCommand('taketrunk', function()
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.factionCategory ~= 'police' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức ~r~Police~w~.') end
    local entity = GetPlayerInDirection(PlayerPedId(), 3.0)
    if GetEntityType(entity) == 2 then 
        if not entity then return v:SendErrorMessage(playerId, 'Không ~r~xác định được phương tiện~w~ trước mặt bạn.') end
        
        if Entity(entity).state.CratesInVehicle > 0 then
            v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Trunk Crate]~s~ Bạn đã tịch thu ~r~%s thùng hàng %s~s~ trên xe %s.'):format(Entity(entity).state.CratesInVehicle, Entity(entity).state.TruckTrunkData, GetVehicleNumberPlateText(entity)))
            Entity(entity).state:set('CratesInVehicle', 0, true)
        else
            v:SendErrorMessage(playerId, ('~r~Không tìm thấy gì~w~ trong xe này cả.'):format(Entity(entity).state.CratesInVehicle, Entity(entity).state.TruckTrunkData))
        end
    end
end)

RegisterCommand('setspeed', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local vehicle = GetVehiclePedIsIn(PlayerPedId(),false)

    if vehicle ~= 0 then
        if args[1] == 'off' then
            local speed = 50;
            speed = speed * 100.23694
            SetVehicleMaxSpeed(vehicle, speed)
        else
            if tonumber(args[1]) > 40 then return v:SendErrorMessage(playerId, 'Tốc độ giới hạn ~r~không được cao hơn 40~w~.') end
            if string.match(GetVehicleNumberPlateText(vehicle), 'DRVT') then return v:SendErrorMessage(playerId, 'Bạn ~r~không thể giới hạn tốc độ xe~w~ khi đang sử dụng phương tiện thi bằng lái.') end
            
            if type(tonumber(args[1])) ~= 'number' then return v:SendErrorMessage(playerId, 'Vui lòng nhập ~r~giá trị là số~w~.') end
            local speed = tonumber(args[1])-1
            speed = speed / 2.23694
            SetVehicleMaxSpeed(vehicle, speed)

            v:SendClientMessage(playerId, 255, 255, 255, ('~y~[Lock Speed]~w~ Bạn đã giới hạn tốc độ phương tiện này ở mức ~y~%s MPH~w~.'):format(tonumber(args[1])))
        end
    end
end)

RegisterCommand('duoiraxe', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local vehicleId = GetVehiclePedIsIn(PlayerPedId(),false)
    if vehicleId == 0 then return v:SendErrorMessage(playerId, 'Bạn ~r~cần ngồi trên phương tiện~w~ để thực hiện lệnh này.') end

    if GetPedInVehicleSeat(vehicleId, -1) ~= PlayerPedId() then return v:SendErrorMessage(playerId, 'Bạn ~r~cần ngồi ở ghế tài xế~w~ để thực hiện lệnh này.') end

    local targetId = nil
    local input = lib.inputDialog('Lục soát', {
        {type = 'number', label = 'Nhập ID người chơi', description = 'Bấm phím [Home] để hiển thị ID của người chơi', icon = 'user'},
      })
    if not input then return end

    for _, pid in pairs(ESX.Game.GetPlayers()) do
        if GetPlayerServerId(pid) == input[1] and GetVehiclePedIsIn(GetPlayerPed(pid)) == vehicleId then
            targetId = GetPlayerServerId(pid)
            if targetId == playerId then return v:SendErrorMessage(playerId, 'Bạn ~r~không thể đuổi~w~ chính mình.') end

            for i = 0, 6 do
                if GetPedInVehicleSeat(vehicleId, i) == GetPlayerPed(pid) then
                    SetVehicleDoorOpen(vehicleId, i+1, false, true)
                    TriggerServerEvent('vehicleControl:server:EjectPlayer', targetId)
                    break
                end
            end
        end
    end

    if targetId == nil then return v:SendErrorMessage(playerId, '~r~Không thể xác định được~w~ đối tượng ngồi trên xe của bạn.') end

end)

RegisterNetEvent('vehicleControl:client:EjectPlayer', function(name)
    ExecuteCommand(('ame da bi duoi ra khoi xe boi %s.'):format(name))
    TaskLeaveVehicle(PlayerPedId(), GetVehiclePedIsIn(PlayerPedId()), 256)
end)

-- RegisterCommand('fixbike', function(source)
--     local vehicle = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 5)

--     if vehicle then
--         if GetVehicleClass(vehicle) == 13 then
--             SetVehicleEngineHealth(vehicle, 1000.0)
--             SetVehicleBodyHealth(vehicle, 1000.0)
--             SetVehiclePetrolTankHealth(vehicle, 1000.0)
--             SetVehicleUndriveable(vehicle, false)
--         else
--             v:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Loại phương tiện không phù hợp', 'Phương tiện này không thể sử dụng /fixbike. Việc lạm dụng lệnh này sẽ bị khóa tài khoản, thông báo này đã được gửi về Admin.')
--         end
--     else
--         v:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không ở gần phương tiện', 'Bạn cần ở gần các loại phương tiện Cycles để thực hiện lệnh này.')
--     end
-- end)