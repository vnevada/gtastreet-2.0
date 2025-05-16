local Umbrella = {
    Prop = 'p_amb_brolly_01',
    Data = {
        [1] = {
            bone = 57005,
            dict = "amb@world_human_drinking@coffee@male@base",
            clip = "base",
            offset = {x = 0.15, y = 0.005, z = 0.0, rx = 87.0, ry = -20.0, rz = 180.0},
            loop = 1,
            move = true,
        },
        [2] = {
            bone = 28422,
            dict = "rcmnigel1d",
            clip = "base_club_shoulder",
            offset = {x = 0.0700, y = 0.0100, z = 0.1100, rx = 2.3402393, ry = -150.9605721, rz = 57.3374916},
            loop = 1,
            move = true,
        }
    }
}

local UmbrellaData = {
    Status = false,
    Style = 1,
    Props = nil,
}

exports('umbrella', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
            SetPlayerUmbrella()
		end
	end)
end)

function SetPlayerUmbrella()
    
    UmbrellaData.Status = not UmbrellaData.Status

    if UmbrellaData.Status then
        SetPlayerProp(UmbrellaData.Style)
        exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '~b~[Umbrella]~w~ Sử dụng phím ~b~E~w~ để thay đổi hành động, sử dụng lại vật phẩm để cất dù.')
    else
        DeleteEntity(UmbrellaData.Props)
        UmbrellaData = {
            Status = false,
            Style = 1,
            Props = nil,
        }
        ClearPedTasksImmediately(PlayerPedId())
    end
end

function SetPlayerProp(style)
    local x,y,z = table.unpack(GetEntityCoords(PlayerPedId()))

    lib.requestModel(Umbrella.Prop, 100)

    local data = Umbrella.Data[style]

    if not UmbrellaData.Props then
        UmbrellaData.Props = CreateObject(GetHashKey(Umbrella.Prop), x, y, z+0.2,  true,  true, true)
    end
    
    AttachEntityToEntity(UmbrellaData.Props, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), data.bone), data.offset.x, data.offset.y, data.offset.z, data.offset.rx, data.offset.ry, data.offset.rz, true, true, false, true, 1, true)

    SetModelAsNoLongerNeeded(UmbrellaData.Props)
    
    lib.requestAnimDict(data.dict, 100)
    TaskPlayAnim(PlayerPedId(), data.dict, data.clip, 2.0, 2.0, -1, (2 + 16 + 32), 0, false, false, false)
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if UmbrellaData.Props then
            if IsControlPressed(0, 38) then
                if UmbrellaData.Style == 1 then UmbrellaData.Style = 2
                elseif UmbrellaData.Style == 2 then UmbrellaData.Style = 1 end
                print(UmbrellaData.Style)
                SetPlayerProp(UmbrellaData.Style)
                Wait(1000)
            end

            local data = Umbrella.Data[UmbrellaData.Style]
            if not IsEntityPlayingAnim(PlayerPedId(), data.dict, data.clip, 1) then
                TaskPlayAnim(PlayerPedId(), data.dict, data.clip, 2.0, 2.0, -1, (2 + 16 + 32), 0, false, false, false)
            end
            Sleep = 1
        end
        Citizen.Wait(Sleep)
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name == GetCurrentResourceName() then
        if UmbrellaData.Status then
            SetPlayerUmbrella()
        end
    end
end)
