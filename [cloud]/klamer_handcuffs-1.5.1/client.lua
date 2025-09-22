local timer = 0
local setInVehicle = false

ESX = exports["es_extended"]:getSharedObject()
local ox_target = exports.ox_target







RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
end)



RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    ESX.PlayerData.job = job
end)
local hand_up = false
local can_use = true
if Config.HandsUp then
    RegisterCommand('_handsup',function()
        if can_use then
            if hand_up == false then
                can_use = false
                local dict = 'random@mugging3'
                RequestAnimDict(dict)
                while not HasAnimDictLoaded(dict) do
                    Citizen.Wait(10)
                end
                TaskPlayAnim(PlayerPedId(), dict, 'handsup_standing_base', 8.0, -8, .01, 49, 0, 0, 0, 0)
                hand_up = true
                Citizen.Wait(1000)
                can_use = true
            else
                can_use = false
                hand_up = false
                ClearPedTasks(PlayerPedId())
                Citizen.Wait(1000)
                can_use = true
            end
        end
    end)

    RegisterKeyMapping("_handsup", "raise your hand", "keyboard",Config.HandsUp_key)
end



local function drawTxt(text,x,y,scale,r,g,b,a)
    SetTextFont(0)
    SetTextProportional(1)
    SetTextScale(0.0, scale)
    SetTextColour(r,g,b,a)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x,y)
end


RegisterNetEvent("esx:setJob", function(PlayerJob)
    PlayerData.job.name = PlayerJob.name
    PlayerData.job.grade = PlayerJob.grade
end)



local text_loop = false
-- exports['qtarget']:Player({
--     options = {
--         {
--             icon = "fa-solid fa-handcuffs",
--             label = "cuff",
--             item = Config.req_items['handcuff'],
--             event = 'zakajdankuj',
--             canInteract = function(entity)
--                 if IsPedAPlayer(entity) then
--                     local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                     local isDead = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_isDead
--                     if Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.handCuff then
--                         return false
--                     end
--                     if not Player(target).state.handCuff then
--                         return true
--                     else
--                         return false
--                     end
--                 end
--             end
--         },
--         {
--             icon = "fa-solid fa-handcuffs",
--             label = "uncuff",
--             item = Config.req_items['handcuff'],
--             action = function(entity)
--                 local playerPed = PlayerPedId()
--                 local isDead = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_isDead
--                 if IsEntityPlayingAnim(entity, "mp_arresting", "idle", 3) or isDead then
--                     local playerheading = GetEntityHeading(playerPed)
--                     local playerlocation = GetEntityForwardVector(playerPed)
--                     local coords = GetEntityCoords(playerPed)
--                     TriggerServerEvent("klamer_handcuffs:uncuffPlayer", GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)), playerheading, coords, playerlocation)
--                 else
--                     Klamer_notify("This player is not handcuffed")
--                 end
--             end,
--             canInteract = function(entity)
--                 if IsPedAPlayer(entity) then
--                     local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                     local isDead = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_isDead
--                     if Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.handCuff or isDead then
--                         return false
--                     end
--                     if Player(target).state.handCuff then
--                         return true
--                     else
--                         return false
--                     end
--                 end
--             end
--         },
       
--         {
--             icon = "fa-solid fa-people-robbery",
--             label = "Search",
--             item = Config.req_items['handcuff'],
--             action = function(entity)
--                 local playerPed = PlayerPedId()
--                 local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff
--                 if target then
--                     TriggerServerEvent("klamer_handcuffs:searchInventory", GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)))
--                 else
--                     Klamer_notify("you can only search a player when he is handcuffed or dead")
--                 end
--             end,
--             canInteract = function(entity)
--                 if IsPedAPlayer(entity) then
--                     if Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.handCuff then
--                         return false
--                     end
--                     local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff
--                     if target then
--                         return true
--                     else
--                         return false
--                     end
--                 end
--             end
--         },
--         {
--             icon = "fa-solid fa-person-walking",
--             label = "Move",
--            -- item = "handcuffs",
--             action = function(entity)
--                 local playerPed = PlayerPedId()

--                 local entityIsDragged = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerIsDragged
--                 local entityDraggingSomeone = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerDraggingSomeone
--                 local playerDraggingSomeone = LocalPlayer.state.klamer_PlayerDraggingSomeone
--                 if (not entityIsDragged and not entityDraggingSomeone and not playerDraggingSomeone and not target) then
--                     TriggerServerEvent("klamer_handcuffs:dragPlayer", GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)))
--                     text_loop = true
--                     Move_3D_text_loop()
--                 else
--                     Klamer_notify("you can't move a player!")
--                 end
                
