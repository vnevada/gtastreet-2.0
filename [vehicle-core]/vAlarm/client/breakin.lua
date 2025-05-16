local self = GetSelf()

RegisterCommand('breakin', function(source)
    local results, hash = GetCurrentPedWeapon(PlayerPedId())


    local entity = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 10) or 0
    local playerCoords = GetEntityCoords(PlayerPedId())

    local success = false
    if GetVehicleClass(entity) == 8 or GetVehicleClass(entity) == 13 then
        if #(GetEntityCoords(entity) - playerCoords) > 1.8 then return vlib:Notify(self.id, 6000, 'error', 'Không ở gần phương tiện nào cả') end
        ExecuteCommand(('ame dang co gang be khoa co %s.'):format(GetVehicleName(entity)))
        StartAlarm('breakin', entity)
        success = true
    else
        if GetWeapontypeGroup(hash) ~= -728555052 then return vlib:Notify(self.id, 6000, 'error', 'Không có vũ khí cận chiến trên tay.') end

        local vWindowCoords = GetWorldPositionOfEntityBone(entity, GetEntityBoneIndexByName(entity, "window_lf"))
        if #(vWindowCoords - playerCoords) > 0.9 then return vlib:Notify(self.id, 6000, 'error', 'Không đứng gần cửa chính', 'Bạn cần đứng ở cửa ghế lái của phương tiện để phá cửa.') end

        StartAlarm('breakin', entity)
        ExecuteCommand(('ame dang co gang pha cua xe %s.'):format(GetVehicleName(entity)))
        local LockLevel = nil -- Entity(entity).state.LockLevel
        local Breakin = { Pin = Config.Default['Breakin'].Pin, Difficulty = Config.Default['Breakin'].Difficulty }
        if LockLevel then
            Breakin.Pin = Config.Lock[LockLevel].Lockpick.Pin
            Breakin.Difficulty = Config.Lock[LockLevel].Lockpick.Difficulty
        end
        success = true -- exports["2na_lockpick"]:createGame(Breakin.Pin, Breakin.Difficulty)
    end

    if success then
        local dict = "melee@small_wpn@streamed_core_fps"
        RequestAnimDict(dict)
        while not HasAnimDictLoaded(dict) do
            Citizen.Wait(0)
        end
        TaskPlayAnim(PlayerPedId(), dict, "ground_attack_on_spot", 8.0, 8.0, -1, 48, 1, false, false, false)
        Wait(800)
        SmashVehicleWindow(entity, 0)
       
        SetVehicleDoorsLocked(entity, 1)
        SetVehicleDoorsLockedForAllPlayers(entity, false)
        Entity(entity).state:set('Locked', false, true)

        Entity(entity).state:set('Engine', false, true)
        if GetIsVehicleEngineRunning(entity) then
            SetVehicleEngineOn(entity, false, true, false)
        end

        SetVehicleLights(entity, 2)
        Citizen.Wait(250)
        SetVehicleLights(entity, 0)
        Citizen.Wait(250)
        PlayVehicleDoorOpenSound(entity, 0)
        PlayVehicleDoorCloseSound(entity, 1)
        SetVehicleAlarm(entity, false)
    end
end)

