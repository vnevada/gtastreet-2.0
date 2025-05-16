local self = GetSelf()

RegisterCommand('lockpick', function(source)
    local entity = GetVehiclePedIsIn(PlayerPedId(), false)
    if exports.ox_inventory:GetItemCount('lockpick') < 1 then return vlib:Notify(self.id, 6000, 'error', 'Bạn không có Lockpick.') end
    if entity == 0 then return vlib:Notify(self.id, 6000, 'error', 'Không ở trên phương tiện', 'Bạn cần ngồi trên phương tiện bất kỳ để tiến hành Lockpick.') end

    ExecuteCommand(('ame dang co gang pha khoa phuong tien %s.'):format(GetVehicleName(entity)))

    StartAlarm('lockpick', entity)
    local LockLevel = Entity(entity).state.LockLevel
    local Lockpick = { Pin = Config.Default['Lockpick'].Pin, Difficulty = Config.Default['Lockpick'].Difficulty }
    if LockLevel then
        Lockpick.Pin = Config.Lock[LockLevel].Lockpick.Pin
        Lockpick.Difficulty = Config.Lock[LockLevel].Lockpick.Difficulty
    else
        Lockpick = Config.Default['Lockpick']
    end
    local success = exports["t3_lockpick"]:startLockpick('advanced-lockpick', Lockpick.Difficulty, Lockpick.Pin)

    if success then
        exports.vehicleControl:SetVehicleEngine(entity, true)
        SetVehicleAlarm(entity, false)

        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("VehicleAlarm:server:RemoveLockFromVehicle", VehToNet(entity), GetVehicleNumberPlateText(entity))
        else TriggerServerEvent("VehicleAlarm:server:RemoveLockFromVehicle", VehToNet(entity), GetVehicleNumberPlateText(entity))
        end

    else
        StartAlarm('fail', entity)
    end
end)