--             end,
--             canInteract = function(entity)
--                 if IsPedAPlayer(entity) then
--                     local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff

--                     local entityIsDragged = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerIsDragged
--                     local entityDraggingSomeone = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerDraggingSomeone
--                     local playerDraggingSomeone = LocalPlayer.state.klamer_PlayerDraggingSomeone
--                     if (target and not entityIsDragged and not entityDraggingSomeone and not playerDraggingSomeone) then
--                         return true
--                     else
--                         return false
--                     end
--                 end
--             end
--         },
--         {
--             icon = "fa-solid fa-person-walking",
--             label = "put the player away",
--             action = function(entity)
--                 local playerPed = PlayerPedId()
--                 text_loop = false
--                 if ESX.PlayerData.job.name == "police" then
--                     TriggerServerEvent("klamer_handcuffs:unDragPlayer", GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)))
--                 else
--                     Klamer_notify("You can't let go of a player!")
--                 end
--             end,
--             canInteract = function(entity)
--                 if IsPedAPlayer(entity) then
--                     local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerIsDragged
--                     local playerState = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.klamer_PlayerDraggingSomeone
--                     if target and playerState then
--                         return true
--                     else
--                         return false
--                     end
--                 end
--             end
--         },
--         {
--             icon = "fa-solid fa-handcuffs",
--             label = "uncuff (lockpick)",
--             item = Config.req_items['lockpick'],
--             action = function(entity)
--                 local playerPed = PlayerPedId()
--                 local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerIsDragged
--                 local isCuffed = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff
--                 local playerState = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.klamer_PlayerDraggingSomeone
--                 local isCuffed2 = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.handCuff
--                 if not playerState and not target and isCuffed and not isCuffed2 then
--                     local success = lib.skillCheck({'medium', 'medium', 'hard'}, {'w', 'a', 's', 'd'})

--                     if success then
--                         local playerheading = GetEntityHeading(playerPed)
--                         local playerlocation = GetEntityForwardVector(playerPed)
--                         local coords = GetEntityCoords(playerPed)
--                         TriggerServerEvent("klamer_handcuffs:uncuffPlayer", GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)), playerheading, coords, playerlocation)
--                     else
--                         local ___klamer = math.random(1,2)
--                         if ___klamer == 1 then
--                             Klamer_notify("You broke the lockpick")
--                             TriggerServerEvent("klamer_handcuffs:lockpickDelete")
--                         end
--                     end
--                 else
--                     Klamer_notify("you can't break the handcuffs")
--                 end
--             end,
--             canInteract = function(entity)
--                 if IsPedAPlayer(entity) then
--                     local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerIsDragged
--                     local isCuffed = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff
--                     local playerState = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.klamer_PlayerDraggingSomeone
--                     local isCuffed2 = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.handCuff
--                     if not playerState and not target and isCuffed and not isCuffed2 then
--                         return true
--                     else
--                         return false
--                     end
--                 end
--             end
--         },
--         {
--             icon = "fa-solid fa-car-rear",
--             label = "Put in the vehicle",
--             action = function(entity)
--                 local playerPed = PlayerPedId()
--                 local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerIsDragged
--                 local playerState = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.klamer_PlayerDraggingSomeone
--                 local cuffed = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff
--                 local isDead = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_isDead

--                 if (cuffed or isDead) and not target and not playerState then
--                     local vehicle, distance = ESX.Game.GetClosestVehicle(GetEntityCoords(PlayerPedId()))

--                     if GetVehicleDoorLockStatus(vehicle) == 4 then
--                         Klamer_notify("This vehicle is closed!")
--                         return
--                     end

--                     if not DoesEntityExist(vehicle) then
--                         Klamer_notify("There is no vehicle")
--                         return
--                     end

--                     if distance > 6.0 then
--                         Klamer_notify("The vehicle is too far away")
--                         return
--                     end

--                     if not AreAnyVehicleSeatsFree(vehicle) then
--                         Klamer_notify("There is no room in this vehicle")
--                         return
--                     end

--                     local seats = GetVehicleModelNumberOfSeats(GetEntityModel(vehicle)) -- 4 sedan// 2 normalnie
                    
--                     if seats == 4 then
--                         for i = 1,2 do
--                             if IsVehicleSeatFree(vehicle,i) then
--                                 TriggerServerEvent("klamer_handcuffs:setPedIntoVehicle",GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)),tostring(vehicle),i)
--                                 return
--                             end
--                         end
--                     else
--                         if IsVehicleSeatFree(vehicle,0) then
--                             TriggerServerEvent("klamer_handcuffs:setPedIntoVehicle",GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)),tostring(vehicle),0)
--                             return
--                         end
--                     end
--                 else
--                     Klamer_notify("You cannot put a player in a vehicle")
--                 end
--             end,
--             canInteract = function(entity)
--                 if IsPedAPlayer(entity) then
--                     local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_PlayerIsDragged
--                     local playerState = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.klamer_PlayerDraggingSomeone
--                     local cuffed = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff
--                     if not target and not playerState and cuffed then
--                         return true
--                     else
--                         return false
--                     end
--                 end
--             end
--         },
--     },
--     distance = 4.0
-- })


