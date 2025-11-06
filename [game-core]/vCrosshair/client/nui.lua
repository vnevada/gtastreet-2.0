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

    if not CheckCrosshairAuth(data.name) then 
        Notify(6000, 'error', 'Bạn không có quyền sử dụng Crosshair này.')
        return 
    end

    LocalPlayer.state:set('Crosshair', data.name, true)
    local response = lib.callback.await('vCrosshair:callback:SetPlayerCrosshair', false, data.name) 
    
    if response then 
        Notify(6000, 'success', ('Bạn đã lựa chọn %s.'):format(data.name))
    else 
        Notify(6000, 'error', 'Có lỗi xảy ra...') 
    end
end)

RegisterNUICallback('exit-from-menu', function(data, cb)
	SendNUIMessage({
		display = false,
        clear = true,
	})
	SetNuiFocus(false, false)
end)

function CheckCrosshairAuth(name)
    local crosshairConfig = Config.Crosshair[name]
    if not crosshairConfig then return false end

    local auth = crosshairConfig.auth
    if auth == 'all' or string.match(auth, LocalPlayer.state.playerName) then
        return true
    end

    return false
end