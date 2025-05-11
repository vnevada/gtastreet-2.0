-- local vlib      = exports.core_function         
-- local playerId  = GetPlayerServerId(PlayerId())
-- local Client = {}

-- local StretcherObject = {
--     ['fernocot']        = { name = 'Stretcher #1', hash =  682964899,
--                                 position = { x = -0.05, y = 0.025, z = 2.14, rx = 0.0, ry = 0.0, rz = -93.0 },
--                             lowered = { key = 'loweredfernocot', hash = 1453045878,
--                                         position = { x = -0.05, y = 0.025, z = 1.48, rx = 0.0, ry = 0.0, rz = -93.0 }
--                                       }
--                         },
--     ['strykergurney']   = { name = 'Stretcher #2', hash = -568829585, 
--                             position = {  x = -0.05, y = 0.025, z = 2.1, rx = 0.0, ry = 0.0, rz = -93.0 },
--                             lowered = { key = 'loweredstrykergurney', hash = -434862244,
--                                         position = { x = -0.05, y = 0.025, z = 1.7, rx = 0.0, ry = 0.0, rz = -93.0  }
--                                       }
--                         },
-- }

-- local PlayerData = {
--     ShowId = false,
--     pickUp = false,
--     pickupObject = nil,
-- }

-- RegisterCommand('stretcher', function(source, args)
--     if LocalPlayer.state.factionCategory ~= 'medic' then return exports.core_function:SendErrorMessage(playerId, 'Bạn ~r~không ở trong tổ chức~w~ liên quan đến ~r~Medical~w~.') end

--     local len = string.len(tostring(table.concat(args, " ")))
--     if len == 0 then return v:ArgsNull('/stretcher [create/pickup/id/remove]', 'Lệnh để tương tác với Stretcher.') end

--     local option = args[1]:lower()

--     if option == 'c' or option == 'create' then
--         Client.CreateStretcher()
--     -- elseif option == 'l' or option == 'lowered' then
--     --     Client.SetStretcherLowered()
--     elseif option == 'p' or option == 'pickup' then
--         Client.PickupStretcher()
--     elseif option == 'i' or option == 'id' then
--         Client.ShowStretcherId()
--     -- elseif option == 'e' or option == 'enter' then
--     --     Client.EnterStretcher()
--     elseif option == 'r' or option == 'remove' then
--         Client.RemoveStretcher()
--     end
-- end)

-- Client.CreateStretcher = function()

--     local option = {}
--     for i, v in pairs(StretcherObject) do
--         table.insert(option, {value = i, label = v.name})
--     end

--     local input = lib.inputDialog('Lựa chọn Stretcher', {
--         {type = 'select', label = 'Stretcher Model', options = option, required = true},
--     })
       

--     local objectName     = input[1]
--     local model = joaat(objectName)
--     -- lib.requestModel(model, 500)
--     local coords    = GetEntityCoords(PlayerPedId())
--     coords    = vec3(coords.x, coords.y+2, coords.z-1)
--     -- local object    = CreateObject(model, coords.x, coords.y+2, coords.z-1, true, false, false)
--     -- SetEntityCollision(object, true, true)
--     -- FreezeEntityPosition(object, true, true)
--     TriggerServerEvent('Stretcher:server:CreateStretcher', model, coords)
-- end

-- Client.SetStretcherLowered = function()    
--     local entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 3.0)
--     for i, v in pairs(StretcherObject) do
--         if v.hash == GetEntityModel(entity) then
--             local objectCoords = GetEntityCoords(entity)
--             DetachEntity(entity, true, true)
--             DeleteObject(entity)
--             DeleteEntity(entity)
--             local object    = CreateObject(v.lowered.hash, objectCoords.x, objectCoords.y, objectCoords.z, true, false, false)
--             SetEntityCollision(object, true, true)
--             FreezeEntityPosition(object, true, true)
--             break
--         end