-- exports['qtarget']:Vehicle({
--     options = {
--         {
--             icon = "fa-solid fa-car-rear",
--             label = "get the player out of the car",
--             action = function(vehicle)
--                 local getPed = 0
--                 if (GetVehicleDoorLockStatus(vehicle) == 4) then
--                     return
--                 end
--                 local seats = GetVehicleModelNumberOfSeats(GetEntityModel(vehicle)) -- 4 sedan// 2 normalnie
--                 for i = -1,seats do
--                     local ped = GetPedInVehicleSeat(vehicle,i)
--                     if ped ~= 0 then
--                         if IsPedAPlayer(ped) then
--                             local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped))).state.handCuff
--                             if target then
--                                 TriggerServerEvent("klamer_handcuffs:getPedFromVehicle", GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped)))
--                                 return
--                             end
--                         end
--                     end
--                 end
--             end,
--             canInteract = function(vehicle)
--                 if DoesEntityExist(vehicle) then
--                     if (GetVehicleDoorLockStatus(vehicle) == 4) then
--                         return false
--                     end
--                     local seats = GetVehicleModelNumberOfSeats(GetEntityModel(vehicle)) -- 4 sedan// 2 normalnie
--                     for i = -1,seats do
--                         local ped = GetPedInVehicleSeat(vehicle,i)
--                         if ped ~= 0 then
--                             if IsPedAPlayer(ped) then
--                                 local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped))).state.handCuff
--                                 if target then
--                                     return true
--                                 end
--                             end
--                         end
--                     end
--                     return false
--                 end
--             end
--         }
--     }
-- })


