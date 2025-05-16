local v = exports.core_function
local Client = {}
local PlayerData = {
    status = false
}

RegisterNetEvent('AdvancedStash:client:ClosedStash', function()
    LocalPlayer.state:set('OpenStash', false, true)
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1

        if IsControlPressed(0, 38) then
            if LocalPlayer.state.OpenStash == nil or LocalPlayer.state.OpenStash == false then
                local response = lib.callback.await('AdvancedStash:server:GetStashes')

                local playerCoords = GetEntityCoords(PlayerPedId())
                for i, v in pairs(response) do
                    if v.stash and #(playerCoords - v.coords) < 1.7 then
                        Client.OpenStash(v.stash, v.business, v.password)
                        Wait(1000)
                    end
                end
            end
        end

        Citizen.Wait(Sleep)
    end
end)

Client.OpenStash = function(stash, business, password)
    local playerId      = GetPlayerServerId(PlayerId())
    local hasPassword   = false
    local checkPassword = false
    if password ~= 'none' and password then
        
        hasPassword = true
        local input = lib.inputDialog('Xác minh mật khẩu', {
            {type = 'input', password = true, label = 'Nhập mật khẩu bảo mật', required = true},
          })

        if not input then return end
        
        if password == input[1] then checkPassword = true 
        else checkPassword = false end
    end

    if hasPassword then
        if not checkPassword then
            return v:Notify(playerId, 6000, 'error', 'Mật khẩu sai', 'Mật khẩu bạn nhập chưa đúng với mật khẩu bảo mật của Stash này.')
        else
            v:Notify(playerId, 6000, 'success', 'Xác minh thành công', 'Bạn đã nhập đúng mật khẩu và bây giờ bạn có thể mở Stash này.')
        end
    end

    if business then
        if not LocalPlayer.state.Business then
            return v:Notify(playerId, 6000, 'error', 'Không thể mở tủ đồ.', ('Bạn không phải là nhân viên của %s để mở tủ đồ này.'):format(business))
        end
        if not LocalPlayer.state.Business.tag == business then
            return v:Notify(playerId, 6000, 'error', 'Không thể mở tủ đồ.', ('Bạn không phải là nhân viên của %s để mở tủ đồ này.'):format(business))
        end
    end

    LocalPlayer.state:set('OpenStash', true, true)
    exports.ox_inventory:openInventory('stash', {id = stash})
end