--         if v.lowered.hash == GetEntityModel(entity) then
--             local objectCoords = GetEntityCoords(entity)
--             DetachEntity(IsEntityAttached(entity), true, true)
--             DeleteObject(entity)
--             DeleteEntity(entity)
--             local object    = CreateObject(v.hash, objectCoords.x, objectCoords.y, objectCoords.z, true, false, false)
--             SetEntityCollision(object, true, true)
--             FreezeEntityPosition(object, true, true)
--         end 
--     end

-- end

-- Client.ShowStretcherId = function()    
--     ShowId = not ShowId
--     while ShowId do
--         local Sleep = 1000
--         local entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 3.0)
--         for i, v in pairs(StretcherObject) do
--             if v.hash == GetEntityModel(entity) then
--                 Draw3DText(coords+vector(0.0,0.0,1.0), ('%s~n~On Stretch is %s'):format(v.name, Entity(entity).state.AttachEntity))
--                 Sleep = 1
--             end
--         end
--         Wait(Sleep)
--     end
-- end

-- Client.RemoveStretcher = function()
--     local entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 3.0)
--     for i, v in pairs(StretcherObject) do
--         print(v.hash, GetEntityModel(entity))
--         if v.hash == GetEntityModel(entity) or v.lowered.hash == GetEntityModel(entity) then
--             DetachEntity(entity, true, true)
--             DeleteObject(entity)
--             DeleteEntity(entity)
--         end
--     end
--     TriggerServerEvent('Stretcher:server:RemoveStretcherFromCoords', GetEntityCoords(PlayerPedId()), 3.0)
-- end

-- Client.PickupStretcher = function()
--     ClearPedTasksImmediately(PlayerPedId())

--     PlayerData.pickUp = not PlayerData.pickUp

--     if PlayerData.pickUp then
--         local dict, anim = 'anim@heists@box_carry@', 'idle'
--         lib.requestAnimDict(dict, 500)
--         TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 50, 0, false, false, false)
    
--         local entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 3.0)
--         for i, v in pairs(StretcherObject) do
--             if v.hash == GetEntityModel(entity) then
--                 NetworkRequestControlOfEntity(entity)

--                 PlayerData.pickupObject = entity
--                 AttachEntityToEntity(entity, PlayerPedId(), PlayerPedId(), -0.05, 1.35, -1.0, 1.0, 0.0, -89.0, 1, 1, 0, 0, 2, 1);
--                 break
--             end
--         end
--     else
--         DetachEntity(PlayerData.pickupObject, true, false);
--         PlayerData.pickupObject = nil
--     end
-- end

-- -- Citizen.CreateThread(function()
-- --     while true do
-- --         local entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 2.0)
-- --         for i, v in pairs(StretcherObject) do
-- --             if v.hash == GetEntityModel(entity) and not Entity(entity).state.AttachEntity then
-- --                 Draw3DText(coords+vector(0.0,0.0,1.0), '~w~Bam phim ~b~[E]~w~ de nam')
-- --             end
-- --         end

-- --         if LocalPlayer.state.AttachEntity then
-- --             for i, v in pairs(StretcherObject) do
-- --                 entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 3.0)
-- --                 if v.hash == GetEntityModel(entity) or v.lowered.hash == GetEntityModel(entity) then
-- --                     local dict, anim = 'anim@gangops@morgue@table@', 'body_search'
-- --                     lib.requestAnimDict(dict, 500)
-- --                     if IsEntityAttachedToEntity(entity, PlayerPedId()) and not IsEntityPlayingAnim(PlayerPedId(), dict, anim, 1) then
-- --                         TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 0, 0, true, true, true)
-- --                     end
-- --                     break
-- --                 end
-- --             end

-- --         end
-- --         Wait(1)
-- --     end
-- -- end)

-- -- Client.EnterStretcher = function()
-- --     ClearPedTasksImmediately(PlayerPedId())

-- --     local ped = PlayerPedId() -- lib.getClosestPed(GetEntityCoords(PlayerPedId()), 3.0)