ox_target:addGlobalPlayer({
    {
        name = 'klamer_handcuff:cuff',
        icon = 'fas fa-handcuffs',
        label = 'Cuff Player',
        -- item = 'handcuff',
        onSelect = function(data)
            TriggerEvent('zakajdankuj', data)
        end,
        canInteract = function(entity)
            if IsPedAPlayer(entity) then
                local player = GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))
                local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
                local isDead = Player(target).state.klamer_isDead
                
                local count = exports.ox_inventory:Search('count', 'handcuff')
                if count <= 0 then
                    return false
                end

                if Player(player).state.handCuff then
                    return false
                end
                if not Player(target).state.handCuff then
                    return true
                else
                    return false
                end
            end
        end,
    },
    {
        name = 'klamer_handcuff:uncuff',
        icon = 'fas fa-unlock',
        label = 'Uncuff Player',
        item = 'handcuff',
        onSelect = function(data)
            local ped = PlayerPedId()
            local player = GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped))
            local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
            TriggerServerEvent("klamer_handcuffs:uncuffPlayer", target, GetEntityHeading(ped), GetEntityCoords(ped), GetEntityForwardVector(ped))
        end,
        canInteract = function(entity, distance, coords, name, bone)
            if IsPedAPlayer(entity) then
                local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))

                print("target " .. tostring(Player(target).state.handCuff))
                print("player " .. tostring(LocalPlayer.state.handCuff))


                if LocalPlayer.state.handCuff then return false end
                if Player(target).state.handCuff then return true end
            end
        end
    },
    {
        name = 'klamer_handcuff:search',
        icon = 'fas fa-search',
        label = 'Search Player',
        onSelect = function(data)
            local ped = PlayerPedId()
            local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
            local TargetState = Player(target)
            local stateCuffed = TargetState.state.handCuff

            if stateCuffed then
                TriggerServerEvent("klamer_handcuffs:searchInventory", target)
            else
                Klamer_notify("you can only search a player when he is handcuffed or dead")
            end
        end,
        canInteract = function(entity)
            if IsPedAPlayer(entity) then
                if Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))).state.handCuff then
                    return false
                end
                local target = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.handCuff
                if target then
                    return true
                else
                    return false
                end
            end
        end
    },
    -- {
    --     name = 'klamer_handcuff:drag',
    --     icon = 'fas fa-arrows-alt',
    --     label = 'Drag Player',
    --     onSelect = function(data)
    --         local targetPed = data.entity
    --         local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(targetPed))
    --         TriggerServerEvent('klamer_handcuffs:dragPlayer', target)
    --     end,
    --     canInteract = function(entity, distance, coords, name, bone)
    --         if IsPedAPlayer(entity) then
    --             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
    --             return Player(target).state.handCuff
    --                 and not Player(target).state.klamer_PlayerIsDragged
    --                 and not Player(target).state.klamer_PlayerDraggingSomeone
    --                 and not LocalPlayer.state.klamer_PlayerDraggingSomeone
    --         end
    --     end
    -- },
    -- {
    --     name = 'klamer_handcuff:undrag',
    --     icon = 'fas fa-times',
    --     label = 'Release Drag',
    --     onSelect = function(data)
    --         local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
    --         TriggerServerEvent("klamer_handcuffs:unDragPlayer", target)
    --     end,
    --     canInteract = function(entity, distance, coords, name, bone)
    --         if IsPedAPlayer(entity) then
    --             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
    --             return Player(target).state.klamer_PlayerIsDragged and LocalPlayer.state.klamer_PlayerDraggingSomeone
    --         end
    --     end
    -- },
}, { distance = 4.0 })

