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
        local Sleep = 1
        if RiotShield then
            if GetVehiclePedIsTryingToEnter(PlayerPedId()) > 0 then
                exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể lên phương tiên', 'Bạn cần cất Police Shield vào trước khi lên bất kì phương tiện xung quanh.')
                Sleep = 3000
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if RiotShield then
		    local ped = PlayerPedId()
            SetPlayerMayNotEnterAnyVehicle(ped)

            local dict, clip = "anim@holding_side_vest", 'holding_side_vest_clip'

            local playerCoords = GetEntityCoords(PlayerPedId())
            if GetVehiclePedIsTryingToEnter(PlayerPedId()) > 0 then
                SetEntityCoords(PlayerPedId(), playerCoords.x, playerCoords.y, playerCoords.z-1.0)
            end

            RequestAnimDict(dict)
            while not HasAnimDictLoaded(dict) do Citizen.Wait(1) end
            if not IsEntityPlayingAnim(PlayerPedId(), dict, clip, 1) then
                TaskPlayAnim(PlayerPedId(), dict, clip, 8.0, 8.0, -1, 51, 1, false, false, false)
                Wait(1000)
            end
            DisableControlAction(0,25,true) -- Disable right click
			DisableControlAction(1,25,true) -- Disable right click
            if IsPlayerFreeAiming(PlayerId()) then
                if not IsEntityPlayingAnim(PlayerPedId(), dict, clip, 1) then
                    TaskPlayAnim(PlayerPedId(), dict, clip, 8.0, 8.0, -1, 51, 1, false, false, false)
                end
                Wait(1000)
            end
		end
    end
end)