-- --     if not LocalPlayer.state.AttachEntity then
-- --         local dict, anim = 'anim@gangops@morgue@table@', 'body_search'
-- --         lib.requestAnimDict(dict, 500)
-- --         TaskPlayAnim(ped, dict, anim, 8.0, 8.0, -1, 0, 0, true, true, true)

-- --         local entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 3.0)
-- --         for i, v in pairs(StretcherObject) do
-- --             if v.hash == GetEntityModel(entity) then
-- --                 LocalPlayer.state:set('AttachEntity', entity, true)
-- --                 Entity(entity).state:set('AttachEntity', LocalPlayer.state.playerName, true)
-- --                 AttachEntityToEntity(ped, entity, entity, v.position.x,  v.position.y,  v.position.z,
-- --                                                                     v.position.rx, v.position.ry, v.position.rz, 1, 1, 0, 0, 2, 1);
-- --                 break
-- --             end
-- --             if v.lowered.hash == GetEntityModel(entity) then
-- --                 LocalPlayer.state:set('AttachEntity', true, true)
-- --                 Entity(entity).state:set('AttachEntity', LocalPlayer.state.playerName, true)
-- --                 AttachEntityToEntity(ped, entity, entity, v.lowered.position.x, v.lowered.position.y, v.lowered.position.z,
-- --                                             v.lowered.position.rx, v.lowered.position.ry, v.lowered.position.rz, 1, 1, 0, 0, 2, 1);
-- --                 break
-- --             end
-- --         end
-- --     else
-- --         Entity(LocalPlayer.state.AttachEntity).state:set('AttachEntity', nil, true)
-- --         DetachEntity(PlayerPedId(), true, false);
-- --         LocalPlayer.state:set('AttachEntity', nil, true)

-- --         local coords = GetEntityCoords(PlayerPedId())
-- --         SetEntityCoords(PlayerPedId(), coords.x, coords.y+1, coords.z-GetEntityHeightAboveGround(PlayerPedId())-1)    
-- --     end
-- -- end

-- Citizen.CreateThread(function()
-- 	while true do
-- 		local Sleep = 10000

-- 		local ped = PlayerPedId()
-- 		local pedCoords = GetEntityCoords(ped)

--         local entity, coords = lib.getClosestObject(GetEntityCoords(PlayerPedId()), 3.0)
--         for i, v in pairs(StretcherObject) do
--             Sleep = 5
--             if not PlayerData.pickupObject then
--                 if DoesEntityExist(entity) then
--                     sleep = 5
--                     if v.hash == GetEntityModel(entity) then
--                         FreezeEntityPosition(entity, true)
--                         SetEntityCollision(entity, true)
--                         Draw3DText(coords+vector(0.0,0.0,1.0), 'Bam phim ~b~[E]~w~ de nam')
--                         if IsControlJustPressed(0, 38) then
--                             Sit(entity, v.position)
--                         end
--                     end

--                     if v.lowered.hash == GetEntityModel(entity) then
--                         FreezeEntityPosition(entity, true)
--                         SetEntityCollision(entity, true)
--                         Draw3DText(coords+vector(0.0,0.0,1.0), 'Bam phim ~b~[E]~w~ de nam')
--                         if IsControlJustPressed(0, 38) then
--                             Sit(entity, v.lowered.position)
--                         end
--                     end
--                 end
--             end
--         end

-- 		Citizen.Wait(Sleep)
-- 	end
-- end)

-- Sit = function(entity, position)
-- 	local closestPlayer, closestPlayerDist = lib.getClosestPlayer(GetEntityCoords(entity), 2)

-- 	if closestPlayer ~= nil and closestPlayerDist <= 1.5 then
-- 		if IsEntityPlayingAnim(GetPlayerPed(closestPlayer), 'missfinale_c2leadinoutfin_c_int', '_leadin_loop2_lester', 3) then
-- 			print("Somebody is already using the wheelchair!")
-- 			return
-- 		end
-- 	end