-- exports.ox_target:addGlobalPlayer({
--     {
--         name = 'klamer_handcuff:cuff',
--         icon = 'fa-solid fa-handcuffs',
--         label = 'Cuff',
--         items = Config.req_items['handcuff'],
--         onSelect = function(data)
--             local entity = data.entity
--             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--             TriggerServerEvent('zakajdankuj', target)
--         end,
--         canInteract = function(entity, distance, coords, name, bone)
--             if IsPedAPlayer(entity) then
--                 local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                 print('target id:', target, 'cuffed?', Player(target).state.handCuff)
                
--                 if LocalPlayer.state.handCuff then return false end
--                 return not Player(target).state.handCuff and not Player(target).state.klamer_isDead
--             end
--         end
--     },

--     -- Uncuff
--     {
--         name = 'klamer_handcuff:uncuff',
--         icon = 'fa-solid fa-handcuffs',
--         label = 'Uncuff',
--         items = Config.req_items['handcuff'],
--         onSelect = function(data)
--             local entity = data.entity
--             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--             local ped = PlayerPedId()
--             TriggerServerEvent("klamer_handcuffs:uncuffPlayer", target, GetEntityHeading(ped), GetEntityCoords(ped), GetEntityForwardVector(ped))
--         end,
--         canInteract = function(entity, distance, coords, name, bone)
--             if IsPedAPlayer(entity) then
--                 local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                 return Player(target).state.handCuff and not LocalPlayer.state.handCuff
--             end
--         end
--     },

--     -- Search
--     {
--         name = 'klamer_handcuff:search',
--         icon = 'fa-solid fa-people-robbery',
--         label = 'Search',
--         items = Config.req_items['handcuff'],
--         onSelect = function(data)
--             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
--             if Player(target).state.handCuff or Player(target).state.klamer_isDead then
--                 TriggerServerEvent("klamer_handcuffs:searchInventory", target)
--             else
--                 Klamer_notify("You can only search a player when cuffed or dead")
--             end
--         end,
--         canInteract = function(entity, distance, coords, name, bone)
--             if IsPedAPlayer(entity) then
--                 if LocalPlayer.state.handCuff then return false end
--                 local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                 return Player(target).state.handCuff or Player(target).state.klamer_isDead
--             end
--         end
--     },

--     -- Drag
--     {
--         name = 'klamer_handcuff:drag',
--         icon = 'fa-solid fa-person-walking',
--         label = 'Drag Player',
--         onSelect = function(data)
--             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
--             TriggerServerEvent("klamer_handcuffs:dragPlayer", target)
--         end,
--         canInteract = function(entity, distance, coords, name, bone)
--             if IsPedAPlayer(entity) then
--                 local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                 return Player(target).state.handCuff
--                     and not Player(target).state.klamer_PlayerIsDragged
--                     and not Player(target).state.klamer_PlayerDraggingSomeone
--                     and not LocalPlayer.state.klamer_PlayerDraggingSomeone
--             end
--         end
--     },

--     -- Release Drag
--     {
--         name = 'klamer_handcuff:undrag',
--         icon = 'fa-solid fa-person-walking',
--         label = 'Release Player',
--         onSelect = function(data)
--             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
--             TriggerServerEvent("klamer_handcuffs:unDragPlayer", target)
--         end,
--         canInteract = function(entity, distance, coords, name, bone)
--             if IsPedAPlayer(entity) then
--                 local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                 return Player(target).state.klamer_PlayerIsDragged and LocalPlayer.state.klamer_PlayerDraggingSomeone
--             end
--         end
--     },

--     -- Lockpick uncuff
--     {
--         name = 'klamer_handcuff:lockpick',
--         icon = 'fa-solid fa-handcuffs',
--         label = 'Uncuff (Lockpick)',
--         items = Config.req_items['lockpick'],
--         onSelect = function(data)
--             local ped = PlayerPedId()
--             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
--             if Player(target).state.handCuff and not LocalPlayer.state.handCuff then
--                 local success = lib.skillCheck({'medium','medium','hard'}, {'w','a','s','d'})
--                 if success then
--                     TriggerServerEvent("klamer_handcuffs:uncuffPlayer", target, GetEntityHeading(ped), GetEntityCoords(ped), GetEntityForwardVector(ped))
--                 else
--                     if math.random(1,2) == 1 then
--                         Klamer_notify("You broke the lockpick")
--                         TriggerServerEvent("klamer_handcuffs:lockpickDelete")
--                     end
--                 end
--             else
--                 Klamer_notify("You can't break the handcuffs")
--             end
--         end,
--         canInteract = function(entity, distance, coords, name, bone)
--             if IsPedAPlayer(entity) then
--                 local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                 return Player(target).state.handCuff and not LocalPlayer.state.handCuff
--             end
--         end
--     },

--     -- Put in vehicle
--     {
--         name = 'klamer_handcuff:putveh',
--         icon = 'fa-solid fa-car-rear',
--         label = 'Put in Vehicle',
--         onSelect = function(data)
--             local ped = PlayerPedId()
--             local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
--             local vehicle, distance = ESX.Game.GetClosestVehicle(GetEntityCoords(ped))
--             if not DoesEntityExist(vehicle) or distance > 6.0 then
--                 return Klamer_notify("No vehicle nearby")
--             end
--             if GetVehicleDoorLockStatus(vehicle) == 4 then
--                 return Klamer_notify("Vehicle is locked")
--             end
--             if not AreAnyVehicleSeatsFree(vehicle) then
--                 return Klamer_notify("Vehicle is full")
--             end
--             local seats = GetVehicleModelNumberOfSeats(GetEntityModel(vehicle))
--             if seats == 4 then
--                 for i = 1,2 do
--                     if IsVehicleSeatFree(vehicle,i) then
--                         return TriggerServerEvent("klamer_handcuffs:setPedIntoVehicle", target, tostring(vehicle), i)
--                     end
--                 end
--             elseif IsVehicleSeatFree(vehicle,0) then
--                 return TriggerServerEvent("klamer_handcuffs:setPedIntoVehicle", target, tostring(vehicle), 0)
--             end
--         end,
--         canInteract = function(entity, distance, coords, name, bone)
--             if IsPedAPlayer(entity) then
--                 local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
--                 return Player(target).state.handCuff and not Player(target).state.klamer_PlayerIsDragged
--             end
--         end
--     },
-- }, { distance = 4.0 })


