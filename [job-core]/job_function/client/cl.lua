

function SetPlayerJob(source, jobSide, jobName)
    if jobSide == 'main' or jobSide == 'side' then

        if jobSide == 'main' then
            LocalPlayer.state:set('mainJob', jobName, true)
        elseif jobSide == 'side' then
            LocalPlayer.state:set('sideJob', jobName, true)
        end

        TriggerServerEvent('jobCore:server:SetPlayerJob', source, jobName, jobSide)
    else
        print('ERROR 001: Lỗi dữ liệu không tìm thấy Job-Side, hãy báo lại Developer nếu gặp vấn đề nhận công việc.')
    end
end

RegisterNetEvent('jobCore:client:UpdateStateBag', function(main, side)
    LocalPlayer.state:set('mainJob', main, true)
    LocalPlayer.state:set('sideJob', side, true)
end)

-- function GetPlayerJob(source, jobSide)
--     local jobName = 'Không có'
--     ESX.TriggerServerCallback('jobCore:server:GetPlayerJob', function(cb)
--         jobName = cb
--     end, jobSide)
--     Wait(200)
--     return jobName
-- end

RegisterCommand('takecrate', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    local mainJob = Player(playerId).state.mainJob
    local sideJob = Player(playerId).state.sideJob

    -- if sideJob == 'Go Postal' or exports.gopostal.GetGoPostalStatus() then
    --     -- print('Take Crate of Go Postal #1')
    --     TriggerEvent('goPostal:client:TakeCrate', playerId)
    -- end

    if mainJob == 'Trucker' or LocalPlayer.state.TruckOrderPoint then
        -- print('Take Crate of Trucker #1')
        if LocalPlayer.state.VehicleInteract then
            if LocalPlayer.state.VehicleInteract > 0 then
                return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 5000, 'error', 'Thao tác quá nhanh!', ('Bạn cần phải chờ %s giây nữa mới có thể tiếp tục lấy thùng hàng.'):format(LocalPlayer.state.VehicleInteract)) 
            end
        end
        TriggerEvent('trucking:client:TakeCrate', playerId)
    end

    -- print('Take Crate of Black Market #1')
    TriggerEvent('BlackMarket:client:TakeCrate')
end)

RegisterCommand('placecrate', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    local mainJob = Player(playerId).state.mainJob
    local sideJob = Player(playerId).state.sideJob

    -- if sideJob == 'Go Postal' and exports.gopostal.GetGoPostalStatus() then
    --     -- print('Place Crate of Go Postal #2')
    --     TriggerEvent('goPostal:client:PlaceCrate', playerId)
    -- end
    if mainJob == 'Trucker' and LocalPlayer.state.TruckOrderPoint then
        -- print('Place Crate of Trucker #2')
        if LocalPlayer.state.VehicleInteract then
            if LocalPlayer.state.VehicleInteract > 0 then
                return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 5000, 'error', 'Thao tác quá nhanh!', ('Bạn cần phải chờ %s giây nữa mới có thể tiếp tục chất thùng hàng.'):format(LocalPlayer.state.VehicleInteract)) 
            end
        end
        TriggerEvent('trucking:client:PlaceCrate', playerId)
    else
        -- print('Place Crate of Black Market #2')
        TriggerEvent('BlackMarket:client:PlaceCrate')
    end
end)


RegisterKeyMapping("takecrate", "Crate: Take", "keyboard", 'E')
RegisterKeyMapping("placecrate", "Crate: Place", "keyboard", 'E')
RegisterKeyMapping("sellcrate", "Crate: Sell", "keyboard", 'E')
RegisterKeyMapping("buycrate", "Crate: Buy", "keyboard", 'E')

RegisterCommand('buycrate', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    local mainJob = Player(playerId).state.mainJob

    if mainJob == 'Trucker' and LocalPlayer.state.TruckOrderPoint then
        if LocalPlayer.state.SupplyInteract then
            if LocalPlayer.state.SupplyInteract > 0 then
                return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 5000, 'error', 'Thao tác quá nhanh!', ('Bạn cần phải chờ %s giây nữa mới có thể tiếp tục mua thùng hàng.'):format(LocalPlayer.state.SupplyInteract)) 
            end
        end
        TriggerEvent('trucking:client:BuyCrate', playerId)
    end
end)

RegisterCommand('sellcrate', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    local mainJob = Player(playerId).state.mainJob

    if mainJob == 'Trucker' and LocalPlayer.state.TruckOrderPoint then
        if LocalPlayer.state.SupplyInteract then
            if LocalPlayer.state.SupplyInteract > 0 then
                return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 5000, 'error', 'Thao tác quá nhanh!', ('Bạn cần phải chờ %s giây nữa mới có thể tiếp tục bán thùng hàng.'):format(LocalPlayer.state.SupplyInteract)) 
            end
        end
        TriggerEvent('trucking:client:SellCrate', playerId)
    end
end)