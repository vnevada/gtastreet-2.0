local self = GetSelf()

function CheckVehicleValid()
    local entity = GetVehiclePedIsIn(PlayerPedId(), false)
    
    if entity == 0 then return {durration = 6000, type = 'error', title = 'Bạn cần ngồi trên phương tiện.'} end

    local plate = Trim(GetVehicleNumberPlateText(entity))
    if type(plate) ~= 'string' then return {durration = 6000, type = 'error', title = 'Không xác định được biển số xe phương tiện.'} end
    
    local response = lib.callback.await('vAlarm:callback:CheckVehiclePlate', source, plate)
    if not response then return {durration = 6000, type = 'error', title = 'Phương tiện không có thuộc quyền sở hữu.'} end

    return true, entity or 0, plate
end

function GetMeeleValidBreak(hash)
    local results = false
    for i, v in pairs(Config.Meele) do
        print(v, hash)
        if tonumber(v) == tonumber(hash) then
            results = true
        end
    end
    return results
end

function GetAlarm(value)
    local id, name = nil, nil
    for i, v in pairs(Config.Alarm) do
        if type(value) == 'number' and value == i or type(value) == 'string' and value == v.Name or type(value) == 'string' and string.match(v.Name, value) then
            id, name = i, v.Name
        end
    end
    return id, name
end

function GetLock(value)
    local id, name = nil, nil
    for i, v in pairs(Config.Lock) do
        if type(value) == 'number' and value == i or type(value) == 'string' and value == v.Name or type(value) == 'string' and string.match(v.Name, value) then
            id, name = i, v.Name
        end
    end
    return id, name
end

function GetVehicleName(entity)
    local results = 'không xác định'
    if GetDisplayNameFromVehicleModel(GetEntityModel(entity)):lower() ~= 'carnotfound' then
        results = GetDisplayNameFromVehicleModel(GetEntityModel(entity)):lower()
    end
    return results
end

function StartAlarm(type, entity)

    if Entity(entity).state.Alarm then
        local AlarmLevel = Entity(entity).state.Alarm

        if type == 'lockpick' and not Config.Alarm[AlarmLevel].Sensitivity or type == 'breakin' and Config.Alarm[AlarmLevel].Sensitivity then
            if not IsVehicleAlarmSet(entity) then
                SetVehicleAlarm(entity, true)
            end

            SetVehicleAlarmTimeLeft(entity, Config.Alarm[AlarmLevel].Alarm)
            StartVehicleAlarm(entity)
            
            if Config.Alarm[AlarmLevel].Report then
                local coords = GetEntityCoords(PlayerPedId())
                local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
                local streetname = GetStreetNameFromHashKey(substreet)
                local id = GetPlayerServerId(PlayerId())
                local text = ('Có 1 chiếc xe %s (%s) đang bị phá khóa tại %s.'):format(GetVehicleName(entity), GetVehicleNumberPlateText(entity), streetname)
                local panic = true
                TriggerServerEvent('Opto_dispatch:Server:SendAlert', 'police', 'Car Boosting', text, coords, panic, id)
            end
        end
    end

    if type == 'fail' then
        local AlarmLevel = Entity(entity).state.Alarm
        if AlarmLevel then
            if not IsVehicleAlarmSet(entity) then
                SetVehicleAlarm(entity, true)
            end
            SetVehicleAlarmTimeLeft(entity, Config.Alarm[AlarmLevel].Alarm)
            StartVehicleAlarm(entity)
        end

        local coords = GetEntityCoords(PlayerPedId())
        local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
        local streetname = GetStreetNameFromHashKey(substreet)
        local id = GetPlayerServerId(PlayerId())
        local text = ('Có 1 chiếc xe %s (%s) đang bị phá khóa tại %s.'):format(Until.Function.FirstToUpper(GetVehicleName(entity)), GetVehicleNumberPlateText(entity), streetname)
        local panic = true
        TriggerServerEvent('Opto_dispatch:Server:SendAlert', 'police', 'Car Lockpick', text, coords, panic, id)
        
    end
end

function InstallAlarm(alarm)
    local res, entity, plate = CheckVehicleValid()
    if type(res) == "table" then
        return vlib:Notify(self.id, res.durration, res.type, res.title, res.content or '')
    end

    if entity then
        local level, alarm = GetAlarm(alarm)
        if lib.progressBar({
            duration = Config.Installation.Durration,
            label = ('Tiến hành lắp đặt %s'):format(alarm),
            useWhileDead = false,
            canCancel = true,
        }) then
            res = lib.callback.await('vAlarm:callback:SetVehicleAlarm', source, VehToNet(entity), plate, level)
            if res then

                if res.type == 'success' then
                    SetVehicleAlarm(entity, true)
                end

                vlib:Notify(self.id, res.durration, res.type, res.title, res.content or '')
            else
                vlib:Notify(self.id, 6000, 'error', 'Đã có lỗi xảy ra', '' or '')
            end
        end
    end
end

function InstallLock(lock)
    local res, entity, plate = CheckVehicleValid()
    if type(res) == "table" then
        return vlib:Notify(self.id, res.durration, res.type, res.title, res.content or '')
    end

    if entity then
        local level, lock = GetLock(lock)
        if lib.progressBar({
            duration = Config.Installation.Durration,
            label = ('Tiến hành lắp đặt %s'):format(lock),
            useWhileDead = false,
            canCancel = true,
        }) then
            res = lib.callback.await('vAlarm:callback:SetVehicleLock', source, VehToNet(entity), plate, level)
            if res then

                if res.type == 'success' then
                    SetVehicleAlarm(entity, true)
                end

                vlib:Notify(self.id, res.durration, res.type, res.title, res.content or '')
            else
                vlib:Notify(self.id, 6000, 'error', 'Đã có lỗi xảy ra', '' or '')
            end
        end
    end
end

RegisterCommand('calarm', function(source)
    local coords = GetEntityCoords(PlayerPedId())
    local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
    local streetname = GetStreetNameFromHashKey(substreet)
    local id = GetPlayerServerId(PlayerId())
    local text = ('Có 1 chiếc xe %s (%s) đang bị phá khóa tại %s.'):format('Sultan', '123', streetname)
    local panic = true
    TriggerServerEvent('Opto_dispatch:Server:SendAlert', 'police', 'Car Boosting', text, coords, panic, id)
end)