-- Global Vehicle Interactions
exports.ox_target:addGlobalVehicle({
    {
        name = 'klamer_handcuff:getout',
        icon = 'fa-solid fa-car-rear',
        label = 'Get Player Out of Vehicle',
        onSelect = function(data)
            local vehicle = data.entity
            if not DoesEntityExist(vehicle) then return end
            if GetVehicleDoorLockStatus(vehicle) == 4 then return end

            local seats = GetVehicleModelNumberOfSeats(GetEntityModel(vehicle))
            for i = -1, seats do
                local ped = GetPedInVehicleSeat(vehicle, i)
                if ped ~= 0 and IsPedAPlayer(ped) then
                    local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped))
                    if Player(target).state.handCuff then
                        TriggerServerEvent("klamer_handcuffs:getPedFromVehicle", target)
                        return
                    end
                end
            end
        end,
        canInteract = function(entity, distance, coords, name, bone)
            if not DoesEntityExist(entity) then return false end
            if GetVehicleDoorLockStatus(entity) == 4 then return false end

            local seats = GetVehicleModelNumberOfSeats(GetEntityModel(entity))
            for i = -1, seats do
                local ped = GetPedInVehicleSeat(entity, i)
                if ped ~= 0 and IsPedAPlayer(ped) then
                    local target = GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped))
                    if Player(target).state.handCuff then
                        return true
                    end
                end
            end
            return false
        end
    }
})



local function loadAnimationDictonary(dictname)
	if not HasAnimDictLoaded(dictname) then
		RequestAnimDict(dictname) 
		while not HasAnimDictLoaded(dictname) do 
			Citizen.Wait(10)
		end
	end
end
local zakajdankowany = false

RegisterNetEvent("klamer_handcuffs:cuffMe", function(playerheading, playercoords, playerlocation, rope)
    local playerPed = PlayerPedId()

    if playerheading then
        local x,y,z = table.unpack(playercoords + playerlocation * 1.0)
        SetEntityCoords(playerPed, x, y, z)
        SetEntityHeading(playerPed, playerheading)
        Citizen.Wait(250)
        loadAnimationDictonary('mp_arrest_paired')
        TaskPlayAnim(playerPed, 'mp_arrest_paired', 'crook_p2_back_right', 8.0, -8, 3750 , 2, 0, 0, 0, 0)
        Citizen.Wait(3360)
        loadAnimationDictonary('mp_arresting')
        TaskPlayAnim(playerPed, 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)

        loadAnimationDictonary('mp_arresting')

        if not IsEntityPlayingAnim(playerPed, 'mp_arresting', 'idle', 3) then
            TaskPlayAnim(playerPed, 'mp_arresting', 'idle', 8.0, 1.0, -1, 49, 0.0, 0, 0, 0)
        end
        
        ESX.UI.Menu.CloseAll()

        SetCurrentPedWeapon(playerPed, 'WEAPON_UNARMED', true)
        DisablePlayerFiring(playerPed, true)
        SetEnableHandcuffs(playerPed, true)
        SetPedCanPlayGestureAnims(playerPed, false)
        zakajdankowany = true
        Main_loop_handcuffs()
    else
        loadAnimationDictonary('mp_arresting')
        if not IsEntityPlayingAnim(playerPed, 'mp_arresting', 'idle', 3) then
            TaskPlayAnim(playerPed, 'mp_arresting', 'idle', 8.0, 1.0, -1, 49, 0.0, 0, 0, 0)
        end
        ESX.UI.Menu.CloseAll()
        SetCurrentPedWeapon(playerPed, 'WEAPON_UNARMED', true)
        DisablePlayerFiring(playerPed, true)
        SetEnableHandcuffs(playerPed, true)
        zakajdankowany = true
        Main_loop_handcuffs()
        SetPedCanPlayGestureAnims(playerPed, false)
    end
    if rope then
        timer = 900
    end
end)





