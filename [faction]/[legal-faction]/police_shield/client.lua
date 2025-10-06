local RiotShield = false
local riotModel2 = "lspd_ballistic_shieldoff_d"
local riot_net = nil

---------------------------------------------------------------------------
-- Toggling Riot2 --
---------------------------------------------------------------------------
RegisterNetEvent("Riot:ToggleBalRiot")
AddEventHandler("Riot:ToggleBalRiot", function()
    if not RiotShield then
        if lib.progressBar({
            duration = 2000,
            label = 'Đang lấy Shield',
            useWhileDead = false,
            canCancel = true,
        }) then
            RequestModel(GetHashKey(riotModel2))
            while not HasModelLoaded(GetHashKey(riotModel2)) do
                Citizen.Wait(100)
            end

            local plyCoords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(PlayerId()), 0.0, 0.0, -5.0)
            local riotspawned2 = CreateObject(GetHashKey(riotModel2), plyCoords.x, plyCoords.y, plyCoords.z, 1, 1, 1)
            Citizen.Wait(200)
            local netid = ObjToNet(riotspawned2)

            SetNetworkIdExistsOnAllMachines(netid, true)
            NetworkSetNetworkIdDynamic(netid, true)
            SetNetworkIdCanMigrate(netid, false)
            AttachEntityToEntity(riotspawned2, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 45509), -0.1, 0.3, 0.25, 3.0, 121.0, -147.0, 1, 1, 1, 1, 0, 1)
            riot_net = netid
            RiotShield = true
        else end
    else
        if lib.progressBar({
            duration = 2000,
            label = 'Đang cất Shield',
            useWhileDead = false,
            canCancel = true,
        }) then
            ClearPedSecondaryTask(GetPlayerPed(PlayerId()))
            DetachEntity(NetToObj(riot_net), 1, 1)
            DeleteEntity(NetToObj(riot_net))
            riot_net = nil
            RiotShield = false
        else end
	end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if RiotShield then
            if GetVehiclePedIsTryingToEnter(PlayerPedId()) > 0 then
                exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể lên phương tiên', 'Bạn cần cất Police Shield vào trước khi lên bất kì phương tiện xung quanh.')
                Sleep = 3000
            end
        end
        Citizen.Wait(Sleep)
    end
end)

CreateThread(function()
    local dict, clip = "anim@holding_side_vest", "holding_side_vest_clip"

    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(10)
    end

    while true do
        local sleep = 2000 

        if RiotShield then
            sleep = 0 
            local ped = PlayerPedId()

            SetPlayerMayNotEnterAnyVehicle(ped)

            local veh = GetVehiclePedIsTryingToEnter(ped)
            if veh > 0 then
                local coords = GetEntityCoords(ped)
                SetEntityCoords(ped, coords.x, coords.y, coords.z - 1.0)
            end

            if not IsEntityPlayingAnim(ped, dict, clip, 1) then
                TaskPlayAnim(ped, dict, clip, 8.0, 8.0, -1, 51, 1, false, false, false)
            end

            DisableControlAction(0, 25, true) 
            DisableControlAction(1, 25, true)

            if IsPlayerFreeAiming(PlayerId()) then
                if not IsEntityPlayingAnim(ped, dict, clip, 1) then
                    TaskPlayAnim(ped, dict, clip, 8.0, 8.0, -1, 51, 1, false, false, false)
                end
            end
        end
        Wait(sleep)
    end
end)
