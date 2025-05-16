local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

function ShowNUIMenu()
    SendNUIMessage({
        display = true,
        type    = 'select',
        item    = Config.Graffiti
    })
    SetNuiFocus(true, true)
end

RegisterNUICallback('select-graffiti', function(data, cb)
    SendNUIMessage({
		display = false,
        clear = true,
	})
    SetNuiFocus(false, false)

    if vlib:GetPlayerAdmin() < 5 then
        local count = lib.callback.await('vGraffiti:callback:GetGraffitiByPlayer', source)
        if not CanCreate(count) then return Notify(6000, 'error', 'Không thể tiến hành sơn', ('Bạn đã sơn quá mực tối đa là %s hình sơn, bạn không thể sơm thêm và hãy thử lại sau...'):format(count)) end
    end

    vlib:SendClientMessage(playerId, 255, 255, 255, '~y~Graffiti Help~s~: Di chuyển đến vị trí mà bạn muốn sơn, ~y~[Enter]~s~ để tiến hành sơn - ~y~[Backspace]~s~ để hủy bỏ.')
	StartSpray(data.model, data.hash)
end)

RegisterNUICallback('exit-from-menu', function(data, cb)
	SendNUIMessage({
		display = false,
        clear = true,
	})
	SetNuiFocus(false, false)
end)

function CanCreate(pCount)
    local Default = 4

    if LocalPlayer.state.Donator then
        for i, v in pairs(Config.Count) do
            if LocalPlayer.state.Donator == i then
                Default += v
            end
        end
    end
    return pCount < Default
end