RegisterNetEvent("klamer_handcuffs:cuffHim", function(fastCuff)
    local playerPed = PlayerPedId()

    if fastCuff then
        Wait(250)
        loadAnimationDictonary('mp_arrest_paired')
	    TaskPlayAnim(playerPed, 'mp_arrest_paired', 'cop_p2_back_right', 8.0, -8,3750, 2, 0, 0, 0, 0)
    else
        local animationDictonary = "mp_arresting"
        local animationString = "a_uncuff"
        if (DoesEntityExist(playerPed) and not IsEntityDead(playerPed)) then
            loadAnimationDictonary(animationDictonary)
            if (IsEntityPlayingAnim(playerPed, animationDictonary, animationString, 8)) then
                TaskPlayAnim(playerPed, animationDictonary, "exit", 8.0, 3.0, 2000, 26, 1, 0, 0, 0)
            else
                TaskPlayAnim(playerPed, animationDictonary, animationString, 8.0, 3.0, 2000, 26, 1, 0, 0, 0)
            end
        end
    end
end)

RegisterNetEvent("klamer_handcuffs:uncuffMe", function(playerheading, playercoords, playerlocation)
    local playerPed = PlayerPedId()
    if not playerheading then
        ClearPedTasks(playerPed)
        ClearPedTasksImmediately(playerPed)
        SetEnableHandcuffs(playerPed, false)
        DisablePlayerFiring(playerPed, false)
        SetPedCanPlayGestureAnims(playerPed, true)
        FreezeEntityPosition(playerPed, false)
        timer = 0
        zakajdankowany = false
    else
        local x,y,z = table.unpack(playercoords + playerlocation * 1.0)
        SetEntityCoords(playerPed, x, y, z)
        SetEntityHeading(playerPed, playerheading)
        loadAnimationDictonary('mp_arresting')
        Citizen.Wait(250)
        TaskPlayAnim(playerPed, 'mp_arresting', 'b_uncuff', 8.0, -8,-1, 2, 0, 0, 0, 0)
        Citizen.Wait(2500)
        ClearPedTasks(playerPed)
        ClearPedTasksImmediately(playerPed)
        SetEnableHandcuffs(playerPed, false)
        DisablePlayerFiring(playerPed, false)
        SetPedCanPlayGestureAnims(playerPed, true)
        FreezeEntityPosition(playerPed, false)
        timer = 0
        zakajdankowany = false
    end
end)

RegisterNetEvent("klamer_handcuffs:uncuffMeAfterRevive", function()
    local playerPed = PlayerPedId()
    ClearPedTasks(playerPed)
    ClearPedTasksImmediately(playerPed)
    SetEnableHandcuffs(playerPed, false)
    DisablePlayerFiring(playerPed, false)
    SetPedCanPlayGestureAnims(playerPed, true)
    FreezeEntityPosition(playerPed, false)
    TriggerServerEvent("klamer_handcuffs:uncuffed")
end)

RegisterNetEvent("klamer_handcuffs:uncuffHim", function()
    local ped = PlayerPedId()
    loadAnimationDictonary('mp_arresting')
    Wait(250)
	TaskPlayAnim(ped, 'mp_arresting', 'a_uncuff', 8.0, -8,-1, 2, 0, 0, 0, 0)
	Wait(2500)
	ClearPedTasks(ped)
end)