--     AttachEntityToEntity(PlayerPedId(), entity, 0, position.x,  position.y,  position.z, position.rx, position.ry, position.rz, 1, 1, 0, 0, 2, 1);

--     local dict, anim = 'anim@gangops@morgue@table@', 'body_search'
--     lib.requestAnimDict(dict, 500)
--     TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 0, 0, true, true, true)

-- 	while IsEntityAttachedToEntity(PlayerPedId(), entity) do
-- 		Citizen.Wait(5)

-- 		if IsPedDeadOrDying(PlayerPedId()) then
-- 			DetachEntity(PlayerPedId(), true, true)
-- 		end

-- 		if not IsEntityPlayingAnim(PlayerPedId(), dict, anim, 1) then
--             TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 0, 0, false, false, false)
-- 		end

-- 		if IsControlJustPressed(0, 76) then
-- 			DetachEntity(PlayerPedId(), true, true)
-- 			local x, y, z = table.unpack(GetEntityCoords(entity) + GetEntityForwardVector(entity) * - 0.7)
-- 			SetEntityCoords(PlayerPedId(), x,y,z)
-- 		end
-- 	end
-- end

-- -- PickUp = function(wheelchairObject)
-- -- 	local closestPlayer, closestPlayerDist = GetClosestPlayer()

-- -- 	if closestPlayer ~= nil and closestPlayerDist <= 1.5 then
-- -- 		if IsEntityPlayingAnim(GetPlayerPed(closestPlayer), 'anim@heists@box_carry@', 'idle', 3) then
-- -- 			ShowNotification("Somebody is already driving the wheelchair!")
-- -- 			return
-- -- 		end
-- -- 	end

-- -- 	NetworkRequestControlOfEntity(wheelchairObject)

-- -- 	LoadAnim("anim@heists@box_carry@")

-- -- 	AttachEntityToEntity(wheelchairObject, PlayerPedId(), GetPedBoneIndex(PlayerPedId(),  28422), -0.00, -0.3, -0.73, 195.0, 180.0, 180.0, 0.0, false, false, true, false, 2, true)

-- -- 	while IsEntityAttachedToEntity(wheelchairObject, PlayerPedId()) do
-- -- 		Citizen.Wait(5)

-- -- 		if not IsEntityPlayingAnim(PlayerPedId(), 'anim@heists@box_carry@', 'idle', 3) then
-- -- 			TaskPlayAnim(PlayerPedId(), 'anim@heists@box_carry@', 'idle', 8.0, 8.0, -1, 50, 0, false, false, false)
-- -- 		end

-- -- 		if IsPedDeadOrDying(PlayerPedId()) then
-- -- 			DetachEntity(wheelchairObject, true, true)
-- -- 		end

-- -- 		if IsControlJustPressed(0, 76) then
-- -- 			DetachEntity(wheelchairObject, true, true)
-- --             ClearPedTasksImmediately(PlayerPedId())
-- -- 		end
-- -- 	end

-- -- 	StopAnimTask(PlayerPedId(), 'anim@heists@box_carry@', 'idle', 1.0)
-- -- end

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 10000
--         if PlayerData.pickUp then
--             Sleep = 5
--             if GetVehiclePedIsTryingToEnter(PlayerPedId()) > 0 then
--                 exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể lên phương tiên', 'Bạn cần buông tay khỏi Stretcher trước khi lên bất kì phương tiện xung quanh.')
--                 Sleep = 3000
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 5000
--         if PlayerData.pickUp then
--             Sleep = 5
--             local playerCoords = GetEntityCoords(PlayerPedId())
--             if GetVehiclePedIsTryingToEnter(PlayerPedId()) > 0 then
--                 SetEntityCoords(PlayerPedId(), playerCoords.x, playerCoords.y, playerCoords.z-1.0)
--             end
-- 		end
--         Citizen.Wait(Sleep)
--     end
-- end)