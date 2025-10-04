local v = exports.core_function
local breaking = false
local timing = 0

local blips = {
    data = nil,
    coords = vector3(981.777, -3044.072, 6.380)
}
Citizen.CreateThread(function()
    blips.data = AddBlipForCoord(blips.coords)
    SetBlipSprite(blips.data, 677)
    SetBlipDisplay(blips.data, 4)
    SetBlipScale(blips.data, 0.8)
    SetBlipColour(blips.data, 6)
    SetBlipAsShortRange(blips.data, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("~r~Container Robbery")
    EndTextCommandSetBlipName(blips.data)
end)

RegisterKeyMapping('robcnt', 'Pha khoa Container', 'keyboard', 'E')

RegisterCommand('robcnt', function(source)
    StartBreakin(false)
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if breaking then
            local invOpen = LocalPlayer.state.invOpen
            if invOpen then exports.ox_inventory:closeInventory() end
        end
    end
end)


function StartBreakin(item)
    exports.ox_inventory:closeInventory()
    local response = lib.callback.await('ContainerRobbery:server:GetData')
    local playerCoords = GetEntityCoords(PlayerPedId())
    local count = false
    for i = 1, #response.zone do
        for _, v in pairs(response.zone[i]) do
            if response.currentZone == v.zone then
                local dist = #(playerCoords - v.coords)
                if dist < 0.5 then
                    if not v.status then
                        local returnPlayerId, returnPed, returnCoords = lib.getClosestPlayer(v.coords, 1.0, false)
                        if returnPlayerId or returnPed or returnCoords then
                            exports.core_function:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Đang có người bẻ khóa thùng này (#1).')
                        else
                            count = true
                            breaking = true
                            TriggerEvent('ContainerRobbery:client:CooldownTiming')
                            FreezeEntityPosition(PlayerPedId(), true)
                            ExecuteCommand('e mechanic1')
                            local success = false
                            if item then
                                success = exports['rm_minigames']:timedAction(3)
                            else
                                success = exports["t3_lockpick"]:startLockpick('lockpick', 2, 10)
                            end
                            breaking = false
                            if success then
                                SetEntityHeading(PlayerPedId(), v.heading)
                                if lib.progressBar({
                                    duration = 5000,
                                    label = 'Đang bẻ khóa Container',
                                    useWhileDead = false,
                                    canCancel = true,
                                    disable = {
                                        move = true,
                                        car = true,
                                    },
                                    anim = {
                                        dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
                                        clip = 'machinic_loop_mechandplayer'
                                    },
                                }) then
                                    exports.core_function:Notify(GetPlayerServerId(PlayerId()), 10000, 'success', 'Phá khóa thành công', 'Bạn đã phá khóa thành công, bây giờ hãy bấm E để mở thùng Container.')
                                    
                                    if GetConvar('fiveguard_enable', 'true') == 'true' then
                                        exports["fiveguard"]:ExecuteServerEvent("ContainerRobbery:server:Status", 'complete', _)
                                    else TriggerServerEvent("ContainerRobbery:server:Status", 'complete', _)
                                    end
                                end
                                FreezeEntityPosition(PlayerPedId(), false)
                            else
                                FreezeEntityPosition(PlayerPedId(), false)
                                if timing > 10 then
                                    -- if GetConvar('fiveguard_enable', 'true') == 'true' then
                                    --     exports["fiveguard"]:ExecuteServerEvent("ContainerRobbery:server:Status", 'fail', i)
                                    -- else TriggerServerEvent("ContainerRobbery:server:Status", 'fail', i)
                                    -- end

                                    local coords = GetEntityCoords(PlayerPedId())
                                    local substreet = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
                                    local streetname = GetStreetNameFromHashKey(substreet)
                                    local id = GetPlayerServerId(PlayerId())
                                    local text = ('Có 1 vụ phá khóa thùng Container tại %s.'):format(streetname)
                                    local panic = true
                                    TriggerServerEvent('Opto_dispatch:Server:SendAlert', 'police', 'Container Lockpick', text, coords, panic, id)

                                    ExecuteCommand('ame da pha khoa that bai...')
                                end
                                timing = 0
                            end
                        end
                    else
                        if v.stash then
                            exports.ox_inventory:openInventory('stash', {id = v.stash})
                        else
                            if GetConvar('fiveguard_enable', 'true') == 'true' then
                                exports["fiveguard"]:ExecuteServerEvent("ContainerRobbery:server:RegisterStash", _)
                            else TriggerServerEvent("ContainerRobbery:server:RegisterStash", _)
                            end
                        end
                    end
                end
            else
                local dist = #(playerCoords - v.coords)
                if dist < 0.5 then
                    exports.core_function:Notify(GetPlayerServerId(PlayerId()), 5000, 'error', 'Phá khóa thất bại', 'Không thể phá khóa thùng Container này!') 
                    Wait(1000)
                end
            end
        end
    end
    return count
end

RegisterNetEvent('ContainerRobbery:client:CooldownTiming', function()
    timing = 1
    while true do
        Wait(1000)
        if timing > 0 then
            timing = timing + 1
        end
    end
end)

RegisterNetEvent('ContainerRobbery:client:SendClientMessage', function(message)
    exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, message)
end)

RegisterCommand('crset', function(source, args)
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent("ContainerRobbery:server:RestartZone", tonumber(args[1]))
    else TriggerServerEvent("ContainerRobbery:server:RestartZone", tonumber(args[1]))
    end
end)

exports('lockpick', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
            if data.metadata.durability < 1 then return exports.core_function:SendErrorMessage(cache.serverId, 'Lockpick của bạn ~r~đã hư~w~, bạn không thể sử dụng.') end
			local boolen = StartBreakin(true)

            if boolen == false then
                if GetConvar('fiveguard_enable', 'true') == 'true' then
                    exports["fiveguard"]:ExecuteServerEvent("ContainerRobbery:server:UpdateDurability", data.slot, data.metadata.durability)
                else TriggerServerEvent("ContainerRobbery:server:UpdateDurability", data.slot, data.metadata.durability)
                end
            end

		end
	end)
end)