RegisterNetEvent("klamer_handcuffs:dragMe", function(cop)
    local playerPed = PlayerPedId()
    FreezeEntityPosition(playerPed, true)
    AttachEntityToEntity(playerPed, GetPlayerPed(GetPlayerFromServerId(cop)), 11816, 0.54, 0.54, 0.0, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
end)

RegisterNetEvent("klamer_handcuffs:unDrag", function()
    local playerPed = PlayerPedId()
    DetachEntity(playerPed, true, false)
    FreezeEntityPosition(playerPed, false)
end)

RegisterNetEvent("klamer_handcuffs:setMeInVehicle", function(vehicle, seatIndex)
    local ped = PlayerPedId()
    local vehicle, distance = ESX.Game.GetClosestVehicle(GetEntityCoords(ped))
    if not DoesEntityExist(tonumber(vehicle)) then
        return
    end
    if distance > 10.0 then
        return
    end
    setInVehicle = true
    ClearPedTasksImmediately(ped)
    ClearPedTasksImmediately(ped)
    ClearPedTasksImmediately(ped)
    Wait(150)
    TaskEnterVehicle(ped,tonumber(vehicle),0,seatIndex,100,16,0)
    TaskWarpPedIntoVehicle(ped,tonumber(vehicle),seatIndex)
    Wait(500)
    setInVehicle = false
end)

RegisterNetEvent("klamer_handcuffs:leaveVehicle", function()
    local playerPed = PlayerPedId()
    if IsPedSittingInAnyVehicle(playerPed) then
        local vehicle = GetVehiclePedIsIn(playerPed, false)
        TaskLeaveVehicle(playerPed, vehicle, 16)
        ClearPedTasksImmediately(playerPed)
    end
end)

RegisterNetEvent("klamer_handcuffs:getInventory", function(target)
    exports["ox_inventory"]:openInventory("player", target)
end)

AddEventHandler("klamer_handcuffs:closeInventoryHook", function()
    local source = GetPlayerServerId(NetworkGetPlayerIndexFromPed(PlayerPedId()))
    if not Player(source).state.klamer_IsPlayerSearchingInventory then
        return
    end
    if Player(source).state.klamer_IsPlayerSearchingInventory ~= 0 then
        TriggerServerEvent("klamer_handcuffs:closeInventory")
    end
end)

RegisterNetEvent('klamer_notify_handcuff',function(text)
    Klamer_notify(text)
end)




AddEventHandler("zakajdankuj", function(entity)
    local playerPed = PlayerPedId()
    local entity = entity.entity
    local isDead = Player(GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))).state.klamer_isDead
    if Config.HandsUp then
        if (IsEntityPlayingAnim(entity, "random@mugging3", "handsup", 3) or isDead) then
            local playerheading = GetEntityHeading(playerPed)
            local playerlocation = GetEntityForwardVector(playerPed)
            local coords = GetEntityCoords(playerPed)
            TriggerServerEvent("klamer_handcuffs:cuffPlayer", GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)), playerheading, coords, playerlocation)
        else

            Klamer_notify('The person must raise their hands!')
        end
    else
        local playerheading = GetEntityHeading(playerPed)
        local playerlocation = GetEntityForwardVector(playerPed)
        local coords = GetEntityCoords(playerPed)
        TriggerServerEvent("klamer_handcuffs:cuffPlayer", GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity)), playerheading, coords, playerlocation)
    end
end)



function Klamer_notify(title, text, time, type)
    if not text then text = '' end
    if not time then time = 2500 end
    if not type then type = 'info' end
    if Config.Notify == 'okokNotify' then
        exports['okokNotify']:Alert(title, text, time, type)
    elseif Config.Notify == 'ox_lib' then
        lib.notify({title = title,description = text,type = type})    
    else
            --Here you can paste your custom notification
    end
end


function Move_3D_text_loop()
    while text_loop do
        Citizen.Wait(0)
        drawTxt("Press [E] to release the person",0.50,0.80,0.4,255,255,255,180)
        if IsControlJustPressed(0,38) then
            local attachedPed, dist = ESX.Game.GetClosestPlayer(GetEntityCoords(PlayerPedId()))
            attachedPed = GetPlayerPed(attachedPed)
            if attachedPed ~= 0 then
                DetachEntity(attachedPed, true, true)
                TriggerServerEvent("klamer_handcuffs:unDragPlayer", GetPlayerServerId(NetworkGetPlayerIndexFromPed(attachedPed)))
                text_loop = false
                break
            else
                TriggerServerEvent("klamer_handcuffs:unDragPlayer")
                text_loop = false
                break
            end
        end
    end
end

function Main_loop_handcuffs()
    while zakajdankowany do
        if Config.disable_vehicle then
            DisableControlAction(0,23,true)
            DisableControlAction(0,75,true)
        end
        DisableControlAction(0,24,true)
        DisableControlAction(0,140,true)
        DisableControlAction(0,25,true)
        if not IsEntityPlayingAnim(PlayerPedId(), "mp_arresting", "idle", 3) and not setInVehicle then
            TaskPlayAnim(PlayerPedId(), 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
        end
        if LocalPlayer.state.handCuff then
        else
            zakajdankowany = false
            break
        end
        Citizen.Wait(0)
    end
end