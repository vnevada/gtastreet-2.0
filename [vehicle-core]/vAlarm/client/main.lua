local self = GetSelf()

-- RegisterCommand('vaset', function(source, args)
--     local option = tonumber(args[1])
--     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)

--     local results = false
--     if option == 1 then results = true end

--     SetVehicleAlarm(vehicleId, results)
-- end)

-- RegisterCommand('vastart', function(source)
--     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
--     StartVehicleAlarm(vehicleId)
-- end)

-- RegisterCommand('vadebug', function(source)
--     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
--     print(IsVehicleAlarmActivated(vehicleId))
--     print(IsVehicleAlarmSet(vehicleId))
-- end)

-- RegisterCommand('at', function(source)
--     local res, entity, plate = CheckVehicleValid()
--     if type(res) == "table" then
--         return vlib:Notify(self.id, res.durration, res.type, res.title, res.content or '')
--     end

--     if lib.progressBar({
--         duration = Config.Installation.Durration,
--         label = 'Tiến hành lắp đặt Alarm',
--         useWhileDead = false,
--         canCancel = true,
--     }) then
--         res = lib.callback.await('vAlarm:callback:SetVehicleAlarm', source, VehToNet(entity), plate, 3)
--         if res then

--             if res.type == 'success' then
--                 SetVehicleAlarm(entity, true)
--             end

--             vlib:Notify(self.id, res.durration, res.type, res.title, res.content or '')
--         else
--             vlib:Notify(self.id, 6000, 'error', 'Đã có lỗi xảy ra', '' or '')
--         end
--     end
-- end)