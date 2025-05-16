local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

function ShowNUIMenu()
    SendNUIMessage({
        display = true,
        type    = 'select',
        item    = Config.Crosshair
    })
    SetNuiFocus(true, true)
end

exports('SelectCrosshair', ShowNUIMenu)


RegisterNUICallback('select-crosshair', function(data, cb)
    SendNUIMessage({
		display = false,
        clear = true,
	})
    SetNuiFocus(false, false)
    print(CheckCrosshairAuth(data.name))
    if not CheckCrosshairAuth(data.name) then return Notify(6000, 'error', 'Bạn không có quyền sử dụng Crosshair này.') end
    LocalPlayer.state:set('Crosshair', data.name, true)
    local response = lib.callback.await('vCrosshair:callback:SetPlayerCrosshair', source, data.name) 
    
    if response then Notify(6000, 'success', ('Bạn đã lựa chọn %s.'):format(data.name))
    else Notify(6000, 'error', 'Có lỗi xảy ra...') end

end)

RegisterNUICallback('exit-from-menu', function(data, cb)
	SendNUIMessage({
		display = false,
        clear = true,
	})
	SetNuiFocus(false, false)
end)

function CheckCrosshairAuth(name)
    local auth = false
    for i, v in pairs(Config.Crosshair) do
        if name == i then
            if string.match(v.auth, LocalPlayer.state.playerName) then
                auth = true
            end
            if v.auth == 'all' then auth = true end
        end
    end
    return auth
end