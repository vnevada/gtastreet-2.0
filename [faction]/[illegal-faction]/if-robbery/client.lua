local v = exports.core_function

function GetPlayerInDirection(playerPed, dist)
    local playerCoords = GetEntityCoords(playerPed)
    local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, dist, 0.0)
    local rayHandle = CastRayPointToPoint(playerCoords, inDirection, 10, playerPed, 0)
	local a, b, c, d, results = GetRaycastResult(rayHandle)
    local player = ESX.Game.GetPlayers()
    for i = 1, #player do
        if GetPlayerPed(player[i]) == results then
            return GetPlayerServerId(player[i])
        end
    end
end

RegisterCommand('lucsoat', function(source)
    local playerId = GetPlayerServerId(PlayerId())

    local targetId = GetPlayerInDirection(PlayerPedId(), 1.0)
    local targetPed = GetPlayerPed(GetPlayerFromServerId(targetId))
    
    if targetId == nil then
        local input = lib.inputDialog('Lục soát', {
            {type = 'number', label = 'Nhập ID người chơi', description = 'Bấm phím [Home] để hiển thị ID của người chơi', icon = 'user'},
          })
        if not input then return end

        for i, pid in pairs(ESX.Game.GetPlayers()) do
            if GetPlayerServerId(pid) == input[1] then
                targetPed = GetPlayerPed(pid)
                local dist = #(GetEntityCoords(targetPed) - GetEntityCoords(PlayerPedId()))
                if dist < 3 then
                    targetId = GetPlayerServerId(pid)
                end
            end
        end
    end

    if targetId == GetPlayerServerId(PlayerId()) then return v:SendErrorMessage(playerId, 'Bạn ~r~không thể lục soát~w~ chính mình.') end
    if targetId == nil then return v:SendErrorMessage(playerId, '~r~Không thể xác định được~w~ đối tương ở gần bạn để có thể lục soát.') end

    if lib.progressBar({
        duration = 10000,
        label = 'Đang tiến hành lục soát',
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
        },
    }) then
        if IsEntityPlayingAnim(targetPed, "missminuteman_1ig_2", "handsup_base", 3) == 1
            or Player(targetId).state.isInjured or Player(targetId).state.isDead or Player(targetId).state.isHelpup then
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("if-robbery:server:SendRequestRob", playerId, targetId, true)
            else TriggerServerEvent("if-robbery:server:SendRequestRob", playerId, targetId, true)
            end
        else
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("if-robbery:server:SendRequestRob", playerId, targetId, false)
            else TriggerServerEvent("if-robbery:server:SendRequestRob", playerId, targetId, false)
            end
        end
    end
end)

RegisterNetEvent('if-robbery:client:SendRequestRob', function(targetId, targetName, robberyBy, robberyName)
    v:SendClientMessage(targetId, 255, 255, 255, ('~y~Roberry~s~: Bạn nhận được lời để nghị kiểm tra túi đồ (%s).'):format(robberyBy))
    v:SendClientMessage(robberyBy, 255, 255, 255, ('~y~Roberry~s~: Bạn đã gửi yêu cầu kiểm tra túi đồ (%s).'):format(targetId))

    local elements = {
        head = {'Yêu cầu kiểm tra túi đồ từ #' .. robberyBy},
        rows = {}
    }
    table.insert(elements.rows, {
        data = {},
        cols = {
            '{{Đồng ý|button_accept}} {{Từ chối|button_denied}}',
        }
    })
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'if_request_robbery', elements, function(data, menu)
        if data.value == 'button_accept' then
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent('if-robbery:server:AcceptRequestRob', targetId, robberyBy)
            else TriggerServerEvent('if-robbery:server:AcceptRequestRob', targetId, robberyBy)
            end
            LocalPlayer.state:set('isRansack', true, true)

            if not LocalPlayer.state.isInjured and not LocalPlayer.state.isDead and not LocalPlayer.state.isHelpup then
                ExecuteCommand('e handsup')
            end
            menu.close()
        elseif data.value == 'button_denied' then
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent('if-robbery:server:DeniedRequestRob', targetId, robberyBy)
            else TriggerServerEvent('if-robbery:server:DeniedRequestRob', targetId, robberyBy)
            end
            menu.close()
        end
    end, function(data, menu)
        menu.close()
    end) 
end)

RegisterNetEvent('if-robbery:client:AcceptRequestRob', function(targetId, targetName, robberyBy, robberyName)
    ExecuteCommand(('ame dang kiem tra tui do cua %s.'):format(targetName))
    LocalPlayer.state:set('Ransack', targetId, true)
    v:SendClientMessage(targetId, 255, 255, 255, ('~y~[%s]~s~ đang tiến hành kiểm tra túi đồ của bạn.'):format(robberyBy))
end)

RegisterNetEvent('if-robbery:client:DeniedRequestRob', function(targetId, targetName, robberyBy, robberyName)
    v:SendClientMessage(robberyBy, 255, 255, 255, ('~y~[%s]~s~ đã từ chối yêu cầu kiểm tra túi đồ.'):format(targetId))
end)

RegisterNetEvent('if-robbery:client:CancelRansack', function()
    LocalPlayer.state:set('isRansack', false, true)
    ClearPedSecondaryTask(PlayerPedId())
    exports.ox_inventory:closeInventory()
end)

-- RegisterCommand('rob', function(source)
--     if not LocalPlayer.state.isRansack then
--         LocalPlayer.state:set('isRansack', true, true)
--     else
--         LocalPlayer.state:set('isRansack', false, true)
--     end
-- end)


Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        
        if LocalPlayer.state.Ransack then
            local tCoords = GetEntityCoords(GetPlayerPed(GetPlayerFromServerId(LocalPlayer.state.Ransack)))
            local pCoords = GetEntityCoords(PlayerPedId())
            
            if #(tCoords - pCoords) > 10 then
                TriggerServerEvent('if-robbery:server:CancelRansack', LocalPlayer.state.Ransack)
                LocalPlayer.state:set('Ransack', false, true)
                ClearPedSecondaryTask(PlayerPedId())
                exports.ox_inventory:closeInventory()
                Sleep = 0
            end
            Sleep = 1000
        end
        Citizen.Wait(Sleep)
